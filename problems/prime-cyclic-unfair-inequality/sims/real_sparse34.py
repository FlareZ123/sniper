#!/usr/bin/env python3
"""Exact rational contraction/positivity certificates for sparse-output real filters.
Standard library only. Centers and inverse approximations are literal witnesses.
The mathematical bridge is the Banach contraction theorem on a real box.
"""
from fractions import Fraction as Q
from dataclasses import dataclass

@dataclass(frozen=True)
class I:
    lo: Q
    hi: Q
    def __post_init__(self):assert self.lo<=self.hi
    @staticmethod
    def p(x):return I(Q(x),Q(x))
    def __add__(self,v):return I(self.lo+v.lo,self.hi+v.hi)
    def __neg__(self):return I(-self.hi,-self.lo)
    def __sub__(self,v):return self+-v
    def __mul__(self,v):
        a=(self.lo*v.lo,self.lo*v.hi,self.hi*v.lo,self.hi*v.hi)
        return I(min(a),max(a))
    def norm(self):return max(abs(self.lo),abs(self.hi))

def recurrence(N,B):
    b,c,t=B
    zero=I.p(0);one=I.p(1)
    y={-3:zero,-2:t,-1:zero,0:zero}
    D={j:[zero,zero,one if j==-2 else zero] for j in y}
    for j in range(1,N):
        y[j]=one-b*y[j-1]-c*y[j-3]
        D[j]=[-b*D[j-1][k]-c*D[j-3][k]-(y[j-1] if k==0 else y[j-3] if k==1 else zero) for k in range(3)]
    F=[y[N-3],y[N-2]-t,y[N-1]]
    J=[D[N-3],D[N-2][:],D[N-1]];J[1][2]=J[1][2]-one
    return y,F,J

def certify(N,nums,den,r,Cnums,Cden):
    center=[Q(x,den) for x in nums]
    box=[I(x-r,x+r) for x in center]
    C=[[I.p(Q(x,Cden)) for x in row] for row in Cnums]
    y,_,J=recurrence(N,box)
    _,F0,_=recurrence(N,[I.p(x) for x in center])
    zero=I.p(0)
    R=[[I.p(int(i==j))-sum((C[i][k]*J[k][j] for k in range(3)),zero) for j in range(3)] for i in range(3)]
    L=max(sum(x.norm() for x in row) for row in R)
    E=max(sum((C[i][k]*F0[k] for k in range(3)),zero).norm() for i in range(3))
    P=min([box[0].lo,box[1].lo,box[2].lo]+[y[j].lo for j in range(1,N-3)])
    assert L<Q(1,10) and E<r/2 and P>Q(1,1000)
    assert box[0].hi<box[1].lo
    assert y[1].hi<y[2].lo
    def up(v,k):return (v*k).__ceil__()
    def down(v,k):return (v*k).__floor__()
    print('N',N,'L <=',up(L,10**6),'/10^6','E/r <=',up(E/r,10**6),'/10^6','positive >=',down(P,10**6),'/10^6')
    return L,E,P

certify(17,[1135510159941,1488858061104,419878386142],10**12,Q(1,10**9),
        [[-31992133,477929619,298065023],[-176164440,287954050,235871463],[44135056,-47193121,-44082740]],10**8)
certify(23,[574840856911,1197090033610,467918512792],10**12,Q(1,10**9),
        [[-81458602,47444580,86303281],[-93516975,-31570617,31515737],[23261880,14897277,-1493473]],10**8)
