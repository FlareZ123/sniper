#!/usr/bin/env python3
"""Exact seed tables and constructive mixed-degree rainbow-palette checks."""
from itertools import combinations
from math import gcd
from random import Random

# Each triple lists (first port, second port, interior).
SEED4=[
 [(0,1,2),(0,2,1),(1,2,0)],[(0,1,2),(0,1,2),(0,3,1)],
 [(0,1,3),(0,1,3),(0,2,1)],[(0,1,2),(0,1,2),(2,3,0)],
 [(0,1,2),(0,1,2),(0,1,2)],[(0,1,2),(0,2,1),(2,3,0)],
 [(0,1,3),(0,1,3),(1,2,3)],[(0,1,2),(0,2,1),(0,3,1)],
 [(0,1,2),(0,3,1),(1,3,0)],[(0,1,2),(1,2,0),(2,3,0)],
 [(0,1,2),(1,3,0),(2,3,0)],[(0,2,1),(0,2,1),(2,3,1)],
 [(0,1,2),(0,2,1),(0,2,1)],[(0,3,2),(0,3,2),(1,3,2)],
 [(0,1,2),(0,3,1),(2,3,0)],[(0,1,2),(1,2,0),(1,3,0)]]
SEED5=[
 [(0,1,2),(0,2,1),(1,2,0)],[(0,1,2),(0,1,2),(0,4,1)],
 [(0,1,2),(0,1,2),(0,3,1)],[(0,1,2),(0,1,2),(3,4,0)],
 [(0,1,3),(0,1,3),(0,2,1)],[(0,1,2),(0,1,2),(2,4,0)],
 [(0,1,2),(0,1,2),(2,3,0)],[(0,1,2),(1,2,0),(3,4,0)],
 [(0,1,2),(0,1,2),(0,1,2)],[(0,1,2),(0,2,1),(2,4,0)],
 [(0,1,2),(0,2,1),(2,3,0)],[(0,1,2),(1,3,0),(1,4,0)],
 [(0,1,3),(0,1,3),(1,2,3)],[(0,1,2),(0,2,1),(0,4,1)],
 [(0,1,2),(0,2,1),(0,3,1)],[(0,1,2),(0,2,1),(3,4,0)],
 [(0,1,2),(0,3,1),(1,3,0)],[(0,1,2),(1,2,0),(2,4,0)],
 [(0,1,2),(1,2,0),(2,3,0)],[(0,2,1),(0,2,1),(3,4,0)],
 [(0,1,2),(1,3,0),(2,3,0)],[(0,2,1),(0,2,1),(2,4,1)],
 [(0,2,1),(0,2,1),(2,3,1)],[(0,2,1),(0,3,1),(0,4,1)],
 [(0,1,2),(0,2,1),(0,2,1)],[(0,1,2),(0,3,1),(3,4,0)],
 [(0,1,2),(0,4,1),(3,4,0)],[(0,1,2),(2,3,0),(2,4,0)],
 [(0,1,2),(0,3,1),(2,3,0)],[(0,1,2),(1,2,0),(1,4,0)],
 [(0,1,2),(1,2,0),(1,3,0)],[(1,2,0),(2,3,0),(2,4,0)]]
# (small a, small b, heavy residue mod6), indexed by parity then a,b,h bits.
VAR=[(2,4,0),(2,6,3),(2,3,4),(2,5,3),(3,2,0),(5,2,1),(3,5,4),(5,3,5),
     (4,2,0),(4,4,3),(0,5,2),(4,1,1),(1,4,2),(3,4,3),(1,5,4),(3,3,3)]
NEAR=[(0,2),(2,1),(1,2),(1,1),(2,2),(2,3),(3,0),(1,3)]

def good(p,g):return g==1 or (p and g>0 and not (g&(g-1)))
def counts(q,ts):return tuple(sum(i in (a,b) for a,b,c in ts) for i in range(1,q))
def mdiff(x,y):return gcd(*(a-b for a,b in zip(x,y)))
def local(q,p,ts):
    x=counts(q,ts)
    for a,b,c in ts:
        assert len({a,b,c})==3 and all(0<=i<q for i in (a,b,c))
        for t in (a,b):assert good(p,mdiff(x,[int(i in (t,c)) for i in range(1,q)])),(p,x,a,b,c)

def extra_pairs(q,base,code):
    pairs=[]
    for i in range(base,q,2):
        m=[j for j in range(i,min(i+2,q)) if code>>(j-base)&1]
        pairs.append(tuple(m) if len(m)==2 else (0,m[0]) if m else (0,1))
    return pairs

def near(q,k,m,p,code):
    r=q-2; off,s=NEAR[4*p+(code&3)]; h=m-3+off; L=k-h
    cs=[s]+[(code>>i)&1 for i in range(2,q-1)]
    C=sum(cs)
    for i in range(1,r):
        if C<L and cs[i]==0:cs[i]=2;C+=2
    assert L<=C<=k
    marks=[i+2 for i,x in enumerate(cs) for _ in range(x)]
    pairs=[(0,marks[j]) if j<L else (1,marks[j]) if j<C else (0,1) for j in range(k)]
    ts=[]
    for a,b in pairs:
        c=next(c for c in range(q) if c not in (a,b) and all(good(p,gcd(*(x-int(i in (t,c)) for i,x in enumerate(cs,2)))) for t in (a,b)))
        ts.append((a,b,c))
    return ts

