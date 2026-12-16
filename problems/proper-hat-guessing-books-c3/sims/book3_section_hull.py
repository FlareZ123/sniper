#!/usr/bin/env python3
"""Exact section-cut certificates for proper-book constants and all equality profiles.

Default: prove exact smallest slice at t=0 for k=3,...,36, and smallest
slice excess <=3*k^2 for all 0<=t<=k^2 in k=8,...,36. All arithmetic
uses integers/Fraction; pruning uses closed-volume chord majorants.
"""
from functools import lru_cache
from fractions import Fraction
from bisect import bisect_right
import argparse


def T(k):
    return 1+sum(j**j for j in range(1,k+1))


def rootfloor(n,k):
    if n==0:return 0
    l=0;h=1<<((n.bit_length()+k-1)//k)
    while l+1<h:
        m=(l+h)//2
        if m**k<=n:l=m
        else:h=m
    return h if h**k<=n else l


def block(k,n):
    assert k>=2 and n>=1
    b=rootfloor(n,k);v=b**k;j=0
    while j<k-1 and v*(b+1)//b<=n:
        v=v*(b+1)//b;j+=1
    assert v<=n<v+v//b
    base=(k-j)*(v//b)+j*(v//(b+1))
    return v,v+v//b,v-base


@lru_cache(maxsize=200000)
def g(k,n):
    assert n>=0 and k>=1
    if not n:return 0
    if k==1:return n-1
    v,_,h=block(k,n)
    return h+g(k-1,n-v)


def cross(a,b,c):
    return (b[0]-a[0])*(c[1]-b[1])-(b[1]-a[1])*(c[0]-b[0])


@lru_cache(maxsize=100000)
def hull(k,lo,hi):
    assert 0<=lo<=hi
    if lo==hi:return ((lo,g(k,lo)),)
    if k==1:return ((lo,g(k,lo)),(hi,g(k,hi)))
    out=[]
    def add(x,y):
        if out and x==out[-1][0]:
            assert y==out[-1][1]
            return
        assert not out or x>out[-1][0]
        while len(out)>=2 and cross(out[-2],out[-1],(x,y))>=0:
            out.pop()
        out.append((x,y))
    a=lo
    if a==0:
        add(0,0)
        a=1
    while a<hi:
        v,end,h=block(k,a)
        b=min(hi,end)
        if a==v and b==end:
            # Graph is below the straight chord between closed volumes.
            add(a,h);add(b,g(k,b))
        else:
            # Exact recurrence translates the smaller-dimensional graph.
            for x,y in hull(k-1,a-v,b-v):add(v+x,h+y)
        a=b
    add(hi,g(k,hi))
    assert out[0][0]==lo and out[-1][0]==hi
    return tuple(out)


def evalh(h,x):
    assert h[0][0]<=x<=h[-1][0]
    j=bisect_right(h,x,key=lambda point: point[0])-1
    a,v=h[j]
    if a==x:return Fraction(v)
    b,w=h[j+1]
    return Fraction(v*(b-x)+w*(x-a),b-a)


def verify(k,t=0,delta_max=0,relax=False):
    """Prove all admissible smallest slices have excess <=delta_max.

    For relax=False, t is the exact excess. For relax=True, t is an upper
    bound on the actual excess, and g_d(y0+actual_t)<=g_d(y0)+t by
    monotonicity of f_d. In both cases check only n>L+delta_max>=L+t,
    and rule out the reflected small endpoint by n<=e/(k+1).
    """
    d=k-1;K=k**d;L=T(d);W=K//k;e=k*K+L+t;S=K+L+(0 if relax else t)
    assert 0<=t<=delta_max and e//(k+1)<K
    # n may be reflected to x=min(n,y); if y <= L+delta_max, contradict
    # the smallest-slice bound n<=floor(e/(k+1)).
    assert S-e//(k+1)>L+delta_max
    lo=L+delta_max+1
    hi=S//2
    pending=[(lo,hi)] if lo<=hi else []
    nodes=0
    while pending:
        a,b=pending.pop();nodes+=1
        h1=hull(d,a,b);h2=hull(d,S-b,S-a)
        xs=sorted(set(x for x,_ in h1)|set(S-x for x,_ in h2))
        vals=[evalh(h1,x)+evalh(h2,S-x) for x in xs]
        target=W+1-(t if relax else 0)
        if max(vals)<target:continue
        # Determine all integer portions where the two polygonal upper
        # envelopes can reach target. No floating-point computations.
        survivors=[]
        if a==b:
            raise AssertionError((k,t,delta_max,'actual surviving point',a,vals[0],target))
        for u,v,fu,fv in zip(xs,xs[1:],vals,vals[1:]):
            if fu<target and fv<target:continue
            aa,bb=u,v
            if fu<target:
                z=Fraction(u)+(target-fu)*(v-u)/(fv-fu)
                aa=-(-z.numerator//z.denominator)
            if fv<target:
                z=Fraction(u)+(fu-target)*(v-u)/(fu-fv)
                bb=z.numerator//z.denominator
            if aa<=bb:
                if survivors and aa<=survivors[-1][1]+1:
                    survivors[-1]=(survivors[-1][0],max(survivors[-1][1],bb))
                else:survivors.append((aa,bb))
        for aa,bb in survivors:
            if aa==a and bb==b:
                m=(a+b)//2
                pending.extend(((a,m),(m+1,b)))
            else:pending.append((aa,bb))
    return nodes


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('lo',type=int,nargs='?',default=3)
    ap.add_argument('hi',type=int,nargs='?',default=36)
    args=ap.parse_args()
    total=0
    for k in range(args.lo,args.hi+1):
        n=verify(k)
        total+=n
        print(f'EQUALITY PASS k={k}: nodes={n}',flush=True)
    for k in range(max(8,args.lo),args.hi+1):
        n=verify(k,k*k,3*k*k,relax=True)
        total+=n
        print(f'NEAR-MINIMUM PASS k={k}: nodes={n}',flush=True)
    print(f'PASS: all checks, {total} interval nodes')
