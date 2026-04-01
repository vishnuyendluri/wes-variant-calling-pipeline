#!/bin/bash
#SBATCH --job-name=trimmomatic_NA12878
#SBATCH --mail-user=vyendlu@iu.edu
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --time=04:00:00
#SBATCH --mem=16G
#SBATCH --partition=general
#SBATCH --account=c01852
#SBATCH --error=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/trimmomatic.%j.err
#SBATCH --output=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/trimmomatic.%j.out
#SBATCH --export=NONE

# Load module
module load trimmomatic/0.39

# Go to project directory
cd /N/scratch/vyendlur/pancreatic_wes_variant_calling

# Run Trimmomatic
trimmomatic PE \
  data/raw/NIST7035_TAAGGCGA_L001_R1_001.fastq.gz \
  data/raw/NIST7035_TAAGGCGA_L001_R2_001.fastq.gz \
  results/trimmed/NIST7035_R1_paired.fastq.gz \
  results/trimmed/NIST7035_R1_unpaired.fastq.gz \
  results/trimmed/NIST7035_R2_paired.fastq.gz \
  results/trimmed/NIST7035_R2_unpaired.fastq.gz \
  ILLUMINACLIP:TruSeq3-PE.fa:2:30:10 \
  LEADING:3 \
  TRAILING:3 \
  SLIDINGWINDOW:4:15 \
  MINLEN:36 \
  -threads 4
```

Save and exit:
```
Ctrl + X → Y → Enter