def uniform(q,k,p,code):
    if q==4 and k>=4:return near(q,k,k,p,code)
    base=5 if q%2 and (q!=5 or k==3) else 4
    seed=SEED5 if base==5 else SEED4; n=1<<(base-1)
    ts=list(seed[p*n+(code%n)])
    if q==base:return ts
    ec=code>>(base-1); ex=extra_pairs(q,base,ec)
    pairs=[(a,b) for a,b,c in ts]+ex+[(0,1)]*(k-3-len(ex))
    assert len(pairs)==k
    absent=next((i for i in range(base,q) if not ec>>(i-base)&1),None)
    if absent is not None:return [(a,b,absent) for a,b in pairs]
    if q-base>=2:return [(a,b,next(i for i in range(base) if i not in (a,b))) for a,b in pairs]
    # Exactly one extra marker, present. Preserve an omitted count-one marker
    # on every old triangle; handle its own triangle using a small seed count.
    a,b=ex[0]; assert a==0 and b==base
    x=counts(base,ts); j=next(i for i in (2,3) if x[i-1]<=2)
    interior=1 if x[j-1]==1 else j
    return ts+[(a,b,interior)]+[(0,1,2)]*(k-4)

def variable(q,k,p,code):
    a,b,res=VAR[8*p+(code&7)]; extra=extra_pairs(q,4,code>>3)
    k0=k-len(extra); C=a+b
    h=k0-(k0-res)%6; L=k0-h
    assert k0>=C and 0<=L<=C and h%6==res
    marks=[2]*a+[3]*b
    pairs=[(0,marks[j]) if j<L else (1,marks[j]) if j<C else (0,1) for j in range(k0)]+extra
    ts=[]
    for u,v in pairs:
        c=next(c for c in range(4) if c not in (u,v) and all(good(p,gcd(a-int(2 in (t,c)),b-int(3 in (t,c)))) for t in (u,v)))
        ts.append((u,v,c))
    return ts

def verify_graph(n,E,q,K,colors,ctor):
    d=[0]*n
    for u,v in E:d[u]+=1;d[v]+=1
    G=[(u,v,0) for u,v in E]; N=n
    for v in range(n):
        ts=ctor(q,K[v],d[v]%2,colors[v]);assert len(ts)==K[v];local(q,d[v]%2,ts)
        for a,b,c in ts:
            G.extend(((v,N,a),(N,N+1,c),(N+1,v,b)));N+=2
    P=[[0]*q for _ in range(N)]
    for u,v,c in G:P[u][c]+=1;P[v][c]+=1
    for u,v,c in G:assert gcd(*(x-y for x,y in zip(P[u],P[v])))==1,(u,v,P[u],P[v])
    return len(G)

def random_graph(rng,q):
    n=rng.randrange(1,25);E=[e for e in combinations(range(n),2) if rng.random()<.30]
    A=[set() for _ in range(n)]
    for u,v in E:A[u].add(v);A[v].add(u)
    d=[len(a)%2 for a in A];P={};t=1<<(q-1)
    for v in sorted(range(n),key=lambda v:-len(A[v])):
        c=set(range(t))-{P[w] for w in A[v] if w in P and d[w]==d[v]}
        if not c:return random_graph(rng,q)
        P[v]=rng.choice(sorted(c))
    return n,E,[P[v] for v in range(n)]

def main():
    tests=0
    for q,S in ((4,SEED4),(5,SEED5)):
        m=len(S)//2
        for i,x in enumerate(S):
            local(q,i>=m,x)
            if q==4:assert min(counts(q,x)[1:])<=2
            for j,y in enumerate(S):
                if i!=j:assert good((i>=m)!=(j>=m),mdiff(counts(q,x),counts(q,y)));tests+=1
    print('Seed ordered pair obligations:',tests)
    tests=0
    for k in range(8,31):
        for l in range(8,31):
            for i,x in enumerate(VAR):
                a=variable(4,k,i//8,i%8);local(4,i//8,a)
                for j,y in enumerate(VAR):
                    if i==j:continue
                    b=variable(4,l,j//8,j%8)
                    assert good(i//8!=j//8,mdiff(counts(4,a),counts(4,b)));tests+=1
    print('Variable multiplicity exact pair checks:',tests)
    rng=Random(161208); totals=[0,0,0]
    for j in range(3000):
        q=rng.randrange(4,11);n,E,P=random_graph(rng,q); t=j%3
        if t==0:
            k=(q+2)//2+rng.randrange(10);K=[k]*n;ctor=uniform
        elif t==1:
            K=[8+(q-3)//2+rng.randrange(40) for _ in range(n)];ctor=variable
        else:
            m=q+rng.randrange(5);K=[m+rng.randrange(q-3) for _ in range(n)]
            ctor=lambda q,k,p,c:near(q,k,m,p,c)
        totals[t]+=verify_graph(n,E,q,K,P,ctor)
    print('1000 literal graphs per construction; actual robust edges:',totals)

if __name__=='__main__':main()
