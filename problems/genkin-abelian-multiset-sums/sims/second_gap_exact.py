#!/usr/bin/env python3
"""Exact finite certificate for the second-order gap. Standard library only.
Proof: ../im-results/second-order-gap-agent26.md. Reduced layer method adapted
from Renneson, checks/layers.py, Apache-2.0, e6ccf3cfecc7f4f59521d5d495be477a24771944.
No optimization solver is needed for replay.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from math import comb
import json
from pathlib import Path

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def core_check():
    for b,expected in [(4,(0,0)),(5,(24,5)),(6,(60,7))]:
        masks=[sum(1<<x for x in p) for p in combinations(range(b),2)]
        rows=[(p,q) for p in masks for q in masks if not p&q]
        def compatible(a,c):
            p,q=a;r,s=c
            return (p!=r and q!=s and p&s and q&r and
                    ((p|q)!=(r|s) or (p==s and q==r)))
        first=(3,12)
        candidates=[a for a in rows if compatible(first,a)]
        number=maximum=0
        for a,c in combinations(candidates,2):
            if not compatible(a,c): continue
            tri=[first,a,c];union=0
            for p,q in tri: union|=p|q
            if union!=(1<<b)-1: continue
            number+=1
            free=sum(all((p&T)!=p and (q&T)!=0 for p,q in tri)
                     for T in range(1<<b))
            maximum=max(maximum,free)
        assert (number,maximum)==expected,(b,number,maximum)
        print('rank-two core',b,number,maximum)

def moment_bound(n):
    N,d=2**n,C(n,2)
    s,t=n//2,(n+1)//2
    a,b=n*C(n,s-2),n*C(n,t-2)
    ar=[4**r*C(n-2*r,s-2-r) for r in range(1,n//2+1)]
    br=[4**r*C(n-2*r,t-2-r) for r in range(1,n//2+1)]
    return max((F(C(n,s))+F(2*a,j+1)+F(2*b,k+1)
                -F(d,3)*max(F(2*A,j*(j+1))+F(2*B,k*(k+1))
                            for A,B in zip(ar,br)))/N
               for j in range(1,n+1) for k in range(1,n+1))

def family(n):
    return [(t,r) for t in (0,1,2) for r in range(1,(n+t)//2)
            if 2*r+2-t<=n]

class Table:
    def __init__(self): self.rows=[]
    def line(self,terms,rhs=0,equality=False):
        co=Counter()
        for v,c in terms:
            if c: co[v]+=c
        self.rows.append((co,rhs,equality))
    def eq(self,terms,rhs=0): self.line(terms,rhs,True)

def instance(n):
    T=Table();N=2**n;d=C(n,2);rr=family(n)
    T.line([(('R',t,r),1) for t,r in rr],F(1,3))
    lo,hi=max(2,n//2-5),(n+1)//2+1
    for s in range(lo,hi+1):
        h,k,l=s-2,s-1,n-s+1;U=('U',s)
        if s<=n-s<=hi:
            T.line([(U,1),(('U',n-s),1),('rho',-1)],-F(C(n,s),N))
        Z=[(x,y,('Z',s,x,y)) for x in range(l+1) for y in range(n-x+1)
           if x+y and (h or (x,y)==(1,0))]
        T.line([(z,1) for x,y,z in Z]+[(U,-1)])
        G=F(n*C(n-1,h),N)
        T.eq([(z,x) for x,y,z in Z],G)
        T.eq([(z,y) for x,y,z in Z],F(n*C(n-1,h-1),N))
        for i in (0,1,2):
            moment=[(z,C(x,2-i)*C(y,i)) for x,y,z in Z]
            for t,r in rr:
                count=C(2-t,i-t)*C(n-2-2*r+t,h-r-i+t)
                moment.append((('R',t,r),-F(d*4**r*count,N)))
            T.eq(moment)
        if s==lo: continue
        growth=[(('U',k),1),(U,-1)]
        used=[(('q',k),-G*l)]
        for x in range(1,l+1):
            v=('v',s,x)
            T.line([(z,x+h-n+int(x+y>=2)) for i,y,z in Z if i==x]+[(v,n)])
            growth.append((v,1));used.append((v,n*x))
        T.line(growth,-F(C(n-1,h),N));T.eq(used)
    for k in range(lo,n-lo+1):
        if 2*k<=n:
            edge=[(('R',0,r),F(4**r*C(n-2-2*r,k-1-r),C(n-2,k-1)))
                  for t,r in rr if t==0]
            T.line([(('q',k),-1),(('q',n-k),-1)]+[(v,-f) for v,f in edge],-1)
    return T

def replay(n,dual,scale):
    T=instance(n);coef=Counter();rhs=F(0);prev=-1
    for i,w in dual:
        assert type(i) is int and prev<i<len(T.rows);prev=i
        row,b,eq=T.rows[i]
        assert type(w) is int and w!=0 and (eq or w>=0)
        rhs+=w*b
        for v,c in row.items(): coef[v]+=w*c
    lower=min(0,coef.pop('rho',0))*F(3,4)+sum(min(0,c) for c in coef.values())
    return (lower-rhs)/scale

def main():
    core_check()
    for n in range(4,27):
        b=moment_bound(n);assert b>F(3,4),(n,b)
        print('central',n,b)
    data=json.loads(Path(__file__).with_name('second_gap_duals.json').read_text())
    assert type(data['scale']) is int and data['scale']>0
    assert set(data['duals'])=={str(n) for n in range(27,34)}
    for n in range(27,34):
        m=replay(n,data['duals'][str(n)],data['scale']);assert m>0,(n,m)
        print('layer',n,m)
    assert 36*(34-2)<=34**2 and 2*34>36 and F(23*34,864)>F(8,9)
    print('PASS: all finite cases, rank-two cores, and large-n threshold')

if __name__=='__main__': main()
