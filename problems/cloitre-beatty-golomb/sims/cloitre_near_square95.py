#!/usr/bin/env python3
"""Independent exact regression for closed-form near-square defect gaps.
Arithmetic in (1/r^2) Z[sqrt(r)]; no floating point comparisons.
The direct first-return partition uses successive translated interval
intersections, not the two-stage inducing proof of the formulas.
"""
from dataclasses import dataclass
from functools import total_ordering
from math import isqrt
import argparse

R=D=0
@total_ordering
@dataclass(frozen=True)
class Q:
    p:int=0
    q:int=0
    def __add__(self,o):
        if isinstance(o,int):o=Q(o*D)
        return Q(self.p+o.p,self.q+o.q)
    __radd__=__add__
    def __neg__(self):return Q(-self.p,-self.q)
    def __sub__(self,o):return self+-o if isinstance(o,Q) else self+(-o)
    def __rsub__(self,o):return -self+o
    def __mul__(self,n):return Q(self.p*n,self.q*n)
    __rmul__=__mul__
    def div(self,n):
        assert self.p%n==0 and self.q%n==0,(self,n)
        return Q(self.p//n,self.q//n)
    def sign(self):
        p,q=self.p,self.q
        if p==0:return (q>0)-(q<0)
        if q==0:return (p>0)-(p<0)
        if (p>0)==(q>0):return 1 if p>0 else -1
        a=p*p-R*q*q
        return ((a>0)-(a<0))*(1 if p>0 else -1)
    def __lt__(self,o):return (self-o).sign()<0
    def __floor__(self):
        v=isqrt(R*self.q*self.q)
        if self.q<0:v=-v-1 # irrational when q !=0
        return (self.p+v)//D
    def frac(self):return self-self.__floor__()
    def __repr__(self):return f'({self.p}+{self.q}sqrt({R}))/{D}'

def length(I):return sum((b-a for a,b in I),Q())
def merge(I):
    out=[]
    for a,b in sorted(I):
        if not a<b:continue
        if out and a<=out[-1][1]:out[-1]=(out[-1][0],max(b,out[-1][1]))
        else:out.append((a,b))
    return out

def shift(I,t):
    out=[];one=Q(D)
    for a,b in I:
        x=(a+t).frac();y=x+b-a
        if y<=one:out.append((x,y))
        else:out.extend(((Q(),y-one),(x,one)))
    return merge(out)

def split(A,B):
    """Disjoint exact partition of A into intersection with B, and complement."""
    hits=[];left=[];j=0
    for a,b in A:
        while j<len(B) and B[j][1]<=a:j+=1
        k=j;x=a
        while k<len(B) and B[k][0]<b:
            l,h=B[k]
            if x<l:left.append((x,l))
            lo=max(x,l);hi=min(b,h)
            if lo<hi:hits.append((lo,hi))
            x=max(x,h)
            if x>=b:break
            k+=1
        if x<b:left.append((x,b))
    return hits,left

def check(s,sgn,direct=True):
    global R,D
    R=s*s+sgn;D=R*R
    one=Q(D);c=Q(0,R);beta=Q(-sgn*s*D,sgn*D)
    eps=Q(sgn*D,-sgn*s*R);ell=beta.div(R)
    beta2=Q((R+s*s)*D,-2*s*D)
    cbeta2=Q(-2*s*D,(R+s*s)*R)
    # Independently derive exact sawtooth values by traversing all r breaks.
    breaks=sorted((j*c).frac() for j in range(R))
    assert len(set(breaks))==R and breaks[0]==Q()
    v=sum(((-j*c).frac() for j in range(R)),Q())
    vals=[v]
    for j in range(1,R):vals.append(vals[-1]+R*(breaks[j]-breaks[j-1])-one)
    from bisect import bisect_right
    b=one-c;i=bisect_right(breaks,b)-1
    K=min([vals[i]+R*(b-breaks[i])]+[v for a,v in zip(breaks,vals) if a>=b])
    actual=[]
    for a,z,v in zip(breaks,breaks[1:]+[one],vals):
        if v<K:
            # In both near-square families this crossing is on our lattice.
            actual.append((a,min(z,a+(K-v).div(R))))
    if sgn==1:
        J=[(u*c,u*c+(s-u)*ell) for u in range(s)]
        pred={2*R-L:ell for L in range(2,s+1)}
        pred[2*R-1]=ell-cbeta2
        pred[2*s*s+s+1]=cbeta2-beta2.div(R)
        pred[4*s*s+s+2]=beta2.div(R)
        if s>=2:pred[1]=(s*(s-1)//2)*ell
    else:
        J=[(u*c+(s-1)*eps,u*c+(s-1)*eps+(u+1)*ell) for u in range(s-1)]
        pred={2*s*s-s+1+u:ell for u in range(1,s-1)}
        pred[2*s*s-s+1]=ell-cbeta2
        pred[4*s*s-2*s]=(s-1)*ell-eps+2*cbeta2
        pred[6*s*s-2*s-1]=eps-(s-1)*ell-cbeta2
        if s>=3:pred[1]=((s-1)*(s-2)//2)*ell
    assert actual==J,(s,sgn,actual,J)
    assert all(v>Q() for v in pred.values())
    assert sum(pred.values(),Q())==length(J)
    assert sum((k*v for k,v in pred.items()),Q())==one
    if direct:
        remain=J[:];got={}
        t=Q()
        for k in range(1,max(pred)+1):
            t=(t-c).frac()
            hits,remain=split(remain,shift(J,t))
            if hits:got[k]=length(hits)
            if not remain:break
        assert not remain and got==pred,(s,sgn,got,pred)
    return len(J),len(pred),max(pred)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--direct',type=int,default=16);p.add_argument('--max',type=int,default=60);a=p.parse_args()
    n=0;nd=0
    for s in range(1,a.max+1):
        for sign in (-1,1):
            if s==1 and sign==-1:continue
            j,g,h=check(s,sign,s<=a.direct);n+=1;nd+=s<=a.direct
            if s<=5 or s in (a.direct,a.max):print(f'r={s*s+sign}: {j} components, {g} gaps, maximum {h}',flush=True)
    print(f'PASS {n} exact windows and measure identities, {nd} full exact return partitions')
