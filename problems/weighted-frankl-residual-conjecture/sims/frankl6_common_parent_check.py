#!/usr/bin/env python3
"""Integer diagnostics for the analytic residual-six common-parent theorem."""
from itertools import combinations
from math import prod
from random import Random
from fractions import Fraction as Q

def subs(mask):
    s=mask
    while True:
        yield s
        if s==0:return
        s=(s-1)&mask

def es(vals,k):
    a=[1]+[0]*k
    for v in vals:
        for j in range(k,0,-1):a[j]+=v*a[j-1]
    return a

def close(g):
    while True:
        h=g|{a&b for a in g for b in g}
        if h==g:return g
        g=h

def check(g,y,q,f):
    n=q+f+1; P=set(range(1,q+1)); F=list(range(q+1,n));D=[0]*n
    J5=0;J4=0
    for inds in combinations(F,4):
        mask=sum(1<<i for i in inds)
        J4+=prod(y[i] for i in inds)*(sum(a in g for a in subs(mask))-5)
    for inds in combinations(F,5):
        mask=sum(1<<i for i in inds)
        family=[a for a in subs(mask) if a in g]
        j=sum(5-2*a.bit_count() for a in family)
        e=sum(5-a.bit_count() for a in family if a.bit_count()>=2)
        assert 5*j+2*e>=30
        J5+=prod(y[i] for i in inds)*j
    for inds in combinations(range(n),6):
        mask=sum(1<<i for i in inds)
        family=[a for a in subs(mask) if a in g]
        h={i:len(family)-2*sum(bool(a>>i&1) for a in family) for i in inds}
        wt=prod(y[i] for i in inds)
        for i in inds:D[i]+=wt*h[i]
        if 0 in inds:
            t=len(P.intersection(inds)); a=sum(h[i] for i in inds if i)
            if t==0:
                j=sum(5-2*b.bit_count() for b in family if not b&1)
                assert a>=-11+j
            else:assert a>=[0,5,6,6,6,5][t]
    E=es(y[1:q+1],5); V=es(y[q+1:],6);Y=E[1]
    A=sum(D[1:]);B=sum(D[i]//y[i] for i in P)
    assert all(D[i]%y[i]==0 for i in P)
    L=-11*V[5]+5*Y*V[4]+6*E[2]*V[3]+6*E[3]*V[2]+6*E[4]*V[1]+5*E[5]
    K=sum(max(0,q-s)*(5-s)*E[s]*V[4-s]-(15-s)*E[s]*V[4-s] for s in range(5) if q>s)
    K+=q*J4
    assert A>=y[0]*(L+J5)-28*V[6] and B>=y[0]*K+6*q*V[5]
    if f<5:
        assert L>=0
        branch='few free'
    elif q>=5:
        k=10*V[4]+2*Y*V[3]-4*E[2]*V[2]-8*E[3]*V[1]-10*E[4]
        assert B>=y[0]*k+6*q*V[5]
        assert A+Q(6,5)*Q(V[5],V[4])*B>=0
        branch='many children'
    else:
        assert q==4
        R=Q(V[5],V[4]); alpha=R/V[1]
        if alpha>=Q(1,10):
            assert J5+4*R*J4>=6*V[5]
            assert A+R*B>=0
            branch='high ratio'
        else:
            assert Q(V[5]*V[3],V[4]**2)<=Q(63,80)
            k=5*V[4]-2*Y*V[3]-7*E[2]*V[2]-10*E[3]*V[1]
            assert B>=0 or A+R*B>=0
            branch='low ratio'
    assert max(D)>=0
    return branch

def main():
    rng=Random(6014705);counts={}
    for q,f in [(q,f) for q in (4,5,6) for f in range(9) if q+f+1>=6]+[(q,f) for q in (1,2,3) for f in range(5) if q+f+1>=6]:
        n=q+f+1; P=(1<<(q+1))-2
        base={0,1}|{1|(1<<i) for i in range(1,q+1)}|{1<<i for i in range(q+1,n)}
        for k in range(8):
            g=set(base)
            for _ in range(rng.randrange(0,35)):
                a=rng.randrange(1<<n)
                if a&P:a|=1
                g.add(a)
            if k==3 and f>=5:
                # Force a free-star section; the no-parent average can be negative.
                a=1<<(q+1)
                F=sum(1<<i for i in range(q+1,n))
                g|={b for b in subs(F) if b&a}
            g=close(g)
            y=[rng.randint(1,15) for _ in range(n)]
            if k%4==0:y[q+1:]=[100*z for z in y[q+1:]]
            if k%4==1:y[-1]*=1000
            if k%4==2:y[q+1:]=[100]*f
            branch=check(g,y,q,f);counts[branch]=counts.get(branch,0)+1
    print('PASS:',sum(counts.values()),'weighted families;',counts)
if __name__=='__main__':main()
