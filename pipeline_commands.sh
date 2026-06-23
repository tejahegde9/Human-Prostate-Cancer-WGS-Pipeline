prefetch SRR37329067
fasterq-dump SRR37329067

fastqc subset_R1.fastq subset_R2.fastq

fastp -i subset_R1.fastq -I subset_R2.fastq \
-o clean_R1.fastq -O clean_R2.fastq

bwa index chr22.fa

bwa mem -t 4 chr22.fa clean_R1.fastq clean_R2.fastq > aligned.sam

samtools view -bS aligned.sam > aligned.bam

samtools sort aligned.bam -o aligned_sorted.bam

samtools index aligned_sorted.bam

bcftools mpileup -f chr22.fa aligned_sorted.bam -Ou -o variants.bcf

bcftools call -mv -Ov variants.bcf > variants.vcf

bcftools filter -i 'QUAL>30' variants.vcf -Ov -o variants_filtered.vcf

bcftools filter -i 'QUAL>30 && DP>=5' variants.vcf -Ov -o variants_DP5.vcf