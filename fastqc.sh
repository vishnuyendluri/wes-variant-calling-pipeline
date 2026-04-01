#!/bin/bash
#SBATCH --job-name=fastqc_NA12878
#SBATCH --mail-user=vyendlu@iu.edu
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --time=02:00:00
#SBATCH --mem=16G
#SBATCH --partition=general
#SBATCH --account=c01852
#SBATCH --error=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/fastqc.%j.err
#SBATCH --output=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/fastqc.%j.out
#SBATCH --export=NONE

# Load module
module load fastqc/0.12.1

# Variables
RAW=/N/scratch/vyendlur/pancreatic_wes_variant_calling/data/raw
OUT=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/fastqc

# Run FastQC on both R1 and R2
fastqc $RAW/NIST7035_TAAGGCGA_L001_R1_001.fastq.gz \
       $RAW/NIST7035_TAAGGCGA_L001_R2_001.fastq.gz \
       --outdir $OUT \
       --threads 4
```

Save and exit:
```
Ctrl + X → Y → Enter
