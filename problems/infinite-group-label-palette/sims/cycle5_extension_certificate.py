#!/usr/bin/env python3
"""Exact short-cycle counterexample certificates for five-symbol cycle lemma.

Usage: python cycle5_extension_certificate.py CADICAL OUTPUT_DIR
       lean --run PaletteCycle5LRAT.lean OUTPUT_DIR
All longer cycles are covered by the analytic mixing argument in the proof.
"""
import itertools
from pathlib import Path
import subprocess
import sys

A=range(5)
PAIRS=[(a,b) for a in A for b in range(a,5)]
FAR=[None]+[(a,b) for a in A for b in A if a!=b]

def orbit_reps():
    perms=list(itertools.permutations(A))
    reps=[]
    remaining=set(itertools.combinations(PAIRS,3))
    assert len(remaining)==455
    while remaining:
        rep=min(remaining)
        reps.append(rep)
        orbit={tuple(sorted(tuple(sorted((p[a],p[b]))) for a,b in rep))
               for p in perms}
        remaining-=orbit
    assert len(reps)==13
    return reps

def cnf(n,rep):
    v=lambda i,k:1+36*i+k
    cl=[]
    for i in range(n):
        near=[v(i,j) for j in range(15)]
        farv=[v(i,j) for j in range(15,36)]
        for a,b in itertools.combinations(near,2):
            cl.append([c for c in near if c not in (a,b)])
        for comb in itertools.combinations(near,4):
            cl.append([-a for a in comb])
        cl.append(farv)
        for a,b in itertools.combinations(farv,2):
            cl.append([-a,-b])
    for X in itertools.product(A,repeat=n):
        clause=[]
        for i in range(n):
            clause.append(v(i,PAIRS.index(tuple(sorted((X[i-1],X[i]))))))
            p=(X[i-1],X[(i+1)%n])
            clause.append(v(i,15+FAR.index(None if p[0]==p[1] else p)))
        cl.append(clause)
    for a in rep:
        cl.append([v(0,PAIRS.index(a))])
    assert len(cl)=={4:7352,5:11533}[n]
    return "p cnf %d %d\n"%(36*n,len(cl))+"".join(
        " ".join(map(str,c))+" 0\n" for c in cl
    )

def main(cadical,directory):
    directory=Path(directory)
    directory.mkdir(parents=True,exist_ok=True)
    for n in [4,5]:
        for i,rep in enumerate(orbit_reps()):
            stem=directory/f"{n}-{i}"
            f=stem.with_suffix(".cnf")
            p=stem.with_suffix(".lrat")
            f.write_text(cnf(n,rep))
            result=subprocess.run([cadical,"--lrat",str(f),str(p)],
                                  stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
                                  text=True)
            stem.with_suffix(".log").write_text(result.stdout)
            assert result.returncode==20 and p.exists(),(n,i,result.stdout)
            print("LRAT generated",n,i,flush=True)

if __name__=="__main__":
    if len(sys.argv)!=3:
        raise SystemExit(__doc__)
    main(*sys.argv[1:])
