#!/bin/bash

#SBATCH --chdir=/home/alumno04/lab-python/
#SBATCH --partition=hpc-bio-ampere
#SBATCH --output=salida-kmer-%j.out
#SBATCH --error=error-kmer-%j.err
#SBATCH --cpus-per-task=1

module load anaconda/2025.06
ipython kmers-optimizado-alumno04.ipynb --\
	--tam-secuencia 1000000 \
	--numero-secuencias 1000 \
	--k-valores 6 10 \
	--longitudes-hamming 1000 3000
