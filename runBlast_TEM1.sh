#!/bin/sh
#SBATCH --job-name=blastTEM1
#SBATCH --account=rri3
#SBATCH --time=02:00:00
#SBATCH --mem=1G
#SBATCH --cpus-per-task=10
#SBATCH --mail-type=END,FAIL
#SBATCH --mail-user=rri3@student.le.ac.uk
#SBATCH --export=NONE

module load blast-plus/2.13

cd /home/r/rri3/Documents/fasta_4_Rania/

for f in HPL*improvedAssembly.fa; do
    output=$(echo $f | cut -d '_' -f1)
    echo "Running BLAST for ${output}..."

    blastn -num_threads 10 \
    -db /home/r/rri3/Documents/fasta_4_Rania/TEM1_Hpylori.fa \
    -query ${f} \
    -out ${output}_TEM1_blastn.txt \
    -outfmt 6
done

echo "All BLAST searches complete."
