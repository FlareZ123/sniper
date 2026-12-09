#!/usr/bin/env python3
"""Exact finite certificate for the degree-four palette cycle extension lemma.

Usage: python cycle4_extension_certificate.py CADICAL OUTPUT_DIR
       lean --run PaletteCycleLRAT.lean OUTPUT_DIR
Python 3.10+; CaDiCaL with --lrat support. No third-party Python packages.
"""
import itertools
from functools import lru_cache, reduce
from operator import or_
from pathlib import Path
import subprocess
import sys

A = range(4)
PAIRS = [(a,b) for a in A for b in range(a,4)]
FAR = [None] + [(a,b) for a in A for b in A if a != b]
NEAR = [
    sum(1 << (4*x+y) for x in A for y in A
        if tuple(sorted((x,y))) not in fs)
    for fs in itertools.combinations(PAIRS,2)
]
FMASK = [sum(1 << (4*x+x) for x in A)] + [
    1 << (4*x+y) for x,y in FAR[1:]
]
TS = [
    tuple(sum(1 << (4*y+z) for z in A
              if M >> (4*y+z) & 1 and not (F >> (4*x+z) & 1))
          for x in A for y in A)
    for M in NEAR for F in FMASK
]
assert len(TS) == 585

def image(S,T):
    return reduce(or_, (T[i] for i in range(16) if S >> i & 1),0)

@lru_cache(None)
def images(S):
    return {image(S,T) for T in TS}

def minimal(ss):
    out=[]
    for x in sorted(ss,key=int.bit_count):
        if not any(x & y == y for y in out):
            out.append(x)
    return set(out)

def transpose(S):
    return sum(1 << (4*y+x) for x in A for y in A if S >> (4*x+y) & 1)

def good(S):
    return sum(sum(S >> (4*x+y) & 1 for x in A)>=2 for y in A)

def check_states():
    L={}
    for s,steps in [(2,5),(3,2)]:
        S={sum(1 << (4*x+y) for y in Y)
           for x in A for Y in itertools.combinations(A,s)}
        L[s]=[S]
        for j in range(1,steps+1):
            S=minimal(set().union(*(images(x) for x in S)))
            L[s].append(S)
            print("antichain",s,j,len(S),min(x.bit_count() for x in S),
                  min(map(good,S)),flush=True)
    assert [len(S) for S in L[2][1:]] == [216,234,546,660,763]
    assert all(S.bit_count()>=8 and good(S)>=3 for S in L[2][5])
    for n in range(6,12):
        l=n//2
        r=n-l
        branches=[(2,3),(3,2)] if n<8 else [(2,2)]
        for s,t in branches:
            for j,M in enumerate(NEAR):
                local=TS[j*len(FAR):(j+1)*len(FAR)]
                U=minimal({image(x,T) for x in L[s][l-2] for T in local})
                V=minimal({transpose(image(x,T)) for x in L[t][r-2] for T in local})
                assert all(x & y for x in U for y in V),(n,s,t,j)
            print("midpoint PASS",n,s,t,45,flush=True)
    for word in [(0,0,3,3,1,2),(0,0,3,3,0,2,2)]:
        n=len(word)
        for i in range(n):
            assert tuple(sorted((word[i-1],word[i]))) not in [(0,1),(2,3)]
            assert word[i-1]!=word[(i+1)%n]
    print("finite-state PASS",flush=True)

REPS=[((0,0),(1,1)),((0,0),(0,1)),((0,0),(1,2)),
      ((0,1),(0,2)),((0,1),(2,3))]

def cnf(n,rep):
    v=lambda i,k:1+23*i+k
    cl=[]
    for i in range(n):
        near=[v(i,j) for j in range(10)]
        farv=[v(i,j) for j in range(10,23)]
        # At least two nearest selections; at most two.
        for a in near:
            cl.append([b for b in near if b!=a])
        for a,b,c in itertools.combinations(near,3):
            cl.append([-a,-b,-c])
        cl.append(farv)
        for a,b in itertools.combinations(farv,2):
            cl.append([-a,-b])
    # Each cyclic assignment must be forbidden somewhere.
    for X in itertools.product(A,repeat=n):
        clause=[]
        for i in range(n):
            clause.append(v(i,PAIRS.index(tuple(sorted((X[i-1],X[i]))))))
            p=(X[i-1],X[(i+1)%n])
            clause.append(v(i,10+FAR.index(None if p[0]==p[1] else p)))
        cl.append(clause)
    a,b=REPS[rep]
    cl.extend([[v(0,PAIRS.index(a))],[v(0,PAIRS.index(b))]])
    return "p cnf %d %d\n"%(23*n,len(cl)) + "".join(
        " ".join(map(str,c))+" 0\n" for c in cl
    )

def make_proofs(cadical,directory):
    directory=Path(directory)
    directory.mkdir(parents=True,exist_ok=True)
    for n in [4,5]:
        for i in range(5):
            stem=directory/f"{n}-{i}"
            f=stem.with_suffix(".cnf")
            p=stem.with_suffix(".lrat")
            f.write_text(cnf(n,i))
            result=subprocess.run([cadical,"--lrat",str(f),str(p)],
                                  stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
                                  text=True)
            stem.with_suffix(".log").write_text(result.stdout)
            assert result.returncode==20 and p.exists(),(n,i,result.stdout)
            print("LRAT generated",n,i,flush=True)

if __name__=="__main__":
    check_states()
    if len(sys.argv)==3:
        make_proofs(*sys.argv[1:])
    elif len(sys.argv)!=1:
        raise SystemExit(__doc__)
