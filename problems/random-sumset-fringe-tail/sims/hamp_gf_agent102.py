#!/usr/bin/env python3
"""Exact GF for A101's ordered-difference cones; finite lattice quotient numerators.
Coordinates are gap coordinates, rays are tuples of nonnegative integers.
"""
from collections import Counter, defaultdict
from itertools import combinations
from functools import lru_cache, reduce
from math import gcd, prod, factorial, comb
from fractions import Fraction as Q
import sys, time, json, os, hashlib

def det(A):
    n=len(A)
    if n==0:return 1
    M=[list(r) for r in A];sg=1;d=1
    for k in range(n-1):
        p=next((i for i in range(k,n) if M[i][k]),None)
        if p is None:return 0
        if p!=k:M[k],M[p]=M[p],M[k];sg=-sg
        a=M[k][k]
        for i in range(k+1,n):
            b=M[i][k]
            for j in range(k+1,n):
                x=M[i][j]*a-b*M[k][j]; assert x%d==0;M[i][j]=x//d
            M[i][k]=0
        d=a
    return sg*M[-1][-1]

def rank(R):
    if not R:return 0
    B={}
    for row in R:
        v=list(row)
        for j,u in sorted(B.items()):
            if v[j]:
                a,b=u[j],v[j];g=gcd(a,b);a//=g;b//=g
                v=[a*x-b*y for x,y in zip(v,u)];g=reduce(gcd,v,0)
                if g>1:v=[x//g for x in v]
        j=next((j for j,x in enumerate(v) if x),None)
        if j is not None:B[j]=v
    return len(B)

def support(v):return sum(1<<j for j,x in enumerate(v) if x)

@lru_cache(maxsize=50000)
def triangulate(R):
    r=rank(R)
    if len(R)==r:return (R,)
    v=R[0];facets=set()
    for j in range(len(v)):
        if v[j]==0:continue
        F=tuple(w for w in R if not w[j])
        if F and rank(F)==r-1:facets.add(F)
    assert facets
    out=[]
    for F in sorted(facets):
        for S in triangulate(F):out.append(tuple(sorted((v,)+S)))
    assert len(set(out))==len(out)
    return tuple(sorted(out))

@lru_cache(maxsize=200000)
def simplex_num_rows(rows):
    """Use the finite subgroup adj(B) Z^r modulo det(B), rather than a box.
    Rows are sorted as a multiset; duplicate rows still contribute to weights.
    """
    r=len(rows[0]);w=tuple(map(sum,zip(*rows)));ws=tuple(sorted(w))
    if r==1:return ws,((w[0],1),)
    U=sorted(set(rows),key=lambda v:(sum(v),v))
    bestD=None;bestB=None
    # Short rows first; a determinant-one projection proves saturation.
    for B in combinations(U,r):
        d=det(B)
        if d and (bestD is None or abs(d)<abs(bestD)):
            bestD=d;bestB=B
            if abs(d)==1:return ws,((sum(w),1),)
    assert bestD is not None
    D=abs(bestD);sg=1 if bestD>0 else -1;B=bestB
    adj=[[sg*((-1)**(i+j))*det([[B[k][l] for l in range(r) if l!=i] for k in range(r) if k!=j]) for j in range(r)] for i in range(r)]
    assert all(sum(adj[i][k]*B[k][j] for k in range(r))==D*int(i==j) for i in range(r) for j in range(r))
    gens=list({tuple(x%D for x in a) for a in zip(*adj)})
    zero=(0,)*r;seen={zero};queue=[zero];H=Counter()
    for v in queue:
        a=tuple(x or D for x in v)
        if all(sum(x*y for x,y in zip(a,row))%D==0 for row in U):
            shift=sum(x*y for x,y in zip(a,w));assert shift%D==0;H[shift//D]+=1
        for g in gens:
            v1=tuple((x+y)%D for x,y in zip(v,g))
            if v1 not in seen:seen.add(v1);queue.append(v1)
    assert len(seen)==D and H and max(H)<=sum(w)
    return ws,tuple(sorted(H.items()))

def simplex_num(R):
    # Coordinate permutations preserve weight and saturation.  Ray order is
    # fixed by input; sorting row multiset is a safe, not heuristic, cache key.
    return simplex_num_rows(tuple(sorted(zip(*R))))

@lru_cache(maxsize=80000)
def cone_gf(R):
    h=len(R[0]);full=(1<<h)-1
    faces=set()
    for S in triangulate(R):
        sup=[support(v) for v in S]
        for i in range(1,len(S)+1):
            for inds in combinations(range(len(S)),i):
                u=0
                for j in inds:u|=sup[j]
                if u==full:faces.add(tuple(S[j] for j in inds))
    out=Counter()
    for T in faces:
        w,H=simplex_num(T)
        for a,c in H:out[w,a]+=c
    return tuple(sorted(out.items()))

def canonical_cone(R):
    # Permute gap coordinates, and then order rays; same key implies isomorphism.
    rows=sorted(zip(*R));return tuple(sorted(zip(*rows)))

def make_gf(h,paths):
    start=time.monotonic();C=Counter();P=0;linecount=0
    for path in paths:
        with open(path) as f:
            for line in f:
                a=list(map(int,line.split()));c,r=a[:2];v=a[2:];assert len(v)==r*h and c>0 and r>0
                R=tuple(tuple(v[i:i+h]) for i in range(0,len(v),h));assert all(x>=0 for r0 in R for x in r0)
                C[canonical_cone(R)]+=c;P+=c;linecount+=1
    print('h',h,'patterns',P,'cone lines',linecount,'coordinate-canonical',len(C),flush=True)
    G=Counter()
    for i,(R,mult) in enumerate(C.items()):
        for key,c in cone_gf(R):G[key]+=c*mult
        if i%50000==0 and i:print('GF progress',h,i,'/',len(C),'terms',len(G),'seconds',round(time.monotonic()-start,1),flush=True)
    print('GF h',h,'terms',len(G),'degree/lead/second',degree_lead(G),'maxshift',max(a for w,a in G),'seconds',round(time.monotonic()-start,3),flush=True)
    return G

def save(G,path):
    with open(path,'w') as f:json.dump([[list(w),a,c] for (w,a),c in sorted(G.items())],f,separators=(',',':'))
    print('GF SHA256',hashlib.sha256(open(path,'rb').read()).hexdigest(),flush=True)

def load(path):return Counter({(tuple(w),a):c for w,a,c in json.load(open(path))})

def coefficients(G,N):
    result=[0]*N;grouped=defaultdict(Counter)
    for (w,a),c in G.items():grouped[w][a]+=c
    for w,H in grouped.items():
        v=[0]*N
        for a,c in H.items():
            if a<N:v[a]+=c
        for k in (*w,1,1):
            for i in range(k,N):v[i]+=v[i-k]
        for i,z in enumerate(v):result[i]+=z
    return result

def degree_lead(G):
    d=max(len(w)+1 for w,a in G)
    lead=sum(Q(c,factorial(d)*prod(w)) for (w,a),c in G.items() if len(w)+1==d)
    second=sum(Q(c,factorial(d-1)*prod(w))*(Q(sum(w),2)-a) for (w,a),c in G.items() if len(w)+1==d)
    second+=sum(Q(c,factorial(d-1)*prod(w)) for (w,a),c in G.items() if len(w)+1==d-1)
    return d,lead,second

def add_power(P,d,a,c):
    for i in range(d+1):P[i]+=c*comb(d,i)*a**(d-i)

def volume_bound(G,H):
    d=max(degree_lead(G)[0],degree_lead(H)[0]);P=[Q(0)]*(d+1)
    for G0,s in ((G,1),(H,-1)):
        for (w,a),c in G0.items():
            r=len(w);W=sum(w);C=Q(c,factorial(r+1)*prod(w));add_power(P,r+1,Q(W,2)-a,s*C)
            if s==1 and r:
                w0=min(w);C=Q(c,8*factorial(r-1)*prod(w));add_power(P,r-1,W-Q(w0,2)-a,-C*w0*w0);add_power(P,r-1,Q(W,2)-a,-C*(sum(x*x for x in w)-w0*w0))
    while len(P)>1 and not P[-1]:P.pop()
    return P

def translated(P,N):
    d=len(P)-1;return [sum(P[j]*comb(j,i)*N**(j-i) for j in range(i,d+1)) for i in range(d+1)]

def cutoff(G,H):
    g=degree_lead(G);h=degree_lead(H)
    if g==h:return None
    s=1 if g>h else -1
    if s<0:G,H=H,G
    P=volume_bound(G,H);assert P[-1]>0
    N=max(a for w,a in set(G)|set(H))+1
    def good(n):
        c=translated(P,n);return c[0]>0 and all(z>=0 for z in c)
    lo=N
    while not good(N):N*=2
    hi=N
    while lo<hi:
        m=(lo+hi)//2
        if good(m):hi=m
        else:lo=m+1
    assert good(lo);return s,lo,translated(P,lo)

if __name__=='__main__':
    h=int(sys.argv[1]);G=make_gf(h,sys.argv[2:]);save(G,'h%d.gf.json'%h)
