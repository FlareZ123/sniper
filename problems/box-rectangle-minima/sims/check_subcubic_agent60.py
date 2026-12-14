"""Finite diagnostics for the subcubic threshold (Agent60).
The analytic proof, not these tests, supplies the uniform asymptotic bounds.
"""
from itertools import combinations
from heapq import heappop, heappush
from math import isqrt
from random import Random

def matching(v,s):
    assert v%2==0 and 0<=s<v-1
    return [(v-1,s)]+[((s+j)%(v-1),(s-j)%(v-1)) for j in range(1,v//2)]

def orientations(m,h):
    assert m<h and h&(h-1)==0
    return [[(-1)**((j&x).bit_count()%2) for j in range(1,m+1)] for x in range(h)]

def signcols(v,matching_,h):
    for pat in orientations(len(matching_),h):
        x=[0]*v
        for (i,j),s in zip(matching_,pat): x[i],x[j]=s,-s
        yield x

def concentrated(k):
    n=2*k; h=1<<k.bit_length(); P=[(2*i,2*i+1) for i in range(k)]
    base=list(signcols(n,P,h)); negative=[]
    for x in base:
        for i,j in P:
            y=x.copy(); y[i]*=-1; y[j]*=-1; negative.append(y)
    W=negative.copy()
    if k%2==0:
        for s in range(k-1):
            W.extend([list(z for t in y for z in (t,t)) for y in signcols(k,matching(k,s),h)])
        dot=-h; length=(2*k-1)*h
    else:
        W.extend(base*(k-2))
        for s in range(k):
            superpairs=[((s+j)%k,(s-j)%k) for j in range(1,(k+1)//2)]
            for pat in orientations((k+1)//2,h):
                y=[0]*n
                for (i,j),t in zip(superpairs,pat):
                    y[2*i]=y[2*i+1]=t; y[2*j]=y[2*j+1]=-t
                y[2*s],y[2*s+1]=pat[-1],-pat[-1]
                W.extend((y,y))
        dot=-2*h; length=2*(2*k-1)*h
    assert len(W)==length and all(sum(x)==0 for x in W)
    rows=list(zip(*W))
    assert all(sum(x)==0 for x in rows)
    assert all(sum(a*b for a,b in zip(rows[i],rows[j]))==dot for i,j in combinations(range(n),2))
    for x in base:
        assert all(x[i]==-x[j] for i,j in P)
    return length

def prime(x):return x>=2 and all(x%j for j in range(2,isqrt(x)+1))
def paley(p):
    Q={i*i%p for i in range(1,p)}
    H=[[1]*(p+1)]+[[1]+[-1 if i==j else (1 if (j-i)%p in Q else -1) for j in range(p)] for i in range(p)]
    assert all(sum(a*b for a,b in zip(H[i],H[j]))==0 for i,j in combinations(range(p+1),2))
    return H

def period_semigroup(h):
    m=h//4; A=[a for a in range(m,2*m) if prime(4*a-1)]
    assert any(a%2 for a in A)
    R={0}; s=0
    while len(R)<m:
        R|={(r+a)%m for r in R for a in A}; s+=1
        assert s<=2*m//(len(A)+1)+2
    dist=[10**20]*m;dist[0]=0;heap=[(0,0)]
    while heap:
        d,r=heappop(heap)
        if d!=dist[r]:continue
        for a in A:
            t=(r+a)%m
            if d+a<dist[t]:dist[t]=d+a;heappush(heap,(d+a,t))
    assert max(dist)<=2*m*s
    return len(A),s,max(dist)

def trade(a,b,c,d):
    assert len({a,b,c,d})==4
    return {tuple(sorted(e)):v for e,v in (((a,c),1),((b,d),1),((a,d),-1),((b,c),-1))}

def telescope():
    rng=Random(601222)
    for n in range(8,41,2):
        for trial in range(20):
            a,b,c,d=rng.sample(range(n),4); want=trade(a,b,c,d); got={}
            xs=[a]+rng.sample([i for i in range(n) if i not in (a,b,c,d)],rng.randrange(0,4))+[b]
            for i,j in zip(xs,xs[1:]):
                ys=[c]+rng.sample([v for v in range(n) if v not in (i,j,c,d)],rng.randrange(0,4))+[d]
                for u,v in zip(ys,ys[1:]):
                    for e,z in trade(i,j,u,v).items():got[e]=got.get(e,0)+z
            assert {e:z for e,z in got.items() if z}==want

if __name__=='__main__':
    for k in range(4,41): print('concentrated',k,concentrated(k))
    for p in (7,11,19,23,31,43,47,59): paley(p)
    for h in (8,16,32,64,128,256,512,1024,2048,4096):print('semigroup',h,period_semigroup(h))
    telescope();print('PASS: 37 concentrated designs, 8 Paley matrices, 10 period semigroups, 340 trade telescopings')
