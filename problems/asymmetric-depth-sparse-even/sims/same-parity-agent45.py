#!/usr/bin/env python3
"""Same-degree-parity excess sieve, companion to seidel-parity-agent45.py."""
import importlib.util
from collections import Counter
from itertools import product
from functools import lru_cache
from math import isqrt
import sys
import sympy as sp
from pathlib import Path
spec=importlib.util.spec_from_file_location('seidel', Path(__file__).with_name('seidel-parity-agent45.py'))
P=importlib.util.module_from_spec(spec);spec.loader.exec_module(P)

def parts(n,m=1):
    if n==0:yield ()
    else:
        for k in range(m,n+1):
            for p in parts(n-k,k):yield (k,)+p

def restricted_partitions(k):
    # Positions are paired (0,1),(2,3),...; endpoints of same-sign edges
    # must not be identified. Enumerate restricted-growth strings exactly.
    def rec(t,M):
        if len(t)==k:yield t;return
        for x in range(M+2):
            if len(t)%2==1 and x==t[-1]:continue
            yield from rec(t+(x,),max(M,x))
    return list(rec((),-1))

def balanced_multigraphs(E):
    assert E%4==0
    k=E//2; ps=restricted_partitions(k)
    # Each alternating closed trail has length 4h; create its positions
    # with signs ++-- repeated. All partitions of positions by actual
    # same-sign vertex cover all possible repeated visits and components.
    for pp in parts(E//4):
        es=[]; start=0
        for h in pp:
            q=[(c,start+2*j+i) for j in range(h) for c in (0,1) for i in (0,1)]
            es.extend(zip(q,q[1:]+q[:1]));start+=2*h
        assert start==k
        for A in ps:
            p=max(A)+1
            for B in ps:
                l=p+max(B)+1; Z=[[0]*l for _ in range(l)]
                for (s,i),(t,j) in es:
                    u=A[i] if s==0 else p+B[i];v=A[j] if t==0 else p+B[j]
                    assert u!=v
                    Z[u][v]+=1;Z[v][u]+=1
                yield Z

def rank_mod(A,p=101):
    B=[[(x%p) for x in row] for row in A];l=len(B);r=0
    for j in range(l):
        i=next((k for k in range(r,l) if B[k][j]),None)
        if i is None:continue
        B[r],B[i]=B[i],B[r];iv=pow(B[r][j],-1,p)
        for k in range(r+1,l):
            if not B[k][j]:continue
            w=B[k][j]*iv%p
            for s in range(j,l):B[k][s]=(B[k][s]-w*B[r][s])%p
        r+=1
    return r

def check_z(n,Z,stats,isolated):
    l=len(Z);stats['candidate']+=1
    if not isolated and len({sum(r)%2 for r in Z})!=1:stats['commutation_mod2']+=1;return False
    if isolated and rank_mod(Z)*(n-1)>l*(l-1):stats['rank_bound']+=1;return False
    B=[[(n-1)*int(i==j)-4*Z[i][j] for j in range(l)] for i in range(l)]
    D=P.det(B)*(n-1)**(n-l)
    if D<=0:stats['nonpositive_det']+=1;return False
    if isqrt(D)**2!=D:stats['nonsquare_det']+=1;return False
    if P.positive_det(B,[1]*l) is None:stats['not_PD']+=1;return False
    stats['PD_square']+=1
    ok,why=P.trace_possible(B,n);stats[why]+=1
    return ok

def isolate_case(n,E):
    stats=Counter();s=[]
    for Z in balanced_multigraphs(E):
        assert len(Z)<=E<n
        if check_z(n,Z,stats,True):
            # Canonicalize only rare spectral survivors; no need to
            # deduplicate candidates to prove exclusion.
            k=P.canonical((0,)*len(Z),Z)
            if k not in s:s.append(k)
    print('isolate',n,E,dict(stats),'unique_survivors',len(s),flush=True)
    for k in s:print('SURVIVOR',k,flush=True)
    return s

def no_isolate_case(n,E,by):
    surplus=2*E-n
    cs=[]
    for e,gs in by.items():
        for g in sorted(gs):
            if 1 in g[0]:continue
            v=len(g[0]);d=2*e-v
            if 0<d<=surplus and v<=n:cs.append((d,v,g))
    cs.sort()
    def rec(start,left,v,gs):
        if left==0:
            if (n-v)%2==0 and v<=n:
                yield gs+(((0,0),(1,)),)*((n-v)//2)
            return
        for j in range(start,len(cs)):
            d,V,g=cs[j]
            if d>left:break
            if v+V<=n:yield from rec(j,left-d,v+V,gs+(g,))
    stats=Counter();s=[]
    for gs in rec(0,surplus,0,()):
        Z=[];l=0
        for g in gs:
            A=P.matrix(g);v=len(A)
            Z=[row+[0]*v for row in Z]+[[0]*l+row for row in A];l+=v
        assert l==n and sum(map(sum,Z))==2*E
        if check_z(n,Z,stats,False):s.append(gs)
    print('no_isolate',n,E,dict(stats),'survivors',len(s),flush=True)
    for g in s:print('SURVIVOR',g,flush=True)
    return s

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='isolate':
        n,E=map(int,sys.argv[2:]);isolate_case(n,E)
    elif len(sys.argv)>1 and sys.argv[1]=='no_isolate':
        n,E=map(int,sys.argv[2:]);by=P.connected_components(max(1,2*E-n+1));no_isolate_case(n,E,by)
    else:
        by=P.connected_components(7)
        for n in (18,22,26):
            for E in (4,8,12):isolate_case(n,E)
            for E in range(n//2,n//2+4):no_isolate_case(n,E,by)
