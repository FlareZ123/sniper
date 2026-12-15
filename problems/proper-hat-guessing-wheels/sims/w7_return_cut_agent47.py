#!/usr/bin/env python3
"""A47 strengthened A89 W7 triple-pattern CNF.

Same three-hub cases, with exact reverse reachability, explicit column
regularity, and the proved four-full-row obstruction. No new symmetry
normalization. SAT models replay the literal pair words via A89 verifier.
"""
import argparse
import itertools as it
import w7_triple_patterns_agent89 as base
from w7_low_exception_triples_agent89 import cases, name, bit, N

HARD=("000-003-006","000-003-012","000-003-024",
      "001-002-006","001-002-012","001-002-024",
      "001-002-048","001-002-065","001-002-068","001-002-096")

def make(E):
    f=base.make(E)
    cut_count=0
    for h,k in it.combinations(base.H,2):
        D=tuple(x for x in base.Q if x not in (h,k))
        U=E[h]|E[k]
        if base.independent(U): continue
        def hit(w,j,b,x):
            assert j not in E[w]
            return f.table[w,j,(b,)][x]
        # At exactly two adjacent exceptions, even the fully arbitrary
        # first exception has no size-five column (A89). With a one-sided
        # first exception, each column has exactly two distinct effective
        # hits, hence explicit exact cardinality is redundant but useful.
        first=next((j for j in U if (j+1)%N in U),None) if len(U)==2 else None
        if first is not None:
            j=(first+2)%N
            one_first=first not in E[h] or first not in E[k]
            one_second=(first+1)%N not in E[h] or (first+1)%N not in E[k]
            for a in D:
                hits=[hit(w,j,b,a) for b in D if b!=a for w in (h,k)]
                f.add(*hits)
                if one_first:
                    for omitted in range(len(hits)):
                        f.add(*(v for i,v in enumerate(hits) if i!=omitted))
                    for abc in it.combinations(hits,3):
                        f.add(*(-v for v in abc))
            if one_first and one_second:
                ell=N-4
                for F in it.combinations(D,4):
                    f.add(*(-f.ids["reach",h,k,ell,a,b] for a in F for b in D))
                    cut_count+=1
        # Exact backward support for the A89 forward-only reachability
        # implications. Choose identical longest ordinary run as base.
        runs=[]
        for start in range(N):
            if start in U or (start-1)%N not in U: continue
            run=[]
            while (start+len(run))%N not in U:
                run.append((start+len(run))%N)
            runs.append(run)
        run=max(runs,key=lambda r:(len(r),-r[0])) if runs else []
        if len(run)<2: continue
        for ell,j in enumerate(run[1:]):
            for a,b in it.product(D,repeat=2):
                out=f.ids["reach",h,k,ell,a,b]
                if ell==0:
                    if a==b: f.add(-out)
                    else:
                        f.add(-out,-hit(h,j,a,b))
                        f.add(-out,-hit(k,j,a,b))
                    continue
                ps=[]
                for u in D:
                    if u==b: continue
                    p=f.var(("support47",h,k,ell,a,u,b))
                    prev=f.ids["reach",h,k,ell-1,a,u]
                    x,y=hit(h,j,u,b),hit(k,j,u,b)
                    f.add(-p,prev); f.add(-p,-x); f.add(-p,-y)
                    f.add(p,-prev,x,y)
                    ps.append(p)
                f.add(-out,*ps)
    f.cut_count=cut_count
    return f

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--list",action="store_true")
    p.add_argument("case",nargs="?")
    p.add_argument("cnf",nargs="?")
    p.add_argument("--verify",nargs=2)
    a=p.parse_args()
    if a.list:
        print("\n".join(HARD));return
    P={name(t):t for t in cases()}
    t=P[a.case]
    E=tuple({i for i in range(N) if bit(x,i)} for x in t)
    f=make(E)
    assert f.cut_count>0
    if a.cnf: f.write(a.cnf)
    print(a.case,"vars",len(f.ids),"clauses",len(f.clauses),"full-row cuts",f.cut_count,flush=True)
    if a.verify: base.verify(f,E,*a.verify)
if __name__=="__main__": main()
