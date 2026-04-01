#!/bin/bash
#SBATCH --job-name=haplotypecaller_NA12878
#SBATCH --mail-user=vyendlu@iu.edu
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --time=12:00:00
#SBATCH --mem=32G
#SBATCH --partition=general
#SBATCH --account=c01852
#SBATCH --error=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/haplotypecaller.%j.err
#SBATCH --output=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/haplotypecaller.%j.out
#SBATCH --export=NONE

module load gatk/4.4.0

REF=/N/scratch/vyendlur/pancreatic_wes_variant_calling/data/reference/hg38.fa
BAM=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/aligned/NA12878.bqsr.bam
OUT=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/variants

gatk HaplotypeCaller \
  -R $REF \
  -I $BAM \
  -O $OUT/NA12878.g.vcf.gz \
  -ERC GVCF \
  --sample-name NA12878 \
  --native-pair-hmm-threads 4
```

Save and exit:
```
Ctrl+X → Y → Enter
