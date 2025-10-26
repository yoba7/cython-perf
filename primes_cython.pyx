#cython: language_level=3

import time
import sys
from math import isqrt

# Déclarations de types statiques pour l'optimisation maximale
cpdef list find_primes_cython(int n):
    """Calcule les n premiers nombres premiers en Cython."""
    # Déclaration des variables C (cdef)
    cdef int count = 0
    # Utiliser long long pour gérer les grands nombres premiers
    cdef long long num = 3 
    cdef long long limit
    cdef bint is_prime
    cdef long long p
    
    # La liste Python pour stocker les résultats (sera remplie de long long)
    primes = [2]

    if n <= 0:
        return []

    # On a déjà 2, donc on cherche n-1 de plus (si n > 0)
    while count < n - 1:
        is_prime = 1 # 1 = True
        limit = isqrt(num)
        
        # Le parcours de la liste Python 'primes' est rapide grâce à la compilation
        for p in primes:
            if p > limit:
                break
            if num % p == 0:
                is_prime = 0 # 0 = False
                break
        
        if is_prime:
            primes.append(num)
            count += 1
        
        num += 2 # On teste seulement les impairs

    return primes

# Fonction Python standard pour l'I/O (Input/Output)
def save_primes_to_file(primes, filename="primes_cython.txt"):
    """Sauvegarde la liste des nombres premiers dans un fichier."""
    try:
        with open(filename, 'w') as f:
            f.write(f"Nombre de premiers trouvés: {len(primes)}\n")
            f.write("Liste des nombres premiers:\n")
            # Utiliser la fonction str() de Python pour la conversion
            for p in primes:
                f.write(f"{p}\n")
        print(f"Résultat sauvegardé dans {filename}")
    except Exception as e:
        print(f"Erreur lors de la sauvegarde: {e}")

# Cette fonction sera appelée par le script d'enrobage Python
def main():
    """Point d'entrée principal pour le module Cython compilé."""
    # Les arguments sont lus via sys.argv qui est géré par le script Python appelant
    if len(sys.argv) != 2:
        print("Erreur: Le nombre de premiers à trouver n'a pas été fourni.")
        sys.exit(1)
    
    try:
        count = int(sys.argv[1])
        if count <= 0:
            raise ValueError
    except ValueError:
        print("Erreur: Veuillez fournir un entier positif pour le nombre de premiers.")
        sys.exit(1)

    print(f"Début du calcul des {count} premiers nombres premiers (Cython)...")
    start_time = time.time()
    
    # Exécution de la fonction Cython optimisée
    prime_list = find_primes_cython(count)
    
    end_time = time.time()
    elapsed_time = end_time - start_time
    
    print(f"Calcul terminé en {elapsed_time:.4f} secondes.")
    
    # Sauvegarde
    save_primes_to_file(prime_list)
