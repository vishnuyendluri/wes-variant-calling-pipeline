# WES Variant Calling Pipeline

A complete Whole Exome Sequencing (WES) variant calling pipeline following GATK best practices.

## Sample
- **Sample:** NA12878 (HG001) — Genome in a Bottle gold standard
- **Data:** Paired-end WES (150bp x2), Illumina NovaSeq
- **Source:** GIAB public dataset (open access)

## Pipeline Overview
```
Raw FASTQ → FastQC → Trimmomatic → BWA Align → MarkDuplicates → BQSR → HaplotypeCaller → GenotypeGVCFs → VariantFiltration
```

## Tools Used
| Tool | Version | Purpose |
|---|---|---|
| FastQC | 0.12.1 | Quality control |
| Trimmomatic | 0.39 | Adapter trimming |
| BWA | 0.7.17 | Read alignment |
| Samtools | 1.17 | BAM processing |
| GATK | 4.4.0 | Variant calling |
| Snakemake | - | Workflow management |

## Results
| Metric | Value |
|---|---|
| Mapping rate | 99.97% |
| Duplication rate | 5.97% |
| Total variants | 269,093 |
| SNPs | 236,959 |
| Indels | 32,134 |

## Project Structure
```
wes-variant-calling-pipeline/
├── Snakefile_v2          # Snakemake workflow
├── config.yaml           # Pipeline configuration
├── logs/                 # SLURM job scripts
│   ├── fastqc.sh
│   ├── trimmomatic.sh
│   ├── bwa_align.sh
│   ├── markdup.sh
│   ├── bqsr.sh
│   ├── haplotypecaller.sh
│   ├── genotype.sh
│   └── filter_variants.sh
└── README.md
```

## How to Run
```bash
# Clone the repo
git clone https://github.com/vishnuyendluri/wes-variant-calling-pipeline.git

# Edit config.yaml with your paths
# Run pipeline
snakemake --snakefile Snakefile_v2 --cores 8
```

## HPC Environment
- **HPC:** IU Quartz
- **Scheduler:** SLURM
- **Account:** general partition
