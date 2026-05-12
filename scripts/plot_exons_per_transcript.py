import sys
import re
from collections import defaultdict, Counter
import matplotlib.pyplot as plt

gtf = sys.argv[1]
out = sys.argv[2]

exon_counts = defaultdict(int)

with open(gtf) as f:
    for line in f:
        if line.startswith("#"):
            continue

        cols = line.strip().split("\t")

        if cols[2] == "exon":

            attrs = cols[8]

            match = re.search(r'transcript_id "([^"]+)"', attrs)

            if match:
                tid = match.group(1)
                exon_counts[tid] += 1

counts = Counter(exon_counts.values())

x = sorted(counts.keys())
y = [counts[i] for i in x]

plt.bar(x, y)

plt.xlabel("Exons per transcript")
plt.ylabel("Transcript count")
plt.title("Transcript Structural Complexity")

plt.savefig(out)