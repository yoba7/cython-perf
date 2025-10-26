# ==============================================================================
# Configuration pour la comparaison C, Python, Cython
# ==============================================================================

# Nombre de nombres premiers à calculer pour les tests
N_PRIMES = 500000

# Nom des exécutables et des fichiers sources
C_SRC = primes_c.c
C_BIN = primes_c
PYTHON_SRC = primes.py
CYTHON_SRC = primes_cython.pyx
CYTHON_SETUP = setup.py
CYTHON_RUN = run_cython.py

# Variables de nettoyage (fichiers générés)
CLEAN_FILES = *.o *.so *.pyd $(C_BIN) __pycache__ *.txt build

# ==============================================================================
# Objectifs (Targets)
# ==============================================================================

.PHONY: all clean compile test run_c run_python run_cython

all: compile run

# --- Nettoyage ---

clean:
	@echo "🧹 Nettoyage des fichiers compilés et des résultats..."
	@rm -rf $(CLEAN_FILES)
	@rm -rf $(C_BIN)
	@rm -f $(CYTHON_RUN)

# --- Compilation ---

compile: $(C_BIN) cython_compile $(CYTHON_RUN)
	@echo "✅ Compilation C et Cython terminée."

# Compile le code C avec optimisation -O3 et lie la librairie mathématique (-lm)
$(C_BIN): $(C_SRC)
	@echo "Compiling C..."
	@gcc $(C_SRC) -o $(C_BIN) -lm -O3

# Compile le module Cython
cython_compile:
	@echo "Compiling Cython..."
	@python $(CYTHON_SETUP) build_ext --inplace

# Crée le script d'enrobage pour Cython
$(CYTHON_RUN):
	@echo "Creating Cython runner script..."
	@echo 'import sys\nimport primes_cython\n\nif __name__ == "__main__":\n    primes_cython.main()' > $(CYTHON_RUN)

# --- Exécution / Test ---

test: compile run

run: run_c run_python run_cython
	@echo "🚀 Tous les tests sont terminés. Vérifiez les fichiers .txt pour les temps et les résultats."

run_c: $(C_BIN)
	@echo "--- ⏳ Lancement C (N=$(N_PRIMES)) ---"
	@./$(C_BIN) $(N_PRIMES)

run_python: $(PYTHON_SRC)
	@echo "--- ⏳ Lancement Python (N=$(N_PRIMES)) ---"
	@python $(PYTHON_SRC) $(N_PRIMES)

run_cython: $(CYTHON_RUN)
	@echo "--- ⏳ Lancement Cython (N=$(N_PRIMES)) ---"
	@python $(CYTHON_RUN) $(N_PRIMES)
