#!/usr/bin/env python3
"""Literal all-pairs tameness certificates for five finite D=3 DT graphs.
No external data. Standard models from cited constructions in accompanying proof.
Usage: python3 check_diameter3_16.py [witt hall doro unitary hs]
Requires numpy; all arithmetic/comparisons exact integers.
"""
from collections import Counter, deque
from itertools import product, combinations
import sys
import numpy as np


def golay_octads():
    g=sum(1<<j for j in (0,1,5,6,7,9,11))
    code=[]
    for a in range(1<<12):
        x=0
        for i in range(12):
            if (a>>i)&1: x^=g<<i
        x |= (x.bit_count()&1)<<23
        if x.bit_count()==8: code.append(x)
    assert len(set(code))==759
    return code


def witt():
    V=[a for a in golay_octads() if a>>23==0]
    assert len(V)==506
    return [[j for j,b in enumerate(V) if a&b==0] for a in V]


def projective(q,n):
    for i in range(n):
        for r in product(range(q),repeat=n-i-1):
            yield (0,)*i+(1,)+r


def hall_candidates():
    for delta in (1,2):
        Q=lambda v: sum(x*x for x in v)%5
        V=[v for v in projective(5,5) if Q(v) in {delta,(4*delta)%5}]
        e=V[0]
        W=[v for v in V if sum(x*y for x,y in zip(v,e))%5==0]
        print('hall class',delta,'size',len(V),'local',len(W),flush=True)
        if len(W)==65:
            yield [[j for j,b in enumerate(W) if sum(x*y for x,y in zip(a,b))%5==0] for a in W]


def hall():
    return next(hall_candidates())


def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1; a<<=1
        if a&16:a^=19
    return c


def pow16(a,n):
    z=1
    while n:
        if n&1:z=mul(z,a)
        a=mul(a,a); n>>=1
    return z


def unitary():
    M=[[mul(a,b) for b in range(16)] for a in range(16)]
    F=[pow16(a,4) for a in range(16)]
    def H(a,b):return M[a[0]][F[b[0]]]^M[a[1]][F[b[1]]]^M[a[2]][F[b[2]]]
    V=[v for v in projective(16,3) if H(v,v)]
    assert len(V)==208
    return [[j for j,b in enumerate(V) if H(a,b)==0] for a in V]


def comp(a,b):return tuple(a[i] for i in b)


def inverse(a):return tuple(a.index(i) for i in range(len(a)))


def doro():
    I=tuple(range(17)); f=tuple(pow16(i,4) for i in range(16))+(16,)
    assert comp(f,f)==I and f!=I
    gs=[tuple(i^t for i in range(16))+(16,) for t in (1,2,4,8)]
    gs += [tuple(mul(i,2) for i in range(16))+(16,), (16,)+tuple(pow16(i,14) for i in range(1,16))+(0,)]
    gs=[(g,inverse(g)) for g in gs]
    seen={f}; Q=deque([f])
    while Q:
        a=Q.popleft()
        for g,h in gs:
            b=comp(comp(g,a),h)
            if b not in seen:seen.add(b); Q.append(b)
    V=sorted(seen); assert len(V)==68
    def adj(a,b):
        p=comp(a,b)
        return p!=I and comp(comp(p,p),p)==I
    return [[j for j,b in enumerate(V) if adj(a,b)] for a in V]


def hs():
    edges=set()
    def add(x,y):edges.add(tuple(sorted((x,y))))
    for i,j in product(range(5),repeat=2):
        p=5*i+j; q=25+5*i+j
        add(p,5*i+(j+1)%5); add(q,25+5*i+(j+2)%5)
        for k in range(5):add(p,25+5*k+(j+i*k)%5)
    assert len(edges)==175
    N=[set() for _ in range(50)]
    for a,b in edges:N[a].add(b);N[b].add(a)
    assert all(len(s)==7 for s in N)
    for x,y in combinations(range(50),2):assert len(N[x]&N[y])==(0 if y in N[x] else 1)
    V=sorted(edges)
    return [[j for j,b in enumerate(V) if i!=j and (a[0] in b or a[1] in b)] for i,a in enumerate(V)]


