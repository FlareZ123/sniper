#!/usr/bin/env python3
"""Exact stdlib reconstruction of positive sixth-power orbit reserves.
The tracked integer ray supports are sufficient: solve their linear system
by modular pivot selection and fraction-free Bareiss elimination, then check
positivity and every rational equation. No optimizer or floating point.
"""
from itertools import combinations, permutations
from collections import Counter
from math import comb, factorial, prod
from fractions import Fraction
from pathlib import Path
import gzip

def comps(n, k):
    if n == 1:
        yield (k,); return
    for i in range(k + 1):
        for v in comps(n - 1, k - i):
            yield (i,) + v

def rootpow(i,j,k):
    return {tuple(a if h==i else k-a if h==j else 0 for h in range(8)):
            (-1)**(k-a)*comb(k,a) for a in range(k+1)}

def target(edges):
    q, A, S, result = Counter(), Counter(), Counter(), Counter()
    for i,j in edges:
        q.update(rootpow(i,j,4)); A.update(rootpow(i,j,2)); S.update(rootpow(i,j,6))
    for a,c in q.items():
        for b,d in A.items():
            result[tuple(x+y for x,y in zip(a,b))] += 45*c*d
    for a,c in S.items(): result[a] -= len(edges)*c
    return result

def independent_rows(M):
    p=2147483647; n=len(M[0]); pivots=[]; rows=[]
    for i,raw in enumerate(M):
        r=[x%p for x in raw]
        for j,s in pivots:
            a=r[j]
            if a:
                r=[(u-a*v)%p for u,v in zip(r,s)]
        j=next((k for k,x in enumerate(r) if x),None)
        if j is None:continue
        inv=pow(r[j],-1,p);r=[x*inv%p for x in r]
        pivots.append((j,r));rows.append(i)
        if len(rows)==n:return rows
    raise AssertionError('not full column rank modulo p')

def solve_bareiss(M,b):
    n=len(M[0]); rr=independent_rows(M); A=[M[i][:]+[b[i]] for i in rr];prev=1
    for k in range(n-1):
        j=next(i for i in range(k,n) if A[i][k]); A[k],A[j]=A[j],A[k];pivot=A[k][k]
        for i in range(k+1,n):
            a=A[i][k]
            for j in range(k+1,n+1):
                x=pivot*A[i][j]-a*A[k][j];z,r=divmod(x,prev);assert r==0;A[i][j]=z
            A[i][k]=0
        prev=pivot
    x=[Fraction(0)]*n
    for i in range(n-1,-1,-1):
        x[i]=Fraction(A[i][-1]-sum(A[i][j]*x[j] for j in range(i+1,n)), A[i][i])
    return x

def check(data):
    all_edges=set(combinations(range(8),2)); checked=set(); total_rows=total_orbits=0
    expected={('01', '02', '03', '12', '45'), ('01', '02', '03', '12'), ('01', '02', '12', '34'), ('01', '02', '12', '34', '35'), ('01', '02', '12', '34', '56'), ('01', '02', '12', '34', '35', '67'), ('01', '23', '45'), ('01', '02', '13', '45'), ('01', '23', '45', '67'), ('01', '02', '03', '04', '12', '34'), ('01', '23'), ('01', '02', '34', '56'), ('01', '02', '12'), ('01', '02', '03', '12', '34'), ('01', '02', '13', '24', '34')}
    for missing,vs in data:
        missing=tuple(sorted(missing));assert missing in expected and missing not in checked;checked.add(missing)
        edges=all_edges-{tuple(map(int,e)) for e in missing}
        group=[p for p in permutations(range(8)) if {tuple(sorted((p[i],p[j]))) for i,j in edges}==edges]
        for v in vs:assert len(v)==8 and sum(v)==0 and any(v) and all(type(x)==int for x in v)
        T=target(edges);unseen=set(comps(8,6));M=[];b=[]
        powers=[[tuple(x**k for k in range(7)) for x in v] for v in vs]
        while unseen:
            e=min(unseen);orbit={tuple(e[i] for i in p) for p in group};assert orbit<=unseen;unseen-=orbit
            b.append(sum(T[a]*prod(factorial(k) for k in a) for a in orbit))
            M.append([sum(prod(pw[i][a[i]] for i in range(8)) for a in orbit) for pw in powers])
        # x=720*c where c are orbit-average coefficients.
        x=solve_bareiss(M,b)
        assert min(x)>0
        for row,t in zip(M,b):assert sum(z*u for z,u in zip(row,x))==t
        print('PASS missing',','.join(missing),'group',len(group),'rows',len(vs),'orbits',len(M),flush=True)
        total_rows+=len(vs);total_orbits+=len(M)
    assert checked==expected
    print('PASS',len(checked),'dense classes,',total_rows,'positive rational orbit weights,',total_orbits,'exact equations')

if __name__=='__main__':
    ls=[s.strip() for s in gzip.decompress(Path(__file__).with_name('graph_dense109_supports.txt.gz').read_bytes()).decode('ascii').splitlines() if s.strip() and not s.startswith('#')]
    check([(a.split(','),[tuple(int(k)-2 for k in w) for w in b.split()]) for a,b in zip(ls[::2],ls[1::2])])
