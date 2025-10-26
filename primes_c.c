#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdbool.h>
#include <time.h>

// Fonction pour vérifier la primalité d'un nombre n, étant donnée la liste des premiers déjà trouvés.
// On vérifie seulement jusqu'à la racine carrée de n.
bool is_prime(long long n, long long *primes, int num_primes) {
    if (n <= 1) return false;
    if (n == 2) return true;
    if (n % 2 == 0) return false;
    
    long long limit = (long long)sqrt((double)n);
    
    // On peut optimiser en ne vérifiant que les premiers déjà trouvés
    for (int i = 1; i < num_primes; i++) {
        long long p = primes[i];
        if (p > limit) {
            break;
        }
        if (n % p == 0) {
            return false;
        }
    }
    
    // Si la liste est trop courte pour aller jusqu'à sqrt(n), on continue manuellement avec les impairs
    // Note: cette partie n'est pas nécessaire si on met à jour la liste à chaque tour de boucle
    // comme le programme principal le fait.
    return true;
}

void find_and_save_primes(int count, const char *filename) {
    long long *primes;
    long long num = 3;
    int current_count = 1; // 2 est le premier
    
    // Allouer de la mémoire pour la liste des nombres premiers
    primes = (long long *)malloc(count * sizeof(long long));
    if (primes == NULL) {
        fprintf(stderr, "Erreur d'allocation mémoire.\n");
        return;
    }
    
    primes[0] = 2; // Le premier nombre premier est 2

    // Calcul
    clock_t start_time = clock();

    while (current_count < count) {
        if (is_prime(num, primes, current_count)) {
            primes[current_count] = num;
            current_count++;
        }
        num += 2; // On teste seulement les impairs
    }
    
    clock_t end_time = clock();
    double elapsed_time = (double)(end_time - start_time) / CLOCKS_PER_SEC;

    printf("Calcul terminé en %.4f secondes.\n", elapsed_time);

    // Sauvegarde dans un fichier
    FILE *f = fopen(filename, "w");
    if (f == NULL) {
        perror("Erreur lors de l'ouverture du fichier de sortie");
        free(primes);
        return;
    }

    fprintf(f, "Nombre de premiers trouvés: %d\n", current_count);
    fprintf(f, "Liste des nombres premiers:\n");
    for (int i = 0; i < current_count; i++) {
        fprintf(f, "%lld\n", primes[i]);
    }

    fclose(f);
    printf("Résultat sauvegardé dans %s\n", filename);

    free(primes); // Libérer la mémoire allouée
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        printf("Usage: %s <nombre_de_premiers_a_trouver>\n", argv[0]);
        return 1;
    }

    int count = atoi(argv[1]);
    if (count <= 0) {
        fprintf(stderr, "Veuillez fournir un entier positif pour le nombre de premiers.\n");
        return 1;
    }

    printf("Début du calcul des %d premiers nombres premiers (C)...\n", count);
    find_and_save_primes(count, "primes_c.txt");

    return 0;
}