def match(B):
    # exact maximum bipartite matching by augmenting paths, on trimmed support
    m=len(B);n=len(B[0]) if m else 0
    L=[i for i in range(m) if any(B[i])]
    R=[j for j in range(n) if any(row[j] for row in B)]
    if len(L)!=len(R):return False,L,R,[]
    mt={}
    def aug(i,seen):
        for j in R:
            if B[i][j] and j not in seen:
                seen.add(j)
                if j not in mt or aug(mt[j],seen):mt[j]=i;return True
        return False
    for i in L:
        if not aug(i,set()):return False,L,R,[]
    pairs=[(i,j) for j,i in mt.items()]
    assert {i for i,j in pairs}==set(L) and {j for i,j in pairs}==set(R) and all(B[i][j] for i,j in pairs)
    return True,L,R,pairs


def check(name,N,b,c):
    n=len(N); k=b[0];b=b+[0];c=[0]+c
    assert all(len(v)==k and len(set(v))==k for v in N)
    Ns=[set(v) for v in N]
    assert all(i not in Ns[i] and all(i in Ns[j] for j in Ns[i]) for i in range(n))
    Ds=[]
    for x in range(n):
        D=[-1]*n;D[x]=0;Q=deque([x])
        while Q:
            i=Q.popleft()
            for j in N[i]:
                if D[j]<0:D[j]=D[i]+1;Q.append(j)
        assert min(D)==0 and max(D)==3
        Ds.append(D)
    A=np.array(Ds,dtype=np.int8); nei=np.array(N,dtype=np.int64)
    assert np.array_equal(A,A.T)
    # All ordered endpoint pairs and intersection numbers, not only reps.
    for x in range(n):
        d=A[x]; dN=d[nei]
        for s in range(1,4):
            subset=d==s
            assert np.all((dN[subset]==s-1).sum(axis=1)==c[s])
            assert np.all((dN[subset]==s+1).sum(axis=1)==b[s])
    counts=Counter();total_witness_edges=0
    for x in range(n):
        for y in range(x+1,n):
            d=int(Ds[x][y]); M=[u for u in N[x] if Ds[y][u]==d]; T=[u for u in N[y] if Ds[x][u]==d]
            P=[u for u in N[x] if Ds[y][u]==d+1]; Q=[u for u in N[y] if Ds[x][u]==d+1]
            def layer(X,Y,s):
                nonlocal total_witness_edges
                B=[[Ds[u][v]==s for v in Y] for u in X]
                ok,L,R,pairs=match(B)
                if not ok: raise AssertionError(('COUNTEREXAMPLE',name,x,y,d,s,X,Y,B,L,R))
                assert all(Ds[X[i]][Y[j]]==s for i,j in pairs)
                total_witness_edges+=len(pairs)
                return [X[i] for i in L],[Y[j] for j in R]
            L,R=layer(M,T,d-1); Z,W=layer(P,Q,d)
            PP=[u for u in P if u not in Z];QQ=[u for u in Q if u not in W]
            I,J=layer(PP,QQ,d+1)
            mixed=sum(Ds[u][v]==d for u in M for v in QQ)+sum(Ds[u][v]==d for u in PP for v in T)
            counts[(d,len(M),len(L),len(P),len(Z),len(I),mixed)]+=1
    assert sum(counts.values())==n*(n-1)//2
    print(name,'PASS n',n,'k',k,'all unordered pairs',n*(n-1)//2,'literal matched edges',total_witness_edges,flush=True)
    print('distance, middle size, middle support, plus size, zero support, residual support, mixed edges: counts',sorted(counts.items()),flush=True)


CASES={'witt':(witt,[15,14,12],[1,1,9]),'hall':(hall,[10,6,4],[1,2,5]),'doro':(doro,[12,10,3],[1,3,8]),'unitary':(unitary,[12,10,5],[1,1,8]),'hs':(hs,[12,6,5],[1,1,4])}
if __name__=='__main__':
    for name in (sys.argv[1:] or CASES):
        build,b,c=CASES[name];N=build();check(name,N,b,c)
