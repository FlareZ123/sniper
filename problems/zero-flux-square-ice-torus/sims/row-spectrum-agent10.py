#!/usr/bin/env python3
"""Exact regression for the color-Fourier singular-spectrum identity.
Pure Python; arithmetic is in Z or Z[omega], omega^2+omega+1=0.
"""
from functools import lru_cache
from random import Random
from itertools import combinations

TRIPLES = [(1,0,1),(0,1,1),(1,1,1),(3,8,7),(8,3,7),
           (5,8,7),(7,15,13),(15,7,13),(2,2,2)]
assert all(c*c==a*a+b*b-a*b for a,b,c in TRIPLES)

def mul(A,B):
    C=[]
    for row in A:
        out={}
        for j,x in row.items():
            for k,y in B[j].items():
                out[k]=out.get(k,0)+x*y
        C.append({k:x for k,x in out.items() if x})
    return C

def transpose(A):
    out=[{} for _ in A]
    for i,r in enumerate(A):
        for j,x in r.items(): out[j][i]=x
    return out

def restrict(A,indices):
    lookup={u:i for i,u in enumerate(indices)}
    return [{lookup[v]:a for v,a in A[u].items() if v in lookup} for u in indices]

def trace(A): return sum(r.get(i,0) for i,r in enumerate(A))
def ident(n): return [{i:1} for i in range(n)]

@lru_cache(None)
def transfers(W,a,b,c):
    n=1<<W
    good=[u for u in range(n) if (2*u.bit_count()-W)%3==0]
    bad=[u for u in range(n) if u not in good]
    states=[(u,t) for u in good for t in range(3)]
    idx={x:i for i,x in enumerate(states)}
    T=[{} for _ in range(n)]
    C=[{} for _ in states]
    for u in range(n):
        for v in range(n):
            if u.bit_count()!=v.bit_count(): continue
            weights=[0,0]
            for h in (0,1):
                l=h; w=1
                for i in range(W):
                    ui=(u>>i)&1; vi=(v>>i)&1
                    r=l+ui-vi
                    if r not in (0,1): break
                    w*=c if ui!=vi else (b if ui==l else a)
                    l=r
                else:
                    assert l==h
                    weights[h]=w
            x,y=weights
            if x+y: T[u][v]=x+y
            # Exact squared absolute value of x*omega^(-1)+y*omega.
            norm2=x*x+y*y-x*y
            if u==v:
                assert x+y>=min(a,b)**W
                assert norm2<=(x+y-min(a,b)**W)**2
            else:
                assert x*y==0
                assert norm2==(x+y)**2
            if u in good:
                for t in range(3):
                    for h,w in enumerate(weights):
                        if w: C[idx[u,t]][idx[v,(t+2*h-1)%3]]=w
    assert len(bad)+2==2*len(good)
    return T,C,good,bad

def commutation(W):
    checks=0
    for a,b,c in TRIPLES:
        T,C,_,_=transfers(W,a,b,c)
        V,D,_,_=transfers(W,b,a,c)
        assert transpose(T)==V
        assert transpose(C)==D
    for i,j in combinations(range(len(TRIPLES)),2):
        T,C,_,_=transfers(W,*TRIPLES[i]); V,D,_,_=transfers(W,*TRIPLES[j])
        assert mul(T,V)==mul(V,T)
        assert mul(C,D)==mul(D,C)
        checks+=1
    return checks

def singular_moments(W,rows,kmax):
    T,C,g,b=transfers(W,*rows[0]); n=len(T)
    Tprod=ident(n); Cprod=ident(len(C)); d=1
    for a,bb,c in rows:
        T,C,_,_=transfers(W,a,bb,c)
        Tprod=mul(Tprod,T); Cprod=mul(Cprod,C)
        d*=abs(a-bb)**W
    G=restrict(Tprod,g); B=restrict(Tprod,b)
    GG=mul(transpose(G),G); BB=mul(transpose(B),B); CC=mul(transpose(Cprod),Cprod)
    P,Q,R=ident(len(G)),ident(len(B)),ident(len(Cprod))
    for k in range(1,kmax+1):
        P=mul(P,GG); Q=mul(Q,BB); R=mul(R,CC)
        assert trace(R)-trace(P)==trace(Q)+2*d**(2*k)

def main():
    rng=Random(100602); pairs=0; moments=0; arrays=0
    for W in (2,4,6,8):
        pairs+=commutation(W)
        count=48 if W<8 else 8
        for i in range(count):
            rows=[rng.choice(TRIPLES) for _ in range(1+i%4)]
            singular_moments(W,rows,3)
            arrays+=1; moments+=3
        print('width',W,'passed',flush=True)
    print(f'PASS: {pairs} commutation pairs (ice and color), {arrays} product arrays, {moments} exact singular-moment identities; all entrywise twist and transpose checks.')
if __name__=='__main__': main()
