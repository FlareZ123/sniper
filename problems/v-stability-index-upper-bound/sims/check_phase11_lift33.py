"""Exact independent checks for the Q=11 pointwise lift counterexample."""
from math import gcd
from functools import reduce

D=4224
u=(33,1430,2761)
v=(2340,1560,324)
a=(48647,557051,1055185)
k=393
e=[(1,0,0),(0,1,0),(0,0,1)]
def plus(x,y): return tuple(b+c for b,c in zip(x,y))
def scale(n,x): return tuple(n*b for b in x)
def mixed(s,t,u=u,v=v): return plus(scale(s,u),scale(t,v))
def fits(x,n,counts,d=D,u=u,v=v):
    s,t,*p=counts
    return sum(counts)==n and min(counts)>=0 and all(
        s*b+t*c+d*f<=g for b,c,f,g in zip(u,v,p,x))
def member(x,n,d=D,u=u,v=v,require_pure=False):
    for s in range(min(n,min(b//c for b,c in zip(x,u)))+1):
        rem=tuple(b-s*c for b,c in zip(x,u))
        for t in range(min(n-s-int(require_pure),min(b//c for b,c in zip(rem,v)))+1):
            p=[(b-t*c)//d for b,c in zip(rem,v)]
            if s+t+sum(p)>=n:
                for i in range(3): p[i]-=min(p[i],s+t+sum(p)-n)
                assert fits(x,n,(s,t,*p),d,u,v)
                return (s,t,*p)
    return None

assert sum(u)==sum(v)==D
assert D//reduce(gcd,(D,*u))==384
assert D//reduce(gcd,(D,*v))==352
assert tuple((12*b-11*c)//D for b,c in zip(u,v))==(-6,0,7)
assert all((12*b-11*c)%D==0 for b,c in zip(u,v))
assert D//reduce(gcd,(D,*scale(12,u)))==32
for s in range(k+2):
    t=k+1-s
    i=min(32,s//12);j=32-i
    assert 12*i<=s and 11*j<=t
    assert mixed(12*i,11*j)==scale(D,(3+6*j,130,27+7*i))
    assert fits(mixed(s,t),k+1,(s-12*i,t-11*j,3+6*j,130,27+7*i))
assert member(mixed(383,10),393,require_pure=True) is None
assert member(a,k) is None
witnesses=[
    (a,392,(0,2,10,131,249)),
    (plus(a,e[0]),393,(196,9,5,62,121)),
    (plus(a,e[1]),393,(186,16,1,63,127)),
    (plus(a,e[2]),393,(182,11,4,66,130)),
    (plus(a,scale(D,e[0])),394,(371,17,0,0,6)),
    (plus(a,scale(D,e[1])),394,(381,10,3,0,0)),
    (plus(a,scale(D,e[2])),394,(383,6,5,0,0)),
    (plus(a,u),394,(0,6,8,130,250)),
    (plus(a,v),394,(9,0,12,129,244)),
]
for b,n,c in witnesses: assert fits(b,n,c)
assert sum(a)-D*k+1==852
assert fits((166,132,248),15,(0,5,2,2,6),35,(1,11,23),(17,12,6))
assert fits((306,132,373),17,(1,2,5,2,7),47,(1,11,35),(31,12,4))
print("PASS: R=393, phase-one (P,Q,g)=(12,11,32), socle defect 852, all five generator lifts blocked; two prior local examples rejected.")
