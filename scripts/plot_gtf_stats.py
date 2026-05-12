import pandas as pd
import matplotlib.pyplot as plt

gtf = "results/annotation/final.gtf"

lengths = []

with open(gtf) as f:
    for line in f:
        if line.startswith("#"):
            continue

        cols = line.strip().split("\t")

        feature = cols[2]

        if feature == "transcript":
            start = int(cols[3])
            end = int(cols[4])

            lengths.append(end - start)

df = pd.DataFrame({"length": lengths})

plt.hist(df["length"], bins=30)

plt.xlabel("Transcript length")
plt.ylabel("Count")
plt.title("Transcript Length Distribution")

plt.savefig("results/plots/transcript_lengths.png")
