#!/bin/bash

#SBATCH -p hpc-bio-ampere
#SBATCH --chdir=/home/alumno04/lab-python/
#SBATCH --time=00:30:00
#SBATCH -o salida_reduc_%j.out
#SBATCH -e error_reduc_%j.err

module load anaconda/2025.06

echo "Value = 10^7"
ipython reduc-operation-alumno04.ipynb 10000000

echo "Value = 10^8"
ipython reduc-operation-alumno04.ipynb 100000000
