#!/usr/bin/env python3
"""Exact rational verification of the Agent 5 Bernstein product certificate."""
from fractions import Fraction as Q
from math import comb
from random import Random
import argparse

def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a
def add(a,b):
    c=[Q(0)]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    return trim(c)
def scale(a,c): return trim([x*c for x in a])
def sub(a,b): return add(a,scale(b,-1))
def mul(a,b):
    c=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return trim(c)
def integ(a): return [Q(0)]+[x/Q(i+1) for i,x in enumerate(a)]
def upper(a):
    b=integ(a)
    return sub([sum(b)],b)
def bern(d,j): return [Q(0)]*j+[Q(comb(d,j)*comb(d-j,k)*(-1)**k) for k in range(d-j+1)]
def from_bern(d,weights):
    p=[Q(0)]
    for j,w in enumerate(weights):
        if w: p=add(p,scale(bern(d,j),w))
    return p
def cone_coeff(a,d):
    assert len(a)-1<=d,(len(a)-1,d)
    return [sum(a[k]*comb(d-k,j-k) for k in range(min(len(a)-1,j)+1)) for j in range(d+1)]
def cone(a,d):
    assert min(cone_coeff(a,d))>=0,(a,d,cone_coeff(a,d))

def counts(pred,x):
    n=len(pred); full=((1<<n)-1)^(1<<x); D=pred[x]
    U=sum(1<<i for i in range(n) if pred[i]>>x&1)
    p=[a&full for a in pred]
    ok=lambda s: s&D==D and s&U==0
    def nxt(s):
        r=full^s
        while r:
            bit=r&-r; r^=bit; i=bit.bit_length()-1
            if p[i]&s==p[i]: yield s|bit
    layers=[{0:(1,int(ok(0)))}]
    for _ in range(n-1):
        layer={}
        for s,(e,a) in layers[-1].items():
            for t in nxt(s):
                v,w=layer.get(t,(0,0))
                layer[t]=(v+e,w+a+e*ok(t))
        layers.append(layer)
    N=[0]*n; L=[0]*n; R=[0]*n; P=[0]*n
    suf={full:(1,int(ok(full)))}
    for k in range(n-1,-1,-1):
        if k<n-1:
            nxt_suf={}
            for s in layers[k]:
                pairs=[suf[t] for t in nxt(s)]
                e=sum(a for a,b in pairs)
                b=sum(b for a,b in pairs)+e*ok(s)
                nxt_suf[s]=(e,b)
            suf=nxt_suf
        for s,(a,l) in layers[k].items():
            if ok(s):
                b,r=suf[s]; N[k]+=a*b; L[k]+=l*b; R[k]+=a*r; P[k]+=l*r
    assert sum(L)==sum(R)
    return N,L,R,P

def check(pred,x):
    n=len(pred); M=n+1; N,L,R,P=counts(pred,x); E=sum(N)
    H=Q(sum((j+1)*N[j] for j in range(n)),M*E); mu=Q(sum(L),M*E)
    F=from_bern(n-1,[Q(n*v,E) for v in N])
    X=from_bern(n-1,[Q(n*v,E*(j+1)) for j,v in enumerate(L)])
    Y=from_bern(n-1,[Q(n*v,E*(n-j)) for j,v in enumerate(R)])
    Z=from_bern(n-1,[Q(n*v,E*(j+1)*(n-j)) for j,v in enumerate(P)])
    t=[Q(0),Q(1)]; u=[Q(1),Q(-1)]; tu=mul(t,u)
    p=integ(F); q=sub([Q(1)],p)
    J=integ(mul([H,Q(-1)],F))
    G=sub(scale(mul(tu,F),mu),J)
    Am=sub(mul(X,integ(mul(t,F))),mul(F,integ(mul(t,X))))
    Ap=sub(mul(F,upper(mul(t,X))),mul(X,upper(mul(t,F))))
    Bm=sub(mul(F,integ(mul(u,Y))),mul(Y,integ(mul(u,F))))
    Bp=sub(mul(Y,upper(mul(u,F))),mul(F,upper(mul(u,Y))))
    C=sub(mul(X,Y),mul(F,Z))
    cone(C,2*n-2)
    for A in (Am,Ap,Bm,Bp): cone(A,2*n-1)
    cone(sub(p,mul(t,X)),n)
    cone(sub(q,mul(u,Y)),n)
    brackets=(sub(q,mul(tu,Y)),add(p,mul(tu,Y)),add(q,mul(tu,X)),sub(p,mul(tu,X)))
    for A in brackets: cone(A,n+1)
    rhs=mul(tu,C)
    for A,B in zip((Am,Ap,Bm,Bp),brackets): rhs=add(rhs,mul(A,B))
    lhs=mul(add(X,Y),G)
    assert lhs==rhs,(pred,x,lhs,rhs)
    cone(lhs,3*n)
    c2=min(cone_coeff(G,n+1))>=0
    I=((1<<n)-1)^(1<<x)^pred[x]
    U=sum(1<<i for i in range(n) if pred[i]>>x&1); I&=~U
    has_cross=any((I>>i&1) and ((pred[i]&pred[x]) or any((U>>j&1) and (pred[j]>>i&1) for j in range(n))) for i in range(n))
    assert (G==[0])== (not has_cross), (pred,x,G)
    return c2

def all_natural(n):
    def rec(p):
        j=len(p)
        if j==n:
            yield p; return
        for v in range(1<<j):
            if all(not(v>>i&1) or (p[i]&v)==p[i] for i in range(j)):
                yield from rec(p+[v])
    yield from rec([])

def random_natural(n,rng):
    p=[]; prob=rng.random()
    for i in range(n):
        a=0
        for j in range(i):
            if rng.random()<prob: a|=(1<<j)|p[j]
        p.append(a)
    return p

def main():
    a=argparse.ArgumentParser(); a.add_argument('--max-exhaustive',type=int,default=5); a.add_argument('--random',type=int,default=30); a.add_argument('--seed',type=int,default=520261130); args=a.parse_args()
    count=fail=0
    for n in range(1,args.max_exhaustive+1):
        k=0
        for pred in all_natural(n):
            for x in range(n): fail+=not check(pred,x); k+=1
        count+=k; print('exhaustive',n,k,flush=True)
    rng=Random(args.seed)
    for n in range(args.max_exhaustive+1,15):
        for _ in range(args.random):
            p=random_natural(n,rng); x=rng.randrange(n)
            fail+=not check(p,x); count+=1
    print('PASS product certificate:',count,'vertex cases; original C2 failures:',fail,flush=True)
if __name__=='__main__': main()
