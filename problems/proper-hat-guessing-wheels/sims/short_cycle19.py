#!/usr/bin/env python3
"""Literal finite proper-cycle CNF, small m and q."""
import argparse
from itertools import product,combinations

def build(m,q,out):
    X=lambda i,a,c,b: 1+((i*q+a)*q+c)*q+b
    Q=range(q); cs=[]; n=m*q**3
    for i,a,c in product(range(m),Q,Q):
        L=[X(i,a,c,b) for b in Q if b not in (a,c)]
        cs.append(L);cs.extend([-x,-y] for x,y in combinations(L,2))
    for w in product(Q,repeat=m):
        if any(w[i]==w[(i+1)%m] for i in range(m)):continue
        cs.append([X(i,w[i-1],w[(i+1)%m],w[i]) for i in range(m)])
    with open(out,'w') as f:
        print('p cnf',n,len(cs),file=f)
        for c in cs:print(*c,0,file=f)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('q',type=int);p.add_argument('out');a=p.parse_args();build(a.m,a.q,a.out)
