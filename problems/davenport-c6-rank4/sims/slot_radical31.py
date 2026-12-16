#!/usr/bin/env python3
"""Exact diagnostics for A31 period/near-top transport. Python 3, no dependencies.
No claim that the fixture sequences are minimal or that this enumerates candidates.
"""
from itertools import product
from random import Random


def mul_linear(P, a, p):
    out = {}
    for e, v in P.items():
        for j, b in enumerate(a):
            if b and e[j] < p-1:
                f = e[:j] + (e[j]+1,) + e[j+1:]
                out[f] = (out.get(f,0)+v*b) % p
    return {e:v for e,v in out.items() if v}


def leading(p, labels):
    P = {(0,)*4:1}
    for a in labels:
        P = mul_linear(P,a,p)
    return P


def group_coeff(p,labels,signs):
    V = list(product(range(p),repeat=4))
    q = {v:0 for v in V}; q[(0,)*4]=1
    for a,sign in zip(labels,signs):
        q = {v:(q[v]+sign*q[tuple((x-y)%p for x,y in zip(v,a))])%p for v in V}
    return q


def add(a,b,p): return tuple((x+y)%p for x,y in zip(a,b))


def check_period(p,labels):
    P=leading(p,labels); q=group_coeff(p,labels,[-1]*len(labels))
    predicted=[h for h in q if not mul_linear(P,h,p)]
    actual=[h for h in q if all(q[add(v,h,p)]==w for v,w in q.items())]
    assert predicted==actual, (p,labels,predicted,actual)
    return len(actual)


def check_fourier(p,labels,k):
    n=len(labels); D=4*(p-1); top=(p-1,)*4
    assert k in (D,D-2) and all(sum(a[j] for a in labels)%p==0 for j in range(4))
    # Full-cube signed character sum of the indicator of odd zero-sum.
    raw=group_coeff(p,labels,[-1]*k+[1]*(n-k))[(0,)*4]
    actual=raw*pow(2,D-n,p)%p
    P=leading(p,labels[:k])
    if k==D:
        predicted=P.get(top,0)
    else:
        predicted=0
        for i,a in enumerate(labels):
            val=mul_linear(mul_linear(P,a,p),a,p).get(top,0)
            predicted+=val*pow(6 if i<k else 2,-1,p)
        predicted%=p
    assert predicted==actual,(p,k,predicted,actual)
    return actual


if __name__=='__main__':
    rng=Random(430931); B=[tuple(int(i==j) for i in range(4)) for j in range(4)]
    for p in (5,7):
        D=4*(p-1); counts=[]; period_fixtures=0; fourier=[]
        for headroom in (3,p-1):
            # Include nontrivial periods, with zero factors permitted in mixed diagnostics.
            fixtures=[]
            for k in (1,2,3):
                d=[0]*4
                for i in range(headroom): d[i%k]+=1
                fixtures.append([v for v,a in zip(B,d) for _ in range(p-1-a)])
            for _ in range(5):
                fixtures.append([tuple(rng.randrange(p) for _ in range(4)) for __ in range(D-headroom)])
            assert all(len(a)==D-headroom for a in fixtures)
            counts.append((headroom,[check_period(p,a) for a in fixtures]))
            period_fixtures+=len(fixtures)
        for _ in range(8):
            Y=[tuple(rng.randrange(p) for _ in range(4)) for __ in range(8*p-3)]
            Y.append(tuple(-sum(a[j] for a in Y)%p for j in range(4)))
            fourier.append((check_fourier(p,Y,D),check_fourier(p,Y,D-2)))
        print('p',p,'period fixtures',period_fixtures,'period counts',counts,'Fourier checks',len(fourier)*2,'values',fourier)
