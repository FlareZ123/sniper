#!/usr/bin/env python3
"""Independent exact checker for the generated witness file.

Uses NetworkX's Wright--Richmond--Odlyzko--McKay unlabeled-tree generator,
not leaf extension. Tests ALL prime-period residues by integer bitsets;
no assumptions about the solver's host reductions or embedding search.
"""
import argparse
from math import prod
import networkx as nx

PRIMES = (2,3,5,7,11,13)

def code(adj):
    def root(u,p):
        return '('+''.join(sorted(root(v,u) for v in adj[u] if v!=p))+')'
    return min(root(u,-1) for u in range(len(adj)))

def parse(s):
    adj=[]; edges=[]; stack=[]
    for c in s:
        if c=='(':
            u=len(adj); adj.append([])
            if stack:
                v=stack[-1]; adj[u].append(v); adj[v].append(u); edges.append((v,u))
            elif u!=0: raise ValueError('multiple roots')
            stack.append(u)
        elif c==')':
            if not stack: raise ValueError('unbalanced code')
            stack.pop()
        else: raise ValueError('invalid code')
    assert adj and not stack
    return adj,edges

def period(n):
    ps=[p for p in PRIMES if p<n]; P=prod(ps); full=(1<<P)-1
    bad={p:tuple((full//((1<<p)-1))<<r for r in range(p)) for p in ps}
    divs=[tuple(p for p in ps if d%p==0) for d in range(n)]
    return P,full,bad,divs

def check(n,tree,perms,period_data):
    adj,edges=parse(tree); assert len(adj)==n
    P,full,bad,divs=period_data
    cov=0
    for s in perms:
        labels=[int(x,16) for x in s]
        assert sorted(labels)==list(range(n)),(n,tree,s)
        # Forward labeling and its reflection, both explicitly checked.
        for reverse in (False,True):
            F=0
            for u,v in edges:
                x,y=labels[u],labels[v]
                if reverse:x,y=n-1-x,n-1-y
                for p in divs[abs(x-y)]: F|=bad[p][-x%p]
            cov|=full^F
    assert cov==full,(n,tree,'missing',P-cov.bit_count())

def main():
    ap=argparse.ArgumentParser();ap.add_argument('cert');ap.add_argument('--maxn',type=int,default=16);a=ap.parse_args()
    assert 1<=a.maxn<=16
    seen={n:set() for n in range(1,a.maxn+1)}
    data={n:period(n) for n in seen}; count={n:0 for n in seen}
    for line in open(a.cert,encoding='ascii'):
        x,tree,*perms=line.split();n=int(x)
        if n>a.maxn:continue
        assert n in seen and tree not in seen[n] and perms
        check(n,tree,perms,data[n]);seen[n].add(tree);count[n]+=len(perms)
    for n in seen:
        if n==1: expected={'()'}
        else: expected={code([list(g[u]) for u in range(n)]) for g in nx.nonisomorphic_trees(n)}
        assert seen[n]==expected,(n,'missing',len(expected-seen[n]),'extra',len(seen[n]-expected))
        print(f'n={n} types={len(expected)} witnesses={count[n]} full_period={data[n][0]} PASS',flush=True)
    print('All trees, all prime-period residues certified.')

if __name__=='__main__':main()
