#!/bin/bash
#SBATCH --job-name=index_vcf
#SBATCH --mail-user=vyendlu@iu.edu
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=2
#SBATCH --time=02:00:00
#SBATCH --mem=16G
#SBATCH --partition=general
#SBATCH --account=c01852
#SBATCH --error=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/index_vcf.%j.err
#SBATCH --output=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/index_vcf.%j.out
#SBATCH --export=NONE

# Load module
module load gatk/4.4.0

# Index VCF
gatk IndexFeatureFile \
  -I /N/scratch/vyendlur/pancreatic_wes_variant_calling/data/reference/00-All.vcf.gz
```

Save and exit:
```
Ctrl + X → Y → Enter
