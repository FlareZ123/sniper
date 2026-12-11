#!/usr/bin/env python3
"""Exact certificates for the nonoverlapping forbidden-gap pair pressure theorem.
Standard library only. Integer power iteration merely proposes a positive potential;
all pressure and dual inequalities are checked with Fraction arithmetic.
"""
from fractions import Fraction as Q
from math import comb
from collections import Counter
from itertools import combinations
from functools import lru_cache

@lru_cache(None)
def g(j,s):
    if s<0:return 0
    if j==0:return 3**s
    return sum(comb(j+k-1,k)*3**(s-k) for k in range(s+1))
def score(a,b,j,s):
    return g(j-a,s-b) if a<j else 2**(a-j)*g(0,s-b-a+j)

def typ(w):return (w.count('a'),w.count('b'),len(w)-len(w.lstrip('a')),len(w)-len(w.rstrip('a')))
def words(a,b):
    for pos in combinations(range(a+b),a):
        w=['b']*(a+b)
        for p in pos:w[p]='a'
        yield ''.join(w)
def types(j,s):
    return Counter(typ(w) for a in range(6) for b in range(1,s+1) if score(a,b,j,s) for w in words(a,b))

@lru_cache(None)
def pressure(x,L,d=5):
    a,b=x.numerator,x.denominator
    D=b**L;W=[a**k*b**(L-k) for k in range(L+1)]
    M=[[0]*(d+1) for _ in range(d+1)]
    for i in range(d+1):
        for k in range(L+1):
            j=max(0,i+k-d)
            if j<=d:M[i][j]+=W[k]
    scale=10**14;q=[scale]*(d+1)
    for _ in range(100):
        v=[sum(m*t for m,t in zip(row,q)) for row in M]
        q=[max(1,z*scale//max(v)) for z in v]
    v=[sum(m*t for m,t in zip(row,q)) for row in M]
    Y=10**13;num=min(t*D*Y//z for t,z in zip(q,v) if z)
    assert num>0 and all(t>0 for t in q)
    assert all(num*z<=Y*D*t for t,z in zip(q,v))
    return Q(num,Y)

def row_pair9(x,ts):
    y=pressure(x,9);mass={t:x**t[0]*y**t[1] for t in ts}
    U=sum(mass[t]*u for t,u in ts.items() if t[2]==5)
    V=sum(mass[t]*u for t,u in ts.items() if t[3]==5)
    assert U==V
    return {t:m*(1-Q(1,2)*U*(int(t[2]==5)+int(t[3]==5))) for t,m in mass.items()},Q(1)

def bound(j,s,ts,rows,fixed=0):
    assert all(l>=0 for l,_,_ in rows)
    out=Q(fixed)+sum(l*b for l,_,b in rows)
    for t,u in ts.items():
        a,b,_,_=t
        out+=u*max(0,score(a,b,j,s)-sum(l*A.get(t,0) for l,A,_ in rows))
    return out

def h56():
    j,s=5,6;ts=types(j,s)
    rows=[(Q('3.704'),{t:int(t[:2]==(2,1)) for t in ts},Q(1)),
          (Q('3.285'),{t:int(t[:2]==(3,1)) for t in ts},Q(1))]
    for x,l in [('0.67','777.784'),('0.675','4510.966'),('0.84','4.454')]:
        A,b=row_pair9(Q(x),ts);rows.append((Q(l),A,b))
    u=bound(j,s,ts,rows)
    assert u<g(j,s)
    print('H5[6]:',len(ts),'types,',sum(ts.values()),'literal candidates;', 'upper <',Q((u*1000).__ceil__(),1000),'<',g(j,s), '=> H5[6] >=',g(j,s)-u.__floor__())
    for x in [Q('0.67'),Q('0.675'),Q('0.84')]:print('pressure',x,pressure(x,9))
    return u
if __name__=='__main__':h56()
