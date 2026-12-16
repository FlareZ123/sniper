#!/usr/bin/env python3
"""Independent pure-Python exact verification of n10 C-survivor arithmetic.

Read complete stdout/stderr of exact_tournament10_classes20.cpp with
DUMP_CONSISTENT_B=1. Each CANDIDATE_B line contains a B for which
the full GF(2) system is consistent. Independently reconstruct the
linear equations, enumerate all binary C and check integer mixed walks.
Requires no third-party packages.

Usage: python verify_n10_survivors20.py < n10_survivors_and_census.log
Expected: 944 B, 1,636 C, no exact products, free-dim counts as below.
"""
import collections
import itertools
import sys
import time

N = 10
EDGES = list(itertools.combinations(range(N), 2))
INDEX = {e:i for i,e in enumerate(EDGES)}

def eidx(i,j):
    return INDEX[min(i,j),max(i,j)]

def check_factor(mask):
    available = [e for e in range(len(EDGES)) if not mask>>e&1]
    variable = {e:i for i,e in enumerate(available)}
    pivot = {}
    for i,j in EDGES:
        augmented = 1<<len(available)
        for k in range(N):
            if k in (i,j):
                continue
            if mask>>eidx(i,k)&1:
                pos=eidx(j,k)
                if pos in variable:
                    augmented ^= 1<<variable[pos]
            if mask>>eidx(j,k)&1:
                pos=eidx(i,k)
                if pos in variable:
                    augmented ^= 1<<variable[pos]
        while True:
            coeff = augmented&((1<<len(available))-1)
            if coeff == 0:
                assert augmented == 0, "C++ consistent but Python inconsistent"
                break
            p=coeff.bit_length()-1
            if p not in pivot:
                pivot[p]=augmented
                break
            augmented ^= pivot[p]

    frees = [p for p in range(len(available)) if p not in pivot]
    assert len(frees) <= 22
    base = 0
    for p in sorted(pivot):
        equation=pivot[p]
        selected=(equation&((1<<len(available))-1)&base).bit_count()%2
        if selected != ((equation>>len(available))&1):
            base |= 1<<p
    kernel = []
    for q in frees:
        w=1<<q
        for p in sorted(pivot):
            equation=pivot[p]
            if (equation&((1<<len(available))-1)&w).bit_count()%2:
                w |= 1<<p
        kernel.append(w)
    checked=0
    for bits in range(1<<len(frees)):
        assignment=base
        for j,w in enumerate(kernel):
            if bits>>j&1:
                assignment ^= w
        cmask=sum(1<<available[i] for i in range(len(available))
                  if assignment>>i&1)
        for i,j in EDGES:
            total=sum(((mask>>eidx(i,k))&1)*((cmask>>eidx(k,j))&1)
                      +((mask>>eidx(j,k))&1)*((cmask>>eidx(k,i))&1)
                      for k in range(N) if k not in (i,j))
            if total != 1:
                break
        else:
            raise AssertionError(("EXACT n10 factor found",mask,cmask))
        checked+=1
    return len(frees),checked

def main():
    start=time.monotonic()
    counts=collections.Counter()
    seen=set()
    Ctotal=0
    terminal=False
    for line in sys.stdin:
        if line.startswith("CANDIDATE_B "):
            parts=line.split()
            assert len(parts)==4,parts
            b=int(parts[3])
            assert b not in seen,("duplicate B mask",b)
            seen.add(b)
            free,checked=check_factor(b)
            counts[free]+=1
            Ctotal+=checked
        elif line.startswith("EXHAUSTED n=10"):
            terminal=True
            assert "B=140630016" in line
            assert "GF2=944" in line
            assert "integer-C=1636" in line
            assert "exact=0" in line
    assert terminal,"Missing complete n10 range report"
    assert len(seen)==944,len(seen)
    assert Ctotal==1636,Ctotal
    assert counts=={0:674,1:201,2:14,3:47,4:8},counts
    print("PASS n=10 independent enumeration B=",len(seen),
          "C=",Ctotal,"free-dim spectrum=",dict(sorted(counts.items())),
          "seconds=",round(time.monotonic()-start,3))

if __name__=="__main__":
    main()
