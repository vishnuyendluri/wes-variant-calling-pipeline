#!/bin/bash
#SBATCH --job-name=markdup_NA12878
#SBATCH --mail-user=vyendlu@iu.edu
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --time=04:00:00
#SBATCH --mem=32G
#SBATCH --partition=general
#SBATCH --account=c01852
#SBATCH --error=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/markdup.%j.err
#SBATCH --output=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/markdup.%j.out
#SBATCH --export=NONE

# Load module
module load gatk/4.4.0

# Variables
BAM=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/aligned/NA12878.sorted.bam
OUT=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/aligned

# Mark Duplicates
gatk MarkDuplicates \
  -I $BAM \
  -O $OUT/NA12878.markdup.bam \
  -M $OUT/NA12878.markdup.metrics.txt \
  --TMP_DIR /N/scratch/vyendlur/tmp

# Index the new BAM
gatk BuildBamIndex \
  -I $OUT/NA12878.markdup.bam
```

Save and exit:
```
Ctrl + X → Y → Enter
