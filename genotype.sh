#!/bin/bash
#SBATCH --job-name=genotype_NA12878
#SBATCH --mail-user=vyendlu@iu.edu
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --time=06:00:00
#SBATCH --mem=32G
#SBATCH --partition=general
#SBATCH --account=c01852
#SBATCH --error=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/genotype.%j.err
#SBATCH --output=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/genotype.%j.out
#SBATCH --export=NONE

module load gatk/4.4.0

REF=/N/scratch/vyendlur/pancreatic_wes_variant_calling/data/reference/hg38.fa
GVCF=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/variants/NA12878.g.vcf.gz
OUT=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/variants

gatk GenotypeGVCFs \
  -R $REF \
  -V $GVCF \
  -O $OUT/NA12878.vcf.gz
```

Save and exit:
```
Ctrl+X → Y → Enter
