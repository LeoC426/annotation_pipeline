rule star_index:
    input:
        "data/genome.fa.gz"
    output:
        directory("data/star_index")
    log:
        "logs/star_index.log"
    conda:
        "../envs/star.yaml"
    shell:
        """
        mkdir -p data/star_index
        gunzip -c {input} > data/genome.fa
        STAR --runMode genomeGenerate \
             --genomeDir data/star_index \
             --genomeFastaFiles data/genome.fa \
             --genomeSAindexNbases 10 \
             > {log} 2>&1
        """

rule star_align:
    input:
        reads="data/reads.fastq",
        index="data/star_index"
    output:
        "results/star_Aligned.out.bam"
    threads: config["threads"]
    log:
        "logs/star_align.log"
    benchmark:
        "benchmark/star_align.txt"
    conda:
        "../envs/star.yaml"
    params:
        out_prefix="results/star_"
    shell:
        """
        mkdir -p results
        
        STAR --genomeDir {input.index} \
             --readFilesIn {input.reads} \
             --runThreadN {threads} \
             --limitBAMsortRAM 4000000000 \
             --outSAMtype BAM Unsorted \
             --outFileNamePrefix {params.out_prefix} \
             > {log} 2>&1
        """

rule sort_bam:
    input:
        "results/star_Aligned.out.bam"
    output:
        "results/aligned.bam"
    log:
        "logs/samtools_sort.log"
    benchmark:
        "benchmark/samtools_sort.txt"
    threads: config["threads"]
    conda:
        "../envs/samtools.yaml"
    shell:
        """
        samtools sort \
            -@ {threads} \
            -o {output} \
            {input} \
            > {log} 2>&1
        """
