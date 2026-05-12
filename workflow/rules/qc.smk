rule fastqc:
    input:
        "data/reads.fastq"
    output:
        html="results/qc/reads_fastqc.html",
        zip="results/qc/reads_fastqc.zip"
    conda:
        "../envs/fastqc.yaml"
    log:
        "logs/fastqc.log"
    benchmark:
        "benchmark/fastqc.txt"
    shell:
        """
        mkdir -p results/qc

        fastqc {input} \
            -o results/qc \
            > {log} 2>&1
        """