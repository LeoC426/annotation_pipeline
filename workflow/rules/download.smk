rule download_genome:
    output:
        "data/genome.fa.gz"
    log:
        "logs/download_genome.log"
    params:
        url=config["genome_url"]
    shell:
        """
        wget {params.url} -O {output} > {log} 2>&1
        """

rule download_reads:
    conda:
        "../envs/sra.yaml"
    output:
        temp("data/{sample}.fastq")
    log:
        "logs/download_{sample}_reads.log"
    params:
        acc=config["accession"]
    shell:
        """
        fasterq-dump {params.acc} \
            --split-files \
            -O data
            > {log} 2>&1
        mv data/{params.acc}*.fastq {output}
        """