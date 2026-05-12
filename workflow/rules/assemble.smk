rule stringtie:
    input:
        "results/aligned.bam"
    output:
        "results/transcripts.gtf"
    log:
        "logs/stringtie.log"
    benchmark:
        "benchmark/stringtie.txt"
    conda:
        "../envs/stringtie.yaml"
    shell:
        """
        stringtie {input} -o {output} > {log} 2>&1
        """