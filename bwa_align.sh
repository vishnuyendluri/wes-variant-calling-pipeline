#!/bin/bash
#SBATCH --job-name=bwa_align_NA12878
#SBATCH --mail-user=vyendlu@iu.edu
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=8
#SBATCH --time=06:00:00
#SBATCH --mem=32G
#SBATCH --partition=general
#SBATCH --account=c01852
#SBATCH --error=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/bwa_align.%j.err
#SBATCH --output=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/bwa_align.%j.out
#SBATCH --export=NONE

# Load modules
module load bwa/0.7.17
module load samtools/1.17

# Variables
REF=/N/scratch/vyendlur/pancreatic_wes_variant_calling/data/reference/hg38.fa
R1=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/trimmed/NIST7035_R1_paired.fastq.gz
R2=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/trimmed/NIST7035_R2_paired.fastq.gz
OUT=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/aligned

# Run BWA alignment
bwa mem \
  -t 8 \
  -R "@RG\tID:NIST7035\tSM:NA12878\tPL:ILLUMINA\tLB:WES\tPU:L001" \
  $REF \
  $R1 \
  $R2 \
  | samtools sort -@ 8 -o $OUT/NA12878.sorted.bam

# Index the BAM file
samtools index $OUT/NA12878.sorted.bam

# Basic stats
samtools flagstat $OUT/NA12878.sorted.bam > $OUT/NA12878.flagstat.txt
```

Save and exit:
```
Ctrl + X → Y → Enter
