#!/usr/bin/env python3
"""Independent all-ear-mask interface census, and roster comparison."""
import collections
import hashlib
import pathlib
import subprocess
import tempfile

root = pathlib.Path(__file__).resolve().parent
want = {
    ("D", "2", "4,4,12,"): 64,
    ("D", "1", "4,5,11,"): 60,
    ("D", "1", "5,5,10,"): 20,
    ("T", "1", "6,6,8,"): 7,
}
with tempfile.TemporaryDirectory() as d:
    exe = str(pathlib.Path(d) / "interface84")
    subprocess.run(["g++", "-std=c++17", "-O3", "-fopenmp",
                    str(root / "Equality20Interface84.cpp"), "-o", exe], check=True)
    s = subprocess.check_output([exe], text=True)
lines = s.splitlines()
assert "TOTAL_D 3556678 134432035 529" in lines
assert lines[-1] == "DONE 151"
neg = [x.split() for x in lines if x.startswith("NEG ")]
assert len(neg) == 151
assert all(len(x[-1]) == 190 and set(x[-1]) <= {"0", "1"} for x in neg)
assert collections.Counter((x[1], x[5], x[6]) for x in neg) == want
assert len({x[-1] for x in neg}) == 151
keys = sorted(x[-1] for x in neg)
digest = hashlib.sha256(("\n".join(keys) + "\n").encode()).hexdigest()
assert digest == "c4b3a479f400340af1076de36535a013a1bcf43ad6cee51466ef3c595568ad9a"
print(s, end="")
print("PASS: exact canonical roster matches A45, independently generated")
