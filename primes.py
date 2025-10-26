import sys
import time
from math import isqrt

def find_primes(n):
    """Calcule les n premiers nombres premiers."""
    if n <= 0:
        return []
    
    primes = [2]
    num = 3  # Commence le test à 3 (après 2)

    while len(primes) < n:
        is_prime = True
        # On ne teste que les diviseurs premiers (optimisation)
        # Il suffit de tester jusqu'à la racine carrée du nombre actuel.
        limit = isqrt(num)
        
        for p in primes:
            if p > limit:
                break
            if num % p == 0:
                is_prime = False
                break
        
        if is_prime:
            primes.append(num)
        
        num += 2  # On ne teste que les nombres impairs

    return primes

def save_primes_to_file(primes, filename="primes_python.txt"):
    """Sauvegarde la liste des nombres premiers dans un fichier."""
    try:
        with open(filename, 'w') as f:
            f.write(f"Nombre de premiers trouvés: {len(primes)}\n")
            f.write("Liste des nombres premiers:\n")
            for p in primes:
                f.write(f"{p}\n")
        print(f"Résultat sauvegardé dans {filename}")
    except Exception as e:
        print(f"Erreur lors de la sauvegarde: {e}")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python primes.py <nombre_de_premiers_a_trouver>")
        sys.exit(1)

    try:
        count = int(sys.argv[1])
        if count <= 0:
            raise ValueError
    except ValueError:
        print("Veuillez fournir un entier positif pour le nombre de premiers.")
        sys.exit(1)

    print(f"Début du calcul des {count} premiers nombres premiers...")
    start_time = time.time()
    
    # Exécution de la fonction
    prime_list = find_primes(count)
    
    end_time = time.time()
    elapsed_time = end_time - start_time
    
    print(f"Calcul terminé en {elapsed_time:.4f} secondes.")
    
    # Sauvegarde
    save_primes_to_file(prime_list)
