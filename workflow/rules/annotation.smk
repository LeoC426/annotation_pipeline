rule filter_gtf:
    input:
        "results/transcripts.gtf"
    output:
        "results/annotation/final.gtf"
    log:
        "logs/filter_gtf.log"
    shell:
        """
        mkdir -p results/annotation
        python scripts/gtf_filter.py {input} {output} > {log} 2>&1
        """


rule plot_gtf_stats:
    input:
        "results/annotation/final.gtf"

    output:
        "results/plots/transcript_lengths.png"

    log:
        "logs/plot_gtf_stats.log"

    conda:
        "../envs/python_plot.yaml"

    shell:
        """
        mkdir -p results/plots

        python scripts/plot_gtf_stats.py \
            > {log} 2>&1
        """

rule plot_tpm_distribution:
    input:
        "results/transcripts.gtf"

    output:
        "results/plots/tpm_distribution.png"

    log:
        "logs/plot_tpm_distribution.log"

    conda:
        "../envs/python_plot.yaml"

    shell:
        """
        mkdir -p results/plots

        python scripts/plot_tpm_distribution.py \
            {input} \
            {output} \
            > {log} 2>&1
        """

rule plot_exons_per_transcript:
    input:
        "results/transcripts.gtf"

    output:
        "results/plots/exons_per_transcript.png"

    log:
        "logs/plot_exons_per_transcript.log"

    conda:
        "../envs/python_plot.yaml"

    shell:
        """
        mkdir -p results/plots

        python scripts/plot_exons_per_transcript.py \
            {input} \
            {output} \
            > {log} 2>&1
        """
