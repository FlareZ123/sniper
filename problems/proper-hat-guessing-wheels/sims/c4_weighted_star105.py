#!/usr/bin/env python3
from fractions import Fraction as Q
from itertools import product

def params(b):
    a=1-b; d=(b/a)**2; c=d/(1-d); k=1-b/a
    return a,d,c,k

def g(x,y,b):
    return x*y+x*max(0,y-b)+y*max(0,x-b)

def half(x,b,lam):
    a,d,c,k=params(b)
    z=min(1,d/x) if x else Q(1)
    return a*(3-x-z-min(d,1-z))+lam*g(a*(1-x),a*(1-z),b)

def vertices(b):
    a,d,c,k=params(b)
    B=[Q(0),d,c,d/k,k,Q(1)]
    assert 0<d<c<d/k<k<1 and d<Q(1,3)
    V={(x,y) for x,y in product(B,B) if x+y<=1}
    V|={(x,1-x) for x in B}; V|={(1-x,x) for x in B}
    return V

def minimum(b,lam):
    return min((half(x,b,lam)+half(y,b,lam),x,y) for x,y in vertices(b))

def necessary(q,s,lam=Q(61,200)):
    if q<s+2 or s<1: return True
    n=q-1; t=Q(s,n); b=Q(2*s+1,2*n)
    if not (0<b<Q(1,2) and t<=Q(1,2)): return True
    a,d,c,k=params(b)
    if not (0<d<c<d/k<k<1 and d<Q(1,3)): return True
    M,_,_=minimum(b,lam); B=4*a*(1-d)
    T=q*n*n+q*n*(n-1)**2
    U=q*(2*s*n-s*s)+q*n*(2*s*(n-1)-s*s)
    O=2*U-T
    return 8*t*Q(q,n)+4*lam*Q(O,q*n**3)>=B+(2-4*t)*max(0,M-B-12*lam/n)

if __name__=='__main__':
    t=Q(607,2000); lam=Q(61,200); a,d,c,k=params(t)
    M,x,y=minimum(t,lam); B=4*a*(1-d)
    assert (x,y)==(c,c)
    gap=B+(2-4*t)*(M-B)-8*t-4*lam*(4*t-2*t*t-1)
    assert gap==Q(17843810807461,79600000000000000)
    print('vertices',len(vertices(t)),'M',M,'B',B,'gap',gap)
