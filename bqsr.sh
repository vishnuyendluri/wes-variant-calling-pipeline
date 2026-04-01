#!/bin/bash
#SBATCH --job-name=bqsr_NA12878
#SBATCH --mail-user=vyendlu@iu.edu
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --time=06:00:00
#SBATCH --mem=32G
#SBATCH --partition=general
#SBATCH --account=c01852
#SBATCH --error=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/bqsr.%j.err
#SBATCH --output=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/bqsr.%j.out
#SBATCH --export=NONE

module load gatk/4.4.0

REF=/N/scratch/vyendlur/pancreatic_wes_variant_calling/data/reference/hg38.fa
BAM=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/aligned/NA12878.markdup.bam
KNOWN=/N/scratch/vyendlur/pancreatic_wes_variant_calling/data/reference/00-All.vcf.gz
OUT=/N/scratch/vyendlur/pancreatic_wes_variant_calling/results/aligned

gatk BaseRecalibrator \
  -I $BAM \
  -R $REF \
  --known-sites $KNOWN \
  -O $OUT/NA12878.recal.table

gatk ApplyBQSR \
  -I $BAM \
  -R $REF \
  --bqsr-recal-file $OUT/NA12878.recal.table \
  -O $OUT/NA12878.bqsr.bam
