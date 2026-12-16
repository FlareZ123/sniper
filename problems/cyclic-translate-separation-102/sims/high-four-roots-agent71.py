#!/usr/bin/env python3
"""Generate canonical four-high-point roots; verify full uncapped mode-0 logs."""
import hashlib
import itertools
from pathlib import Path
import random
import re
import sys

COUNTS = [10419, 10419, 10419, 10418]
NODES = [239738192, 239685377, 239766782, 239694819]
ROOT_SHA = [
    "2d22bb9ba514157e0a0c0d5553267d368467d91a936e6ac0e00d577792b06e66",
    "c3addc101f362d8b092c83b06a8cfae53d2623245cbab7bb50ae48825d3792c2",
    "3ff42990f2a19036698a0a8d0ee52ae09e692baee182637f0872cd693b0343e2",
    "0977d3724621e329d3b9696234519baa7e53179da231792afaaf6a344b4b1c12",
]
LOG_SHA = [
    "5ff34d75fa4310bd0cdb7a31fe7befa8130f7f58e2eb023bdbd400b6a6055b85",
    "cc9a92083d6cdeca202821f889dd4343cd8426c4900c10daf78230f4eaaef12a",
    "86de09487fe17823135d1a4bafe3f2d3f0457615cc04ed5dabc9e35247d9926e",
    "578dfd24817f70c4c987f2602fdc7f4aa60afd4eeee5bdee91fbe9b4fb724366",
]

def roots():
    out = []
    for a,b,c in itertools.combinations(range(1,102),3):
        gap = (a,b-a,c-b,102-c)
        if gap == min(gap[i:]+gap[:i] for i in range(4)):
            out.append((0,a,b,c))
    assert len(out) == 41675 and len(set(out)) == 41675
    random.Random(71).shuffle(out)
    return [out[i::4] for i in range(4)]

def digest(data):
    return hashlib.sha256(data).hexdigest()

def generate(folder):
    folder.mkdir(parents=True,exist_ok=True)
    for i,rs in enumerate(roots()):
        data = "".join("4 "+" ".join(map(str,h))+"\n" for h in rs).encode()
        assert len(rs)==COUNTS[i]
        assert digest(data)==ROOT_SHA[i]
        (folder/f"roots4_{i}.txt").write_bytes(data)

def verify(folder):
    expected = roots()
    for i,rs in enumerate(expected):
        rb = (folder/f"roots4_{i}.txt").read_bytes()
        lb = (folder/f"census4v2_{i}.log").read_bytes()
        assert digest(rb)==ROOT_SHA[i]
        assert digest(lb)==LOG_SHA[i]
        root_lines = rb.decode().splitlines()
        lines = lb.decode().splitlines()
        assert len(lines)==COUNTS[i]+1
        assert lines[-1]==f"DONE {COUNTS[i]} {NODES[i]}"
        total=0
        for j,(line,h) in enumerate(zip(lines[:-1],rs),1):
            assert root_lines[j-1]=="4 "+" ".join(map(str,h))
            m=re.fullmatch(r"UNSAT root=(\d+) nodes=(\d+) total=(\d+) H=([\d,]+) p=([\d,]+)",line)
            assert m and int(m[1])==j
            total+=int(m[2])
            assert int(m[3])==total
            assert m[4]==",".join(map(str,h))+","
        assert total==NODES[i]
        print(i,COUNTS[i],total,"UNSAT")
    print("ALL",sum(COUNTS),sum(NODES),"UNSAT")

if __name__=="__main__":
    {"generate":generate,"verify":verify}[sys.argv[1]](Path(sys.argv[2]))
