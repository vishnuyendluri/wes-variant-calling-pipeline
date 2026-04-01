#!/bin/bash
#SBATCH --job-name=bwa_index_hg38
#SBATCH --mail-user=vyendlu@iu.edu
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --time=04:00:00
#SBATCH --mem=32G
#SBATCH --partition=general
#SBATCH --account=c01852
#SBATCH --error=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/bwa_index.%j.err
#SBATCH --output=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/bwa_index.%j.out
#SBATCH --export=NONE

# Load modules
module load bwa/0.7.17
module load samtools/1.17

REF=/N/scratch/vyendlur/pancreatic_wes_variant_calling/data/reference/hg38.fa

# BWA index
bwa index $REF

# Samtools fai index
samtools faidx $REF
```

Save and exit:
```
Ctrl + X → Y → Enter
