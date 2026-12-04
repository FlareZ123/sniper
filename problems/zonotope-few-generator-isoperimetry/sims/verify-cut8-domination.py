#!/usr/bin/env python3
"""Replay the CUT8 radial-facet certificate using only Python exact integers.

Published facet list: Christof--Reinelt, SMAPO swcut_8.
Completeness: Deza--Dutour Sikiric, arXiv:1501.05407v6, doi:10.1111/itor.12194.
The checked rational variables are x_i=a_i^2; certificates store 10*x_i.
"""
import gzip
import hashlib
import itertools
from pathlib import Path
import re

base = Path(__file__).resolve().parent
raw = gzip.decompress((base / "swcut_8.gz").read_bytes())
assert hashlib.sha256(raw).hexdigest() == "200c67e1ab77d619927e18128ed46663c27ab03218e6e71d187409041fab85ee"
text = raw.decode("ascii")
edges = list(itertools.combinations(range(8), 2))
index = " ".join(chr(65+i)+chr(65+j) for i,j in edges)
assert re.search(r"INDEX\s+"+re.escape(index)+r"\s+INEQUALITIES_SECTION", text)
rows = {}
for line in text.splitlines():
    m = re.fullmatch(r"\s*\(\s*(\d+)\)\s+(.*?)\s*<=\s*(\S+)\s*", line)
    if m:
        k, h, rhs = int(m[1]), list(map(int,m[2].split())), int(m[3])
        assert k not in rows and len(h)==28
        rows[k] = (h,rhs)
assert list(rows) == list(range(1,148))
data = (base / "cut8-certificate-int.txt").read_bytes()
assert hashlib.sha256(data).hexdigest() == "bab3c62128758c2df117b3ff8f15ca38e80f11fd167fd5655a00d14a39ea138d"
cert = {}
for line in data.decode("ascii").splitlines():
    k,c,*x = line.split()
    assert int(k) not in cert
    cert[int(k)] = (int(c),x)
assert list(cert)==list(rows)
cuts = [[int(s[i]!=s[j]) for i,j in edges] for s in itertools.product((0,1),repeat=8)]
triangles = 0
min_margin = None
for k,(h,rhs) in rows.items():
    # The representative is valid and tight on the exact cut vertices.
    assert max(sum(a*b for a,b in zip(h,v)) for v in cuts)==rhs
    c,x=cert[k]
    assert c == 2*rhs-sum(h) and c>0
    nonzero=[(i,j,w) for (i,j),w in zip(edges,h) if w]
    if x==["triangle"]:
        assert len(nonzero)==3 and len({u for i,j,w in nonzero for u in (i,j)})==3
        assert all(abs(w)==c for i,j,w in nonzero)
        # Switched all-positive representative gives sum eps_i eps_j >= -1.
        assert nonzero[0][2]*nonzero[1][2]*nonzero[2][2]>0
        triangles += 1
        continue
    y=list(map(int,x))
    assert len(y)==8 and min(y)>=0
    assert all(y[i]*y[j]>=100*w*w for i,j,w in nonzero)
    assert sum(y)<=25*c
    margin=25*c-sum(y)
    min_margin=margin if min_margin is None else min(min_margin,margin)
assert triangles==1
print("CUT8: 147 representatives, 1 triangle, 146 exact domination certificates")
print("All cut validity checks and 146 certificate inequalities passed; min integer margin =",min_margin)
