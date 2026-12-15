#!/usr/bin/env python3
"""Finite small-t cluster certificates; pipe stdout into exact C++ exterior grid.
Unresolved cases are explicitly reported to stderr; no omitted case is certified.
"""
from fractions import Fraction as Q
from math import comb
from odd_midpoint_edge140 import T
from odd_midpoint_finite140 import Cert
import sys
class Small(Cert):
    def __init__(self,d,t):
        self.d,self.t=d,t;self.p=[1];self.B=[1]
        self.m=1
        while comb(t+self.m,self.m)<=d*t:self.m+=1
    def solve(self):
        cs=[Q(1,10),Q(1,5),Q(3,10),Q(1,3),Q(2,5),Q(1,2),Q(3,5),Q(2,3),Q(7,10),Q(3,4),Q(4,5),Q(17,20),Q(9,10),Q(19,20)]
        inners={};outers=[]
        for k in range(1,min(self.t*(self.d-1)//2-1,24)+1):
            for c in cs:
                z=self.circle(k,c)
                if z is None:continue
                r,i,o=z
                if i:inners[k]=max(r,inners.get(k,Q(0)))
                if o and k>=self.m:outers.append(r)
            if outers:
                for ro in sorted(outers):
                    for ki in (k,k-1):
                        ri=inners.get(ki)
                        if ri is None or ri>=ro:continue
                        if ki==k:return k,k-k%2,ro
                        if ki%2==0:return k,ki,ro
                        sg=self.minimum_sign(ki,ri,ro)
                        if sg is not None:return k,ki+1 if sg>0 else ki-1,ro
                outers=[]
        return None
if __name__=='__main__':
    dlo,dhi=map(int,sys.argv[1:3])
    for d in range(dlo,dhi+1):
        for t in range(3,T(d),2):
            c=Small(d,t);z=c.solve()
            if z is None:print(f'FAIL d={d} t={t} cluster',file=sys.stderr,flush=True)
            else:
                k,N,r=z
                print(d,t,k,N,r.numerator,r.denominator,flush=True)
