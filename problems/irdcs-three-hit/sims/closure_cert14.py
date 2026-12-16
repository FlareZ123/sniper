#!/usr/bin/env python3
"""Exact rational certificate for layered free-reservoir closure with 3..4 hits."""
from fractions import Fraction as Q
DATA=[
(1,'481/1000','519/1000',3,1,[('0','1/25'),None,('24/25','1')]),
(2,'1/25','3/40',3,0,[None,('481/1000','519/1000'),('24/25','1')]),
(3,'3/40','11/100',3,0,[None,('481/1000','519/1000'),('37/40','1')]),
(3,'927/2000','1073/2000',3,1,[('0','3/40'),None,('37/40','1')]),
(4,'11/100','9/50',3,0,[None,('927/2000','1073/2000'),('89/100','1')]),
(4,'223/500','277/500',3,1,[('0','11/100'),None,('89/100','1')]),
(5,'9/50','69/250',3,0,[None,('223/500','277/500'),('41/50','1')]),
(5,'11/40','57/200',4,1,[('0','9/50'),None,('223/500','277/500'),('41/50','1')]),
(5,'411/1000','589/1000',3,1,[('0','9/50'),None,('41/50','1')]),
(6,'57/200','763/2000',4,1,[('0','57/200'),None,('411/1000','589/1000'),('143/200','1')]),
(6,'717/2000','1283/2000',3,1,[('0','57/200'),None,('143/200','1')])]
EPS=Q(1,1000)

def constraints(k,j,parents):
    out=[(-1,j,Q(0)),(1,-j-1,Q(0)),(1,k-1-j,Q(1)),(-1,j-k,Q(-1))]
    for i,par in enumerate(parents):
        if i==j:assert par is None;continue
        a,b=map(Q,par);out.extend([(-1,j-i,-a),(1,i-j,b)])
    return out

def witness(x,cs):
    lo,hi=Q(0),Q(1)
    for A,B,C in cs:
        v=C-EPS-A*x
        if B>0:hi=min(hi,v/B)
        elif B<0:lo=max(lo,v/B)
        else:assert v>=0
    assert lo<=hi,(x,lo,hi)
    d=(lo+hi)/2
    assert all(A*x+B*d<=C-EPS for A,B,C in cs)
    return d

def merge(iv):
    out=[]
    for a,b in sorted(iv):
        assert 0<=a<=b<=1
        if out and out[-1][1]>=a:out[-1]=(out[-1][0],max(out[-1][1],b))
        else:out.append((a,b))
    return out

def covered(a,b,S):return any(c<=a<=b<=d for c,d in S)

def verify(verbose=True):
    S=[(Q(0),Q(1,25)),(Q(24,25),Q(1))]
    for lev in range(1,7):
        added=[]
        for l,aa,bb,k,j,parents in DATA:
            if l!=lev:continue
            a,b=Q(aa),Q(bb);assert len(parents)==k and 3<=k<=4 and 0<=j<k
            assert all(covered(*map(Q,par),S) for par in parents if par is not None)
            cs=constraints(k,j,parents)
            d0,d1=witness(a,cs),witness(b,cs)
            assert all(abs(B)<=4 for A,B,C in cs)
            if verbose:print(lev,aa,bb,k,j,'d=',d0,d1)
            added.extend([(a,b),(1-b,1-a)])
        S=merge(S+added)
        if verbose:print('S',[(str(a),str(b)) for a,b in S])
    assert S==[(Q(0),Q(1))]
    if verbose:print('PASS: 11 exact row templates, six layers, 1/1000 margin at both endpoints; all normalized positions covered')
    return S

if __name__=='__main__':verify()
