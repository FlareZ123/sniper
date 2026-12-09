#!/usr/bin/env python3
"""Literal even-order Hermitian frontier rank diagnostics."""
from math import comb,isqrt
import numpy as np
import dual_modular_chart74 as chart

class BinaryField:
    def __init__(self,q):
        self.q=q;self.p=2;self.f=q.bit_length()-1
        self.poly={4:7,16:19,64:67}[q]
        self.table=[[self._mul(a,b) for b in range(q)] for a in range(q)]
        self.bar=[self.pow(a,isqrt(q)) for a in range(q)]
        assert all(self.pow(a,q-1)==1 for a in range(1,q))
    def _mul(self,a,b):
        c=0
        while b:
            if b&1:c^=a
            a<<=1;b>>=1
            if a&self.q:a^=self.poly
        return c
    def mul(self,a,b):return self.table[a][b]
    def add(self,a,b):return a^b
    def neg(self,a):return a
    def conj(self,a):return self.bar[a]
    def pow(self,a,n):
        c=1
        while n:
            if n&1:c=self.mul(c,a)
            a=self.mul(a,a);n>>=1
        return c
    def sum(self,xs):
        c=0
        for x in xs:c^=x
        return c
    def dot(self,a,b):return self.sum(self.mul(x,y) for x,y in zip(a,b))

def rank_formula(q,D):
    r=isqrt(q);f=r.bit_length()-1;N=comb(2*D,D)
    assert r*r==q and r==2**f
    return D+(2*(N-1)**f if D%2==0 else N**f+(N-2)**f)

def check_rank(q,D):
    chart.Field=BinaryField
    F,ls,R=chart.graph(q,D,'H',0);A=R+R.T;N=len(ls)
    r=isqrt(q)
    assert N==np.prod([1+r*q**i for i in range(D)],dtype=object)
    P=A.copy()
    for _ in range(D-2):P=P@A;P.data%=2;P.eliminate_zeros()
    P=P.toarray()%2
    got=chart.rank_mod(P,2);want=rank_formula(q,D)
    assert got==want,(q,D,got,want)
    S=ls[:,None]+ls[None,:]
    B=((S>=D-1)&((S-(D-1))%2==0)).astype(np.int64)
    assert chart.rank_mod(P^B,2)==want-D
    print('Hermitian rank PASS',q,D,N,got,flush=True)

if __name__=='__main__':
    for q,D in ((4,2),(4,3),(16,2),(64,2)):
        check_rank(q,D)
