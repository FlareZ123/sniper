#!/usr/bin/env python3
"""Exact small-circle/centered-sign certificates for finite odd midpoint strip.
Inherits the parity-free midpoint bulk and falling grid. Failure is unresolved.
"""
from fractions import Fraction as Q
from math import comb,isqrt
from odd_midpoint_edge140 import T,cutoff
import sys

def C(d,t,n):return sum(Q(d,(n+k)**2) for k in range(1,t+1))
def J_of(d,t):
    lo,hi=0,(5*d+6)//7
    while hi-lo>1:
        m=(lo+hi)//2
        if C(d,t,m)>Q(7,5):lo=m
        else:hi=m
    return hi

def ceil_sqrt(q,scale=1<<32):
    # Upper rational bound for sqrt(q), by integer arithmetic.
    a=q.numerator*scale*scale; b=q.denominator
    v=isqrt(a//b)
    if v*v*b<a:v+=1
    return Q(v,scale)

class Cert:
    def __init__(self,d,t):
        self.d,self.t=d,t;self.p=[1];self.B=[1]
        self.J=J_of(d,t)
        self.m=2 if comb(t+2,2)>d*t else 3
        assert comb(t+self.m,self.m)>d*t
    def fill(self,k):
        for n in range(len(self.p),k+1):
            b=comb(self.t+n,n);self.B.append(b);self.p.append(comb(b+self.d-1,self.d))
    def vals(self,r,K):
        self.fill(K+1);a,b=r.numerator,r.denominator
        # All weights have the common positive denominator b^K.
        v=[0]*(K+1);u=b**K
        for k in range(K+1):
            v[k]=self.p[k]*u
            if k<K:u=u//b*a
        q=Q(self.p[K+1]*a,self.p[K]*b)
        return v,q,b**K
    def circle(self,k,c):
        self.fill(k+1);r=c*Q(self.p[k],self.p[k+1]);K=max(k+2,self.m+1)
        if r>=1:return None
        v,q,den=self.vals(r,K)
        if q>=1:return None
        tail=Q(v[K])*q/(1-q)
        tailder=Q(v[K])*(K*q/(1-q)+q/(1-q)**2)
        total=sum(v[1:]);dt=sum(j*v[j] for j in range(1,K+1))
        der=2*k*v[k]>dt+tailder
        if not der:return None
        return r,total+tail<v[0],2*v[k]>v[0]+total+tail
    def center_sign(self,n):
        # At exact algebraic radius sqrt(p[n-1]/p[n+1]), tail k>=m
        # alternation leaves margin >=1-2q; include prefix k<m exactly.
        self.fill(n+1);p=self.p
        if n<=self.m:return False
        q=ceil_sqrt(Q(p[n-1]*p[n+1],p[n]**2))
        if 2*q>=1:return False
        s=Q(0)
        for k in range(self.m):
            if k%2==n%2:continue # same-sign terms can only help
            ratio_sq=Q(p[k]**2,p[n]**2)*Q(p[n+1],p[n-1])**(n-k)
            s+=ceil_sqrt(ratio_sq)
        return 2*q+s<1
    def seam(self):
        J=self.J;self.fill(J)
        return J>=4 and Q(self.d*(self.d-1),4*self.B[J-2])<Q(7,5)*Q(J,J+1)**2
    def series_bounds(self,r,K,der=False):
        v,q,den=self.vals(r,K)
        if q>=1:return None
        if der:
            y=sum((-1)**k*k*w for k,w in enumerate(v))
            e=Q(v[K])*(K*q/(1-q)+q/(1-q)**2)
        else:
            y=sum((-1)**k*w for k,w in enumerate(v))
            e=Q(v[K])*q/(1-q)
        return Q(y-e,den),Q(y+e,den)
    def interval_bounds(self,a,b,K):
        u,qa,da=self.vals(a,K);v,qb,db=self.vals(b,K)
        if qb>=1:return None
        tail=Q(v[K],db)*qb/(1-qb)
        lo=Q(sum(u[::2]),da)-Q(sum(v[1::2]),db)-tail
        hi=Q(sum(v[::2]),db)-Q(sum(u[1::2]),da)+tail
        return lo,hi
    def minimum_sign(self,k,ri,ro):
        # Unique real minimum in (ri,ro); derivative signs already certified.
        # Work in breakpoint-normalized rational coordinate to limit sizes.
        self.fill(k+1);r0=Q(self.p[k],self.p[k+1]);K=max(k+8,self.m+5)
        a,b=ri/r0,ro/r0
        for it in range(80):
            m=(a+b)/2;r=m*r0
            q=self.series_bounds(r,K,True)
            if q is None or q[0]<=0<=q[1]:
                K+=5
                if K>80:return None
                continue
            if q[1]<0:a=m
            else:b=m
            if it>=3:
                z=self.interval_bounds(a*r0,b*r0,K)
                if z is not None:
                    if z[0]>0:return 1
                    if z[1]<0:return -1
        return None
    def solve(self):
        if not self.seam():return None,'seam'
        cs=[Q(1,10),Q(1,5),Q(3,10),Q(1,3),Q(2,5),Q(1,2),Q(3,5),Q(2,3),Q(7,10),Q(3,4),Q(4,5),Q(17,20),Q(9,10),Q(19,20)]
        inners={};outers=[]
        for k in range(1,min(self.J-1,12)+1):
            for c in cs:
                z=self.circle(k,c)
                if z is None:continue
                r,i,o=z
                if i:inners[k]=max(r,inners.get(k,Q(0)))
                if o and k>=self.m:outers.append((k,r))
            if any(k0==k for k0,r in outers):
                # Try complete exterior signs and the two-disk count.
                if not all(self.center_sign(n) for n in range(k+1,self.J)):continue
                for k0,ro in outers:
                    if k0!=k:continue
                    for ki in (k,k-1):
                        ri=inners.get(ki)
                        if ri is None or ri>=ro:continue
                        if ki==k:return k-k%2,'generic'
                        if ki%2==0:return ki,'even-break'
                        sg=self.minimum_sign(ki,ri,ro)
                        if sg is not None:return ki+1 if sg>0 else ki-1,'min+' if sg>0 else 'min-'
        return None,'cluster/grid'

def main():
    dlo=int(sys.argv[1]) if len(sys.argv)>1 else 11
    dhi=int(sys.argv[2]) if len(sys.argv)>2 else 63
    for d in range(dlo,dhi+1):
        n0=cutoff(d);lo=T(d)+1 if T(d)%2==0 else T(d);hi=n0-2 if n0%2 else n0-3
        for t in range(lo,hi+1,2):
            c=Cert(d,t);ans,kind=c.solve()
            print(f'd={d} t={t} N={ans} {kind}',flush=True)
if __name__=='__main__':main()
