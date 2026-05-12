import sys

inp = sys.argv[1]
out = sys.argv[2]

with open(inp) as f, open(out, "w") as o:
    for line in f:
        if "transcript" in line:
            o.write(line)