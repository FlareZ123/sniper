#!/usr/bin/env python3
"""Exact scalar certificates and diagnostics for refined suppression / linear s=4."""
from fractions import Fraction as Q
from itertools import combinations, product
from collections import Counter, defaultdict
from math import comb, prod
from random import Random
from attachment_gluing_agent49 import W, minima, wt, exp_neg_lower

P=Q(632121,10**6)
x=Q(1,4); q=1-x

def subsets(a):
    a=tuple(a)
    for i in range(len(a)+1):yield from map(frozenset,combinations(a,i))

def scalar_checks():
    assert 1-exp_neg_lower(Q(1))<P
    for k,r,x0 in [(2,0,Q(1,8)),(2,1,Q(13,25)),(3,0,Q(1,200)),(3,1,Q(13,50)),(4,1,Q(1,10))]:
        z=P**(k-r);a=[-z]*(k-1)+[1-2*z,-1];a[0]+=1
        a=[v*(1-x0)**i for i,v in enumerate(a)]
        B=[sum(a[j]*Q(comb(i,j),comb(k,j)) for j in range(i+1)) for i in range(k+1)]
        assert min(B)>0
        print('uniform cutoff',k,r,x0,'Bernstein minimum',min(B))
    beta=sum(Q(comb(3,k))*x**k*q**(3-k)*(1-(q if k==1 else Q(5,8))) for k in (1,2,3))
    assert beta==Q(21,128)
    assert q**4/(1-beta)==Q(81,214)
    assert x+Q(81,214)*P**2>P**2
    print('linear frequency-three elimination PASS')

def instance(rng,linear=True):
    # First 3 rows carry a common color c=0. Other intersections are random,
    # then all rows padded by genuinely private colors to uniform size four.
    n=rng.randrange(3,8);A=[{0} if i<3 else set() for i in range(n)];c=1
    for _ in range(3*n):
        inds=rng.sample(range(n),rng.choice((2,2,3)))
        if any(len(A[i])>=4 for i in inds):continue
        if linear and any(A[i]&A[j] for i,j in combinations(inds,2)):continue
        for i in inds:A[i].add(c)
        c+=1
    for row in A:
        while len(row)<4:row.add(c);c+=1
    w={i:x for i in range(c+3)}
    D=[frozenset(r-{0}) for r in A[:3]];B=[frozenset(r) for r in A[3:]]
    F=B+[D[i]|{c+i} for i in range(3)]
    return B,D,F,w

def insert_charge(old,D,w,budget):
    # old is the family with the D palette restored but new row absent.
    # Input budget <= weight on each minimum with D forbidden.
    out=defaultdict(Q);ms=minima(old+[D])
    for T,a in budget.items():
        for y in D:
            cand=[U for U in ms if U<=T|{y}]
            assert cand
            U=min(cand,key=lambda U:(len(U),tuple(sorted(U))))
            assert U&D=={y}
            out[U]+=a*w[y]
    assert all(a<=wt(U,w) for U,a in out.items())
    return out

def suppression_trials(n=160):
    rng=Random(494321);count=Counter()
    for j in range(n):
        linear=j%2==0;B,D,F,w=instance(rng,linear)
        A=B+D;a=W(A,w);f=W(F,w)
        ds={U for U in minima(B) if all(U&r for r in D)}
        d=sum((wt(U,w) for U in ds),Q(0));b=W(B,w)
        M=W(B+[r|{0} for r in D],w)
        assert M==a+x*(b-d)
        assert a>=q**3*f+x*(1-q**3)*d
        if linear:
            assert a>=q**3*f+Q(21,128)*d
            assert M>=x*b+Q(81,214)*f
            for S in subsets(range(3)):
                if not S:continue
                forb=frozenset().union(*(D[i] for i in S))
                R=[r-forb for r in B+[D[i] for i in range(3) if i not in S]]
                budget={T:wt(T,w) for T in minima(R)};Q_S=sum(budget.values(),Q(0))
                left=set(S)
                for i in sorted(S):
                    left.remove(i)
                    forb=frozenset().union(*(D[j] for j in left))
                    old=[r-forb for r in B+[D[j] for j in range(3) if j not in left and j!=i]]
                    budget=insert_charge(old,D[i],w,budget)
                assert sum(budget.values(),Q(0))==q**len(S)*Q_S
                cap=q if len(S)==1 else Q(5,8)
                assert all(budget.get(U,0)<=cap*wt(U,w) for U in ds)
                assert q**len(S)*Q_S<=a-(1-cap)*d
                count['linear subset allocations']+=len(budget)
            count['linear']+=1
        else:count['general']+=1
        count['positive d']+=bool(d)
    print('suppression diagnostics PASS',dict(count))

def cavity_checks():
    qmin=q**3;L=3*x*(1-x*qmin)**2
    width=((1-x*qmin)**3-qmin)*L**3
    assert width<Q(64,1000)
    eps=x*Q(64,1000);a=Q(11,100)
    types=list(product([x*qmin,x],[(0,0),(eps,0),(0,eps)]))
    maxima=[];cases=0
    for d in range(5):
        best=Q(0)
        for seq in product(types,repeat=d):
            z=[v for v,_ in seq];alpha=[p for _,(p,r) in seq];beta=[r for _,(p,r) in seq]
            u=x*sum(prod(1-z[k] for k in range(d) if k!=j) for j in range(d))
            D=q*sum((z[j]+alpha[j])*prod(1-z[k]+beta[k] for k in range(d) if k!=j) for j in range(d))
            best=max(best,D-a*(sum(z)-u));cases+=1
        maxima.append(best)
        assert best<=Q(286 if d<=2 else 314,1000)
    print('cavity polytope vertices',cases,'maxima',maxima)
    log2=Q(693148,1000000)
    assert sum(log2**j/Q(__import__('math').factorial(j)) for j in range(12))>2
    assert sum(Q(7)**j/Q(__import__('math').factorial(j)) for j in range(16))>1000
    H=Q(22933,100000)
    assert exp_neg_lower(2*H)>1-exp_neg_lower(Q(1))
    pen=Q(2,3000)+Q(7,13*4096)*q**6/(1-q)
    C=log2*Q(314,1000)+pen
    assert C<H and C*23<H*22
    for n in (19,21):assert C*n-log2*Q(28,1000)*2<H*(n-1)
    print('rate',C,'odd-order comparisons PASS')

if __name__=='__main__':
    scalar_checks();cavity_checks();suppression_trials()
