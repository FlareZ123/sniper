#!/usr/bin/env python3
"""Exact common-adjacent-exception subgroup decision for q8 W7.

The generic fixed-direction CNF is augmented by the effective-union
two-preimage tail rigidity cuts. No permutation or stationarity assumption.
"""
import argparse
import itertools as it
import w7_triple_patterns_agent89 as base

def make(n):
    base.H=tuple(range(n))
    E=tuple({0,1} for _ in base.H)
    f=base.make(E)
    orig=len(f.clauses)
    def hits(h,k,j,b,x):
        return [f.table[w,j,(b,)][x] for w in (h,k)]
    for h,k in it.combinations(base.H,2):
        D=set(base.Q)-{h,k}
        for y in sorted(D):
            sources=D-{y}
            g=lambda x: hits(h,k,6,x,y)
            R=lambda a: f.ids["reach",h,k,3,a,y]
            # If reach is false, at least two DIFFERENT effective
            # predecessor colours must be hit at the final site.
            for u in sorted(sources):
                outside=[v for x in sorted(sources-{u}) for v in g(x)]
                for a in sorted(D):
                    f.add(R(a),*outside)
            # If the effective union is contained in U of size two,
            # absence of a length-four path forces the alternating triples.
            for pair in it.combinations(sorted(sources),2):
                U=set(pair)
                S=D-({y}|U)
                C=D-S
                outside=[v for x in sorted(sources-U) for v in g(x)]
                t=f.var(("tight",h,k,y,pair))
                for a in sorted(C):
                    f.add(R(a),*outside)
                for a in sorted(S):
                    f.add(R(a),*outside,t)
                    for x in sorted(S-{a}):
                        f.add(R(a),*outside,*hits(h,k,3,a,x))
                for j,A in ((4,C),(5,S)):
                    for b,x in it.permutations(sorted(A),2):
                        f.add(-t,*hits(h,k,j,b,x))
    print("base clauses",orig,"tight-cut clauses",len(f.clauses)-orig)
    return f,E

def main():
    p=argparse.ArgumentParser()
    p.add_argument("n",type=int,choices=(5,6))
    p.add_argument("cnf",nargs="?")
    p.add_argument("--verify",nargs=2)
    a=p.parse_args()
    f,E=make(a.n)
    if a.cnf: f.write(a.cnf)
    print("H",a.n,"variables",len(f.ids),"clauses",len(f.clauses))
    if a.verify: base.verify(f,E,*a.verify)
if __name__=="__main__": main()
