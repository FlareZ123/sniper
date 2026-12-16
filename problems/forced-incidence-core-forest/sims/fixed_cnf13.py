#!/usr/bin/env python3
"""Generate a DIMACS CNF for fixed-matching counterexamples, no solver dependencies."""
import argparse
import itertools as it
from pathlib import Path

def generate(n, symmetry=False):
    root=n-1; rows=range(root); vars={}; clauses=[]
    def var(key):
        if key not in vars:vars[key]=len(vars)+1
        return vars[key]
    def e(u,v):
        assert u!=v
        return var(('edge',u,v))
    def y(u,T): return var(('double',u,T))
    def add(c): clauses.append(tuple(c))
    for u in rows:
        for v in range(n):
            if u!=v:e(u,v)
    for k in range(2,n+1):
        for T in it.combinations(range(n),k):
            # Witness rows that hit T at least twice.
            Y=[y(u,T) for u in rows]
            for u in rows:
                z=-y(u,T)
                if u in T: add([z]+[e(u,v) for v in T if v!=u])
                else:
                    for v in T: add([z]+[e(u,w) for w in T if w!=v])
            # At least k-1 true of n-1 witness bits, equivalently no
            # n-k+1 bits are simultaneously false.
            for X in it.combinations(Y,n-k+1):add(X)
    # All directed Hamilton paths ending at root must contain a missing arc.
    for p in it.permutations(rows):
        p=p+(root,)
        add([-e(u,v) for u,v in zip(p,p[1:])])
    if symmetry:
        # Sort rows by outdegree. Simultaneous relabeling of occupied vertices
        # preserves P, the root and path existence. Exact threshold variables.
        for u in rows:
            E=[e(u,v) for v in range(n) if v!=u]
            for d in range(1,n):
                a=var(('outdegree_ge',u,d))
                for S in it.combinations(E,d):add([a]+[-s for s in S])
                for S in it.combinations(E,n-d):add([-a]+list(S))
        for u in range(root-1):
            for d in range(1,n):
                a=var(('outdegree_ge',u,d)); b=var(('outdegree_ge',u+1,d))
                add([-a,b])
                # Equal degrees: root-adjacent rows last.
                if d<n-1:
                    bnext=var(('outdegree_ge',u+1,d+1))
                    add([-a,bnext,-e(u,root),e(u+1,root)])
                else:add([-a,-e(u,root),e(u+1,root)])
    return vars,clauses

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('n',type=int);ap.add_argument('out',type=Path);ap.add_argument('--symmetry',action='store_true');a=ap.parse_args()
    V,C=generate(a.n,a.symmetry)
    with a.out.open('w') as f:
        print(f'p cnf {len(V)} {len(C)}',file=f)
        for c in C:print(*c,0,file=f)
    print('variables',len(V),'clauses',len(C))
