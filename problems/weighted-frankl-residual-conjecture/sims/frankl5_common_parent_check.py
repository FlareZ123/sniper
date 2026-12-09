#!/usr/bin/env python3
"""Exact diagnostics for the two-sum common-parent proof; not an exhaustive proof."""
from itertools import combinations
from math import prod
from random import Random

def subsets(mask):
    s=mask
    while True:
        yield s
        if not s: break
        s=(s-1)&mask

def es(vals,k):
    a=[1]+[0]*k
    for v in vals:
        for j in range(k,0,-1): a[j]+=v*a[j-1]
    return a

def closure(g):
    while True:
        h=g|{a&b for a in g for b in g}
        if h==g:return g
        g=h

def local_four():
    count=0; minimum=0
    for family in range(1,1<<16,2):
        H=[a for a in range(16) if family>>a&1]
        if any(not (family>>(a&b)&1) for a in H for b in H):continue
        count+=1
        v=sum(4-2*a.bit_count() for a in H)
        assert v>=-4
        if all((1<<i) in H for i in range(4)):assert v>=0
        minimum=min(minimum,v)
    assert minimum==-4
    return count

def check(g,weights,q,f):
    n=q+f+1; P=set(range(1,q+1)); D=[0]*n
    for inds in combinations(range(n),5):
        T=sum(1<<i for i in inds)
        H=[a for a in subsets(T) if a in g]
        h={i:len(H)-2*sum(bool(a>>i&1) for a in H) for i in inds}
        val=prod(weights[i] for i in inds)
        for i in inds:D[i]+=val*h[i]
        if 0 in inds:
            t=len(P.intersection(inds)); a=sum(h[i] for i in inds if i)
            assert a>=(-4 if t==0 else 2 if t==1 else 4)
    E=es(weights[1:q+1],4);F=es(weights[q+1:],4);Y=E[1]
    A=sum(D[1:]);B=sum(D[i]//weights[i] for i in P)
    assert all(D[i]%weights[i]==0 for i in P)
    L=2*Y*F[3]+4*E[2]*F[2]+4*E[3]*F[1]+4*E[4]-4*F[4]
    K=(4*q-7)*F[3]+(3*q-9)*Y*F[2]+(2*q-9)*E[2]*F[1]+(q-7)*E[3]
    assert A>=weights[0]*L and B>=weights[0]*K
    assert L>=0 or K>0
    assert A>=0 or B>=0
    assert max(D)>=0
    return L<0

def main():
    rng=Random(514705); count=branch=0
    for q in (4,5,6):
        for f in range(8):
            n=q+f+1; P=(1<<(q+1))-2
            base={0,1}|{1|(1<<i) for i in range(1,q+1)}|{1<<i for i in range(q+1,n)}
            for k in range(20):
                g=set(base)
                for _ in range(rng.randrange(0,40)):
                    mask=rng.randrange(1<<n)
                    if mask&P:mask|=1
                    g.add(mask)
                g=closure(g)
                y=[rng.randint(1,12) for _ in range(n)]
                if k%3==0:
                    y[q+1:]=[100*z for z in y[q+1:]]
                if k%5==0:y[1]*=1000
                branch+=check(g,y,q,f);count+=1
    print(f'PASS: {local_four()} intersection-closed four-point sections; {count} exact weighted families; {branch} second-bound branch cases')
if __name__=='__main__':main()
