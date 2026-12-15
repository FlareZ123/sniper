#!/usr/bin/env python3
"""Orbit-invariant signed-cycle metadata; independent literal matrix diagnostic."""
from itertools import permutations
from collections import Counter
from functools import lru_cache
import random
from orbit_count123 import basis, dot, mat


def rank(A): return len(basis(A))

def nullspace(A,n):
    B=basis(A); piv={b.bit_length()-1:b for b in B}
    out=[]
    for i in range(n):
        if i in piv: continue
        x=1<<i
        for j in sorted(piv):
            if dot(piv[j],x): x^=1<<j
        out.append(x)
    assert all(not dot(r,x) for r in A for x in out)
    return out

def transpose(A,n): return [sum(((r>>j)&1)<<i for i,r in enumerate(A)) for j in range(n)]

def path(x,N): return ((x<<1)^(x>>1))&((1<<N)-1)

def polar_vec(x,N):
    p=0; s=0
    for i in range(0,N,2):
        s^=(x>>i)&1
        p|=s<<(i+1)
    s=0
    for i in range(N-2,-1,-2):
        s^=(x>>(i+1))&1
        p|=s<<i
    return p

def om(x,y,N): return dot(polar_vec(x,N),y)

def Dmat(pi,mask):
    N=len(pi); pos=[0]*N
    for i,v in enumerate(pi): pos[v]=i
    D=[((mask>>i)&1)<<i for i in range(N)]
    for i in range(N):
        for j in range(i+1,N):
            v=(pos[i]>pos[j])^((i^j)&1)
            if v: D[i]^=1<<j;D[j]^=1<<i
    return D


def orbit_form(pi,mask):
    N=len(pi); D=Dmat(pi,mask); a=1|(1<<(N-1)); Bmask=sum(1<<i for i in range(0,N,2))
    # W=T(H)+<a>, preimage in H. Include the marked vector with zero preimage.
    P={}
    for y,x in [(a,0)]+[(path(mat(D,1<<i|1<<(N-1)),N),1<<i|1<<(N-1)) for i in range(N-1)]:
        while y:
            j=y.bit_length()-1
            if j in P:
                z,w=P[j]; y^=z;x^=w
            else:
                P[j]=(y,x); break
    W=[p[0] for p in P.values()]; X=[p[1] for p in P.values()]
    h=[sum(om(u,x^(v&Bmask),N)<<j for j,(v,x) in enumerate(zip(W,X))) for u in W]
    ht=transpose(h,len(W)); pol=[x^y for x,y in zip(h,ht)]
    assert all(om(W[i],W[j],N)==((pol[i]>>j)&1) for i in range(len(W)) for j in range(len(W)))
    d=len(W); nu=d-rank(h);r=d-rank(pol); c=d-rank(h+ht)
    R=nullspace(pol,d)
    hr=[sum(dot(x,mat(h,y))<<j for j,y in enumerate(R)) for x in R]
    eta=rank(hr)
    assert eta==0 or any((row>>i)&1 for i,row in enumerate(hr))
    return d,r,nu,c,eta,W,h


def cycle_metadata(pi,mask):
    N=len(pi); A=[0]*(2*N); B=[0]*(2*N)
    for i in range(N):
        x=2*i+1;y=2*((i+1)%N)
        A[x]=y;A[y]=x
    for i,v in enumerate(pi):
        w=pi[(i+1)%N]
        x=2*v+(1^((mask>>v)&1));y=2*w+((mask>>w)&1)
        B[x]=y;B[y]=x
    unseen=set(range(2*N)); comps=[]
    while unseen:
        x=min(unseen); S=set(); stack=[x]
        while stack:
            p=stack.pop()
            if p in S:continue
            S.add(p);stack.extend((A[p],B[p]))
        unseen-=S
        k=len(S)//2;cross=sum(((p//2)^(B[p]//2))&1 for p in S)//2
        mark=0 in S; bit=None
        if (k%2==0 and not mark) or (k%2==1 and mark):
            t={0 if mark else min(S):1 if mark else 0}; todo=list(t)
            while todo:
                x=todo.pop()
                for y,flip in [(A[x],int(not(mark and {x,A[x]}=={0,2*N-1}))),(B[x],0)]:
                    val=t[x]^flip
                    if y in t: assert t[y]==val
                    else: t[y]=val;todo.append(y)
            bit=sum(t[x] for x in S if (x//2)%2==0)%2
        comps.append((k,cross,mark,bit))
    l=len(comps);o=sum(k%2 for k,c,m,b in comps); C=sum(c for k,c,m,b in comps); J=sum(c==0 for k,c,m,b in comps)
    ka,ca,_,_=next(x for x in comps if x[2]); r=l-1-o+2*(ka%2); eta=sum(b or 0 for k,c,m,b in comps)
    return N-l+1,r,N//2-C//2,J-(ca==0),eta,comps


def main():
    rng=random.Random(1235358); checks=0; cases=Counter()
    for N in (2,4,6,8,10,12,16,24):
        it=((p,mask) for p in permutations(range(N)) for mask in range(1<<N)) if N<=6 else ((rng.sample(range(N),N),rng.randrange(1<<N)) for _ in range(1000))
        for pi,mask in it:
            a=orbit_form(pi,mask)[:5]; b=cycle_metadata(pi,mask); checks+=1
            if a!=b[:5]: raise AssertionError((N,pi,mask,a,b))
            cases[(N,b[5][0][0]%2)]+=1
        print('N',N,'cumulative',checks,flush=True)
    print('all orbit dimension, polar radical, right nullity, common-kernel and radical-diagonal tests pass')

if __name__=='__main__':main()
