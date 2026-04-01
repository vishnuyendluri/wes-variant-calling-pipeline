#!/bin/bash
#SBATCH --job-name=filter_variants
#SBATCH --mail-user=vyendlu@iu.edu
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --time=04:00:00
#SBATCH --mem=32G
#SBATCH --partition=general
#SBATCH --account=c01852
#SBATCH --error=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/filter_variants.%j.err
#SBATCH --output=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/filter_variants.%j.out
#SBATCH --export=NONE

module load gatk/4.4.0

REF=/N/scratch/vyendlur/pancreatic_wes_variant_calling/data/reference/hg38.fa
VCF=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/variants/NA12878.vcf.gz
OUT=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/variants

# Filter SNPs
gatk SelectVariants \
  -R $REF \
  -V $VCF \
  --select-type-to-include SNP \
  -O $OUT/NA12878.snps.vcf.gz

gatk VariantFiltration \
  -R $REF \
  -V $OUT/NA12878.snps.vcf.gz \
  --filter-expression "QD < 2.0" --filter-name "QD2" \
  --filter-expression "FS > 60.0" --filter-name "FS60" \
  --filter-expression "MQ < 40.0" --filter-name "MQ40" \
  --filter-expression "MQRankSum < -12.5" --filter-name "MQRankSum-12.5" \
  --filter-expression "ReadPosRankSum < -8.0" --filter-name "ReadPosRankSum-8" \
  -O $OUT/NA12878.snps.filtered.vcf.gz

# Filter Indels
gatk SelectVariants \
  -R $REF \
  -V $VCF \
  --select-type-to-include INDEL \
  -O $OUT/NA12878.indels.vcf.gz

gatk VariantFiltration \
  -R $REF \
  -V $OUT/NA12878.indels.vcf.gz \
  --filter-expression "QD < 2.0" --filter-name "QD2" \
  --filter-expression "FS > 200.0" --filter-name "FS200" \
  --filter-expression "ReadPosRankSum < -20.0" --filter-name "ReadPosRankSum-20" \
  -O $OUT/NA12878.indels.filtered.vcf.gz
```

Save and exit:
```
Ctrl+X → Y → Enter
