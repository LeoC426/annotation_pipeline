configfile: "config/config.yaml"

rule all:
    input:
        "results/annotation/final.gtf"

include: "workflow/rules/download.smk"
include: "workflow/rules/qc.smk"
include: "workflow/rules/align.smk"
include: "workflow/rules/assemble.smk"
include: "workflow/rules/annotation.smk"
