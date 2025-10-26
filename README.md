# 📚 Cython-perf

Ce projet a pour but de comparer les performances relatives des langages C, Python et Cython en exécutant un algorithme intensif de recherche des $N$ premiers nombres premiers.

---

## 📂 Structure des Fichiers

| Fichier | Langage / Rôle | Description |
| :--- | :--- | :--- |
| **`primes_c.c`** | C | Contient la fonction de calcul des nombres premiers, compilée en exécutable natif. Représente la performance la plus rapide attendue. |
| **`primes.py`** | Python | Contient l'implémentation de référence en Python pur. Représente la performance la plus lente attendue. |
| **`primes_cython.pyx`** | Cython | Contient le code Python avec des **déclarations de types statiques** (`cdef`, `cpdef`) pour être compilé en module d'extension C. Représente la performance intermédiaire, proche de C. |
| **`setup.py`** | Python/setuptools | Script standard utilisé pour **compiler** le fichier `.pyx` en un module d'extension Python (`.so` ou `.pyd`). |
| **`Makefile`** | GNU Make | Outil d'automatisation des tâches de nettoyage, compilation et exécution. |

---

## 🛠️ Explications des Langages et Outils

### 1. **C (`primes_c.c`)**

Le C est un langage compilé de **bas niveau**.

* **Raison de la rapidité :** Le code est directement traduit en **instructions machine** par le compilateur (`gcc`), sans couche d'interprétation ni gestion automatique de la mémoire (comme la collecte des ordures de Python). La fonction de calcul est optimisée au maximum lors de la compilation (ici avec l'option `-O3`).
* **Compilation :** Le fichier `.c` est transformé en un **exécutable binaire** (`primes_c`).

### 2. **Python (`primes.py`)**

Python est un langage **interprété** de haut niveau.

* **Raison de la lenteur :** Bien qu'il utilise un bytecode, l'exécution des boucles et des opérations arithmétiques est gérée par l'**interpréteur CPython**. Chaque opération est vérifiée à l'exécution, ce qui ajoute un **surcoût (overhead)** important par rapport au code C natif.
* **Exécution :** Le script `.py` est exécuté directement par l'interpréteur (`python primes.py`).

### 3. **Cython (`primes_cython.pyx`)**

Cython est un **sur-ensemble (superset)** du langage Python, conçu pour générer des modules d'extension C/C++.

* **Rôle :** Il permet d'ajouter des **déclarations de types statiques** (`cdef int`, `cdef long long`) aux variables Python.
* **Processus :**
    1.  Le compilateur Cython traduit le code `.pyx` en code source C.
    2.  Ce code C est ensuite compilé par un compilateur C standard (`gcc`) en un **module d'extension binaire** (`.so` ou `.pyd`).
* **Performance :** En spécifiant les types, Cython peut éviter l'overhead de l'interpréteur Python pour les boucles critiques, atteignant des performances **très proches du C natif**.

---

## ⚙️ Explication du `Makefile`

Le `Makefile` est un outil d'automatisation qui exécute des commandes shell en fonction des **objectifs (targets)** demandés. Il assure que les étapes de compilation et d'exécution sont toujours faites dans le bon ordre et avec les bons paramètres.

| Objectif du Makefile | Commande Shell Exécutée | Rôle |
| :--- | :--- | :--- |
| `clean` | `rm -rf ...` | Supprime tous les fichiers générés (exécutables C, modules Cython, fichiers `.txt` de résultats). |
| `compile` | `gcc...`, `python setup.py...` | **Compile** le code C (`-O3` pour l'optimisation) et le code Cython. |
| `run_c` | `./primes_c $(N_PRIMES)` | Exécute le programme C avec le nombre de premiers spécifié (`N_PRIMES`). |
| `run_python` | `python primes.py $(N_PRIMES)` | Exécute le script Python pur. |
| `run_cython` | `python run_cython.py $(N_PRIMES)` | Exécute le module Cython compilé via le script d'enrobage. |
| `all` / `test` | `make compile && make run` | L'objectif par défaut : compile tous les éléments puis exécute les tests séquentiellement. |

**Utilisation :** Pour exécuter l'intégralité du test, il suffit de taper `make` dans le terminal.

---

## 🤖 Méthodologie et Crédits IA

Ce projet a été partiellement conçu et généré avec l'assistance d'une Intelligence Artificielle (IA).

L'IA a été utilisée pour :

* La **génération initiale** des scripts de comparaison performants (C, Python, Cython).
* La **structure du projet** et l'élaboration de tous les fichiers de configuration associés (`Makefile`, `.gitignore`, `requirements.txt`, `LICENSE`).
* La **rédaction** de cette documentation.

Le code final a été revu et validé par l'auteur pour garantir l'exactitude technique et le bon fonctionnement.

---

## 📄 Licence

Ce projet est distribué sous la [Licence MIT](LICENSE).
