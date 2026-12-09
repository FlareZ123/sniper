#!/usr/bin/env python3
"""Independent literal matrix replay of the half-orbit seed (small fields)."""
from itertools import product
import sys


def prime_power(q):
    p=next(d for d in range(2,q+1) if q%d==0)
    f,r=0,q
    while r%p==0: f+=1; r//=p
    assert r==1
    return p,f


def field(q):
    p,f=prime_power(q)
    def digits(i,n=f):
        a=[]
        for _ in range(n): a.append(i%p); i//=p
        return a
    def enc(a): return sum(x*p**i for i,x in enumerate(a))
    def rem(a,b):
        a=list(a)
        for i in range(len(a)-1,len(b)-2,-1):
            c=a[i]
            for j in range(len(b)): a[i-len(b)+1+j]=(a[i-len(b)+1+j]-c*b[j])%p
        return a[:len(b)-1]
    if f==1:
        add=[[ (a+b)%p for b in range(q)] for a in range(q)]
        mul=[[ (a*b)%p for b in range(q)] for a in range(q)]
    else:
        # Find a monic polynomial with no monic divisor of degree <= f/2.
        for coeff in product(range(p),repeat=f):
            if not coeff[0]: continue
            mod=list(coeff)+[1]
            if all(any(rem(mod,list(c)+[1])) for d in range(1,f//2+1)
                   for c in product(range(p),repeat=d)):
                break
        else: raise AssertionError('no irreducible')
        ds=[digits(a) for a in range(q)]
        add=[[enc([(x+y)%p for x,y in zip(a,b)]) for b in ds] for a in ds]
        mul=[]
        for a in ds:
            row=[]
            for b in ds:
                z=[0]*(2*f-1)
                for i,x in enumerate(a):
                    for j,y in enumerate(b): z[i+j]=(z[i+j]+x*y)%p
                row.append(enc(rem(z,mod)))
            mul.append(row)
    neg=[a.index(0) for a in add]
    inv=[0]+[a.index(1) for a in mul[1:]]
    def powers(a):
        out=[1]
        while True:
            z=mul[out[-1]][a]
            if z==1: return out
            out.append(z)
    gen=next(a for a in range(1,q) if len(powers(a))==q-1)
    return p,add,mul,neg,inv,powers(gen)


def sets(m,b,variant):
    P=set(range(0,m,b))
    if variant=='perturb':
        assert b>=3 and m>2*b and (b,m)!=(3,8)
        S=set(range(b)); S0=(S-{1})|{(1-b)%m,1+b}
        T1=set(range(m))-set((-a)%m for a in S0)
    else:
        assert 1<=b<=m-2
        S=set(range(b+1)); S0=set(range(1,b+1))
        T1=set(range(0,m-b,b))|{m-b-1}
    plus=lambda A,B:{(a+c)%m for a in A for c in B}
    allT=set(range(m))
    assert plus(S,P)==plus(S0,P)==allT
    assert plus({-a for a in S},P)==plus({-a for a in S0},P)==allT
    assert plus(S,T1)==allT and plus(S0,T1)==allT-{0}
    return S,S0,P,T1


def seed(q,verbose=True):
    p,add,mul,neg,inv,powers=field(q)
    d=1 if p==2 else 2; m=(q-1)//d
    def canon(M): return min(M,tuple(neg[x] for x in M))
    def mat(A,B):
        a,b,c,d=A; e,f,g,h=B
        return canon((add[mul[a][e]][mul[b][g]],add[mul[a][f]][mul[b][h]],
                      add[mul[c][e]][mul[d][g]],add[mul[c][f]][mul[d][h]]))
    def inverse(A):
        a,b,c,d=A; return canon((d,neg[b],neg[c],a))
    U=lambda x:canon((1,x,0,1))
    H=lambda i:canon((powers[i%m],0,0,inv[powers[i%m]]))
    w=canon((0,neg[1],1,0)); one=U(0)
    # One representative per y -> -1/y orbit, including every fixed point.
    Y={1}; seen={1,neg[1]}
    for y in range(1,q):
        if y not in seen:
            Y.add(y);seen.update((y,neg[inv[y]]))
    candidates=[]
    for b in range(1,m-1):
        for variant in ('interval','perturb'):
            if variant=='perturb' and not (b>=3 and m>2*b and (b,m)!=(3,8)):continue
            S,S0,P,T1=sets(m,b,variant)
            cost=(q-1)*len(S)+len(S0)+len(P-S)+(len(Y)-1)*len(P)+len(T1)
            candidates.append((cost,b,variant,S,S0,P,T1))
    cost,b,variant,S,S0,P,T1=min(candidates,key=lambda x:x[:3])
    A=set()
    for x in range(q):
        X=S0 if x==0 else S|P if x==1 else S
        A.update(mat(H(i),U(x)) for i in X)
    for y in Y:
        X=T1 if y==1 else P
        A.update(mat(w,mat(H(i),U(y))) for i in X)
    assert len(A)==cost
    G=set(mat(H(i),U(x)) for i in range(m) for x in range(q))
    G.update(mat(U(neg[x]),mat(w,mat(H(i),U(y))))
             for i in range(m) for x in range(q) for y in range(q))
    assert len(G)==q*(q*q-1)//d
    D={mat(inverse(a),b) for a in A for b in A}
    h=mat(w,U(1)); h2=mat(h,h)
    assert mat(h2,h)==one and h!=one and mat(w,w)==one and w!=one
    H3={one,h,h2}; H3p={mat(w,mat(z,w)) for z in H3}
    E=(H3|H3p|{w})-{one}
    assert D.isdisjoint(E) and D|{mat(z,w) for z in D}==G
    # Check the sufficient Hall-completion condition literally on blocks.
    block=lambda x:min(mat(x,z) for z in H3)
    occupied={block(a) for a in A}
    assert len(occupied)==len(A)
    partners=[block(mat(a,w)) for a in A if block(mat(a,w)) not in occupied]
    assert len(partners)==len(set(partners))
    if verbose: print(q,len(G),m,len(Y),b,variant,cost,'L',q*(m//3),'PASS',flush=True)
    return cost

if __name__=='__main__':
    for q in map(int,sys.argv[1:] or [8,11,13,16,17,19,23,25,27,29,31,32,37,41,43,47,49,53,59,61]): seed(q)
