# Ensembl-like Annotation Pipeline

A lightweight RNA-seq transcriptome annotation workflow built with Snakemake.

The workflow was developed as a learning-oriented project focused on:

* Reproducible bioinformatics workflows
* RNA-seq alignment and transcript assembly
* Snakemake workflow management
* Conda/Micromamba environment handling
* Modular pipeline design
* Automated plotting and reporting

---

# Features

* Automated genome and RNA-seq download
* STAR genome indexing
* RNA-seq alignment with STAR
* BAM sorting with samtools
* Transcript assembly using StringTie
* Basic GTF filtering
* Automatic generation of transcriptome plots
* Separate Conda environments per tool
* Modular Snakemake rules
* Logging and benchmarking support

---

# Repository Structure

```text
ensembl-like-annotation-pipeline/
│
├── README.md
│
├── config/
│   └── config.yaml
│
├── Snakefile
│
├── workflow/
│   ├── rules/
│   │   ├── download.smk
│   │   ├── qc.smk
│   │   ├── align.smk
│   │   ├── assemble.smk
│   │   └── annotation.smk
│   │
│   └── envs/
│       ├── fastqc.yaml
│       ├── python_plot.yaml
│       ├── samtools.yaml
│       ├── sra.yaml
│       ├── star.yaml
│       └── stringtie.yaml
│
├── data/
├── results/
├── logs/
├── benchmark/
│
└── scripts/
    ├── gtf_filter.py
    ├── plot_exons_per_transcript.py
    ├── plot_gtf_stats.py
    └── plot_tpm_distribution.py
```

---

# Workflow Overview

The pipeline performs the following steps:

```text
SRA Download
    ↓
FASTQ Quality Control
    ↓
STAR Genome Index
    ↓
RNA-seq Alignment
    ↓
BAM Sorting
    ↓
Transcript Assembly
    ↓
Annotation Filtering
    ↓
Transcriptome Visualization
```

---

# Tools Used

| Tool        | Purpose                    |
| ----------- | -------------------------- |
| Snakemake   | Workflow management        |
| STAR        | RNA-seq alignment          |
| samtools    | BAM processing and sorting |
| StringTie   | Transcript assembly        |
| FastQC      | Read quality control       |
| SRA Toolkit | Download sequencing reads  |
| Python      | Plotting and analysis      |
| matplotlib  | Data visualization         |
| pandas      | Data processing            |

---

# Dataset

This project uses a small Saccharomyces cerevisiae RNA-seq dataset for demonstration purposes.

Genome source:

* Ensembl release 110

Reads source:

* SRA accession: SRR1378660

The organism was selected because:

* small genome size
* fast processing time
* suitable for workflow prototyping
* low computational requirements

---

# Running the Pipeline

Run the complete workflow:

```bash
snakemake --use-conda --cores 4
```

---

# Running Individual Steps

Run a specific output:

```bash
snakemake --use-conda --cores 4 results/transcripts.gtf
```

Generate only plots:

```bash
snakemake --use-conda --cores 4 \
    results/plots/transcript_lengths.png \
    results/plots/tpm_distribution.png \
    results/plots/exons_per_transcript.png
```

---

# Output Files

## Main outputs

| File                    | Description                     |
| ----------------------- | ------------------------------- |
| results/transcripts.gtf | StringTie transcript assembly   |
| results/final.gtf       | Filtered transcript annotations |

---

## Generated plots

| Plot                     | Description                        |
| ------------------------ | ---------------------------------- |
| transcript_lengths.png   | Distribution of transcript lengths |
| tpm_distribution.png     | Transcript expression distribution |
| exons_per_transcript.png | Transcript structural complexity   |

---

# Biological Notes

Saccharomyces cerevisiae contains relatively few introns compared to higher eukaryotes.

As a result:

* most assembled transcripts contain a single exon
* exon complexity distributions are highly skewed
* transcript structures are simpler than mammalian transcriptomes

This behavior is expected and reflects the biology of the organism rather than a workflow issue.

---

# Design Decisions

Several workflow design choices were made to improve modularity and reproducibility:

* Separate Conda environments per rule
* Explicit intermediate files
* STAR alignment and BAM sorting separated into independent steps
* Plot generation implemented as independent Snakemake rules
* Configurable input URLs through config.yaml

The BAM sorting step was separated from STAR because sorting large BAM files directly inside STAR may require excessive memory in WSL environments.

---

# Learning Goals

This project was developed primarily as a practical learning exercise in:

* RNA-seq workflow design
* Workflow reproducibility
* Linux-based bioinformatics
* Conda environment management
* Pipeline debugging
* Bioinformatics visualization
* Modular workflow organization

---

# License

This project is intended for educational and research purposes.