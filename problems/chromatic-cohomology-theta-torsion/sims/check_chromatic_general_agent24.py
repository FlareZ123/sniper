#!/usr/bin/env python3
"""Direct integer Smith checks of the A5 high-grade and A3 cone theorems.
No support reduction or cone quotient is used in the constructed matrix.
Requires Python 3 and sympy. CLI defaults: all simple graphs n<=5 and
random n=6..8, plus wheels and random cones. Larger runs use --max-n etc.
"""
from itertools import combinations, product
from functools import lru_cache
from collections import defaultdict
from random import Random
import argparse
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

@lru_cache(None)
def exponents(n, cap, total):
    if n == 0:
        return ((),) if total == 0 else ()
    if total < 0 or total > n * cap:
        return ()
    return tuple((i,) + a for i in range(max(0, total-(n-1)*cap), min(cap,total)+1)
                 for a in exponents(n-1, cap, total-i))

def direct_matrix(n, edges, m, j):
    """Columns are literal degree-j vertex labellings, rows edge labellings.
    Edge product nonzero exactly when original endpoint sum <= m-1.
    Include all zero rows too: this matters for the free rank.
    """
    cap=m-1
    eb=exponents(n-1,cap,j)
    row_index={a:i for i,a in enumerate(eb)}
    rows=[{} for _ in range(len(eb)*len(edges))]
    for c,a in enumerate(exponents(n,cap,j)):
        for k,(u,v) in enumerate(edges):
            if a[u]+a[v] <= cap:
                b=(a[u]+a[v],)+tuple(a[i] for i in range(n) if i not in (u,v))
                rows[k*len(eb)+row_index[b]][c]=1
    return rows

def smith_rows(rows):
    """Integral unit pivots; compute the residual SNF exactly."""
    n=len(rows)
    active=set(range(n))
    cols=defaultdict(set)
    for i, row in enumerate(rows):
        for j in row: cols[j].add(i)
    stack=[(i,j) for i,row in enumerate(rows) for j,a in row.items() if abs(a)==1]
    pivots=0
    while stack:
        i,j=stack.pop()
        if i not in active or abs(rows[i].get(j,0))!=1: continue
        pivot=rows[i][j]
        row=rows[i]
        for k in list(cols[j]-{i}):
            factor=rows[k][j]*pivot
            for l,b in row.items():
                old=rows[k].get(l,0)
                new=old-factor*b
                if new:
                    rows[k][l]=new; cols[l].add(k)
                    if abs(new)==1: stack.append((k,l))
                elif old:
                    del rows[k][l]; cols[l].discard(k)
        for l in row: cols[l].discard(i)
        active.remove(i); pivots+=1
    ids=[i for i in sorted(active) if rows[i]]
    js=sorted({j for i in ids for j in rows[i]})
    if not ids or not js: return n-pivots, []
    M=Matrix([[rows[i].get(j,0) for j in js] for i in ids])
    D=smith_normal_form(M,domain=ZZ)
    diag=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
    return n-pivots-len(diag),[x for x in diag if x>1]

def invariants(two,five):
    both=min(two,five)
    return [2]*(two-both)+[5]*(five-both)+[10]*both

def counts(n,edges):
    E=set(edges)
    def has(a,b): return tuple(sorted((a,b))) in E
    t=sum(all(has(a,b) for a,b in combinations(T,2)) for T in combinations(range(n),3))
    k4=0;c4=0
    for a,b,c,d in combinations(range(n),4):
        f=sum(has(i,j) and has(k,l) for i,j,k,l in ((a,b,c,d),(a,c,b,d),(a,d,b,c)))
        k4+=f==3
        c4+=f*(f-1)//2
    return c4,k4,t

def check_a5(n,edges):
    if n<2: return
    c4,k4,t=counts(n,edges)
    got=smith_rows(direct_matrix(n,edges,5,4*n-7))
    want=(c4-k4,invariants(k4,t))
    assert got==want,(n,edges,got,want)

def independent_counts(n,edges):
    out=[0]*(n+1)
    masks=[(1<<a)|(1<<b) for a,b in edges]
    for s in range(1<<n):
        if all((s&e)!=e for e in masks): out[s.bit_count()]+=1
    return out

def connected(n,edges):
    if n==0: return False
    seen={0}
    while True:
        new=seen|{b for a,b in edges if a in seen}|{a for a,b in edges if b in seen}
        if new==seen: return len(seen)==n
        seen=new

def bipartite(n,edges):
    c={}
    adj=[[] for _ in range(n)]
    for a,b in edges: adj[a].append(b);adj[b].append(a)
    for i in range(n):
        if i in c: continue
        c[i]=0;todo=[i]
        while todo:
            a=todo.pop()
            for b in adj[a]:
                if b not in c: c[b]=1-c[a];todo.append(b)
                elif c[a]==c[b]: return False
    return True

def check_cone(r,base,verbose=False):
    assert r>=2 and connected(r,base)
    n=r+1
    G=tuple(base)+tuple((a,r) for a in range(r))
    independent=independent_counts(r,base)
    maxk=max(k for k,a in enumerate(independent) if a)
    expected={3:([3]*(r-1) if bipartite(r,base) else [3]*(r-1)+[6])}
    expected.update({k+2:[3]*independent[k] for k in range(2,maxk+1)})
    results={}
    for delta in range(0,2*n+1):
        _,tor=smith_rows(direct_matrix(n,G,3,2*n-delta))
        assert tor==expected.get(delta,[]),(r,base,delta,tor,expected.get(delta,[]))
        if tor:results[delta]=tor
    if verbose: print('cone',r,'base_edges',len(base),'torsion', {k:{x:v.count(x) for x in sorted(set(v))} for k,v in results.items()},flush=True)

def main():
    p=argparse.ArgumentParser();p.add_argument('--max-n',type=int,default=5);p.add_argument('--random',type=int,default=50);p.add_argument('--wheel-max',type=int,default=8);p.add_argument('--cone-random',type=int,default=20);a=p.parse_args()
    count=0
    for n in range(2,a.max_n+1):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            G=tuple(e for k,e in enumerate(E) if mask>>k&1)
            check_a5(n,G);count+=1
        print('A5 exhaustive n',n,'cumulative',count,flush=True)
    rng=Random(20261206)
    for n in range(max(6,a.max_n+1),9):
        E=list(combinations(range(n),2))
        for t in range(a.random):
            prob=rng.random();G=tuple(e for e in E if rng.random()<prob);check_a5(n,G);count+=1
    print('A5 PASS',count,flush=True)
    for r in range(3,a.wheel_max+1):
        E=tuple(sorted({tuple(sorted((i,(i+1)%r))) for i in range(r)}))
        check_cone(r,E,True)
    countc=0
    for r in range(2,7):
        E=list(combinations(range(r),2))
        for t in range(a.cone_random):
            prob=rng.random();G=tuple(e for e in E if rng.random()<prob)
            if connected(r,G):check_cone(r,G);countc+=1
    print('Cone PASS',a.wheel_max-2,'wheels,',countc,'random connected bases',flush=True)
if __name__=='__main__': main()
