#!/bin/bash
#SBATCH --job-name=create_dict
#SBATCH --mail-user=vyendlu@iu.edu
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=2
#SBATCH --time=01:00:00
#SBATCH --mem=16G
#SBATCH --partition=general
#SBATCH --account=c01852
#SBATCH --error=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/create_dict.%j.err
#SBATCH --output=/N/scratch/vyendlur/pancreatic_wes_variant_calling/logs/create_dict.%j.out
#SBATCH --export=NONE

module load gatk/4.4.0

gatk CreateSequenceDictionary \
  -R /N/scratch/vyendlur/pancreatic_wes_variant_calling/data/reference/hg38.fa \
  -O /N/scratch/vyendlur/pancreatic_wes_variant_calling/data/reference/hg38.dict
