# Human Prostate Cancer WGS Variant Calling Pipeline

## Overview

This project demonstrates an end-to-end Whole Genome Sequencing (WGS) variant calling workflow using publicly available human prostate cancer sequencing data from NCBI SRA.

Dataset: SRR37329067

## Workflow

SRA Download → FASTQ Generation → Quality Control → Read Trimming → Alignment → BAM Processing → Variant Calling → Variant Filtering

## Tools Used

* SRA Toolkit
* FastQC
* fastp
* BWA-MEM
* samtools
* bcftools

## Pipeline Steps

### 1. Data Acquisition

Downloaded sequencing data from NCBI SRA using prefetch and fasterq-dump.

### 2. Quality Control

Performed read quality assessment using FastQC.

### 3. Read Trimming

Removed adapters and low-quality bases using fastp.

### 4. Alignment

Aligned cleaned reads against human chromosome 22 reference using BWA-MEM.

### 5. BAM Processing

Converted SAM to BAM, sorted and indexed alignments using samtools.

### 6. Variant Calling

Generated VCF files using bcftools mpileup and bcftools call.

### 7. Variant Filtering

Applied:

* QUAL > 30
* DP ≥ 5

## Results

| Stage              | Variant Count |
| ------------------ | ------------: |
| Raw Variants       |        51,994 |
| QUAL > 30          |        14,978 |
| QUAL > 30 & DP ≥ 5 |         5,018 |

### Variant Summary

* SNPs: 4,989
* INDELs: 29

## Skills Demonstrated

* Linux command line
* NGS data processing
* FASTQ handling
* Read quality assessment
* Alignment using BWA
* BAM processing
* Variant calling
* VCF filtering
* Bioinformatics workflow design

## Author

Teja Hegde
M.Sc. Bioinformatics
