import sys
import re
import pandas as pd
import matplotlib.pyplot as plt
import numpy as np

gtf = sys.argv[1]
out = sys.argv[2]

tpms = []

with open(gtf) as f:
    for line in f:
        if line.startswith("#"):
            continue

        cols = line.strip().split("\t")

        if cols[2] == "transcript":

            attrs = cols[8]

            match = re.search(r'TPM "([^"]+)"', attrs)

            if match:
                tpms.append(float(match.group(1)))

df = pd.DataFrame({"TPM": tpms})

log_tpm = np.log10(df["TPM"] + 1)

plt.hist(log_tpm, bins=30)

plt.xlabel("log10(TPM + 1)")

plt.xlabel("TPM")
plt.ylabel("Transcript count")
plt.title("TPM Distribution")

plt.savefig(out)