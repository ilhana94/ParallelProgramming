#!/bin/bash
#SBATCH -J compute_work
#SBATCH -N 1
#SBATCH -n 4           # KORISTI 4 THREAD-A (MAX ZA TVOJ SISTEM)
#SBATCH -t 00:03:00    # 3 minuta (dovoljno za test)
#SBATCH -o work_%j.out

echo "Job started at $(date)"
echo "Job ID: $SLURM_JOB_ID"
echo "Running on: $(hostname)"
echo "Using $SLURM_NTASKS processors"

# Pokreni 4 paralelna procesa (po 1 po thread-u)
for i in {1..4}; do
    (
        echo "Process $i started on CPU"
        # Mali delay da se procesi rasporede
        sleep 0.$((i*2))
        for j in {1..20000}; do
            echo "scale=100; 4*a(1)" | bc -l > /dev/null 2>&1
        done
        echo "Process $i completed"
    ) &
done

wait
echo "All processes finished at $(date)"