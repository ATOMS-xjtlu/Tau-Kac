#!/bin/bash

#SBATCH -J NLRP3-2         # Job name
#SBATCH --partition=cpu6348     # gpua800
#SBATCH --qos=52cores
#SBATCH -N 1                    # Single node
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH -o %j.out         # Output result
#SBATCH -e %j.err          # Error output


cpptraj -i cpptraj.in
#MMPBSA.py -O -i ./mmpbsa-decomp.in -o mmpbsa.out -do mmpbsa_decomp.out -sp ../complex-amber.top -cp ../complex-dry.top -rp ../q1.top -lp ../c1.top -y ../md.trj
