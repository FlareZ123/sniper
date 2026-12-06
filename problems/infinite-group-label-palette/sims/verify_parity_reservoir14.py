#!/usr/bin/env python3
"""Exact local-code checks plus literal graph construction; stdlib only."""
from itertools import product
from math import gcd
from random import Random
from collections import Counter


def allowed(k,d,a,l,code):
    w=code.bit_count()
    if w>=2:return a>=w
    if d%2==0:
        if w==0:return a>=(0 if l==0 or d==2 else 2)
        return a>=(1 if d==2 or a>l else 3)
    if w==0:return a>=2*((l+1)//2)
    return a>l


def primitive(p,q):
    return gcd(*(x-y for x,y in zip(p,q)))==1


def unit(k,c):
    return tuple(int(i==c) for i in range(k))


def compositions(n,k):
    if k==1:
        yield (n,);return
    for x in range(n+1):
        for p in compositions(n-x,k-1):yield (x,)+p


def local_exact(k,d,a,l):
    """Independent local feasibility: enumerate all incidence counts, not lifts."""
    units=[unit(k,c) for c in range(k)]
    feasible=set()
    for first in compositions(a,k):
        P=list(first);P[-1]+=d-a
        canleaf=[primitive(P,q) for q in units]
        canlong=[any(primitive(P,[x+y for x,y in zip(q,t)]) for t in units) for q in units]
        if any(n and not (cl or cp) for n,cl,cp in zip(first,canleaf,canlong)):continue
        if sum(n for n,cl,cp in zip(first,canleaf,canlong) if not cp)>l:continue
        if sum(n for n,cl,cp in zip(first,canleaf,canlong) if not cl)>a-l:continue
        code=sum((P[i]%2)<<i for i in range(k-1));feasible.add(code)
    expected={b for b in range(1<<(k-1)) if allowed(k,d,a,l,b)}
    assert feasible==expected,(k,d,a,l,feasible,expected)


def lift(k,d,lengths,code,avoid=0):
    a=len(lengths);l=sum(x==1 for x in lengths);r=k-1;bg=r
    assert allowed(k,d,a,l,code)
    B=[int(code>>i&1) for i in range(r)]
    w=sum(B);first=[bg]*a
    if w==0:
        if d%2==0:
            if l and d!=2:B[0]=2
        else:
            n=2*((l+1)//2)
            if n>2*r:B[0]=2;B[1]=n-2
            else:
                for i in range(n//2):B[i]=2
    elif w==1:
        i=B.index(1)
        if a>l:
            first[next(j for j,L in enumerate(lengths) if L>1)]=i
            return tuple(B+[d-1]),first
        if d!=2:
            assert d%2==0
            J=[j for j in range(r) if j!=i and j!=avoid]
            j=J[0] if J else 1-i
            B[j]=2
    slots=[i for i,L in enumerate(lengths) if L==1]+[i for i,L in enumerate(lengths) if L>1]
    markers=[c for c,n in enumerate(B) for _ in range(n)]
    assert len(markers)<=a
    for i,c in zip(slots,markers):first[i]=c
    return tuple(B+[d-sum(B)]),first


def construct(k,n,edges,lengths,codes):
    deg=Counter(v for e in edges for v in e)
    P={};first={}
    for v in range(n):P[v],first[v]=lift(k,deg[v]+len(lengths[v]),lengths[v],codes[v])
    colored=[(u,v,k-1) for u,v in edges]
    nxt=n
    for v in range(n):
        for L,c in zip(lengths[v],first[v]):
            word=[c]
            if L>1:
                b=next(b for b in range(k) if primitive(P[v],tuple(int(i==c)+int(i==b) for i in range(k))))
                word.append(b)
            while len(word)<L:word.append(next(i for i in range(k) if i!=word[-2]))
            u=v
            for c in word:
                colored.append((u,nxt,c));u=nxt;nxt+=1
    profile=[[0]*k for _ in range(nxt)]
    for u,v,c in colored:profile[u][c]+=1;profile[v][c]+=1
    for v in range(n):assert tuple(profile[v])==P[v],(v,profile[v],P[v])
    assert all(primitive(profile[u],profile[v]) for u,v,c in colored),(k,n,edges,lengths,codes,P)
    return len(colored)


def main():
    local=0
    for k in range(3,6):
        for a in range(7):
            for d in range(a,a+9):
                for l in range(a+1):local_exact(k,d,a,l);local+=1
    rng=Random(1416);graphs=edges_checked=0;heavy=0
    for mode in ('even','odd','mixed'):
        for _ in range(500):
            k=rng.randrange(3,8);r=k-1;n=rng.randrange(1,13)
            codes=[rng.randrange(1<<r) for v in range(n)]
            E=[(u,v) for u in range(n) for v in range(u+1,n) if codes[u]!=codes[v] and rng.random()<.3]
            d=Counter(v for e in E for v in e);L=[]
            for v in range(n):
                parity=0 if mode=='even' else 1 if mode=='odd' else rng.randrange(2)
                while True:
                    a=rng.randrange(0,35)
                    if (d[v]+a)%2!=parity:continue
                    l=rng.randrange(a+1)
                    if mode=='mixed' and k==3 and parity==0 and codes[v].bit_count()==1 and l==a and d[v]+a!=2:continue
                    if allowed(k,d[v]+a,a,l,codes[v]):break
                if parity and codes[v]==0 and 2*((l+1)//2)>2*r:heavy+=1
                lengths=[1]*l+[rng.randrange(2,7) for _ in range(a-l)]
                rng.shuffle(lengths);L.append(lengths)
            edges_checked+=construct(k,n,E,L,codes);graphs+=1
    # Exact chromatic-bound witnesses: K4 and K8 even; K4 odd, one long arm.
    for k,n,a,parity in [(3,4,3,0),(4,8,3,0),(3,4,2,1)]:
        E=[(u,v) for u in range(n) for v in range(u+1,n)]
        assert (n-1+a)%2==parity
        L=[([1]*a if not parity else [1,2]) for _ in range(n)]
        edges_checked+=construct(k,n,E,L,list(range(n)));graphs+=1
    # A heavy all-odd zero hub with arbitrary even direct-leaf reservoir.
    E=[(0,1),(0,2),(1,2)];L=[[1]*100+[2], [1,2,2], [1,2,2]]
    edges_checked+=construct(3,3,E,L,[0,1,3]);graphs+=1
    print('PASS local=',local,'graphs=',graphs,'literal_edges=',edges_checked,'heavy_zero=',heavy,sep='')

if __name__=='__main__':main()
