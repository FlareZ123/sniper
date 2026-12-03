#!/usr/bin/env python3
"""Exact rational certificate for sharp codimension two at 9 <= n <= 15.
No solver or floating point. See the accompanying manuscript for the reductions.
"""
from fractions import Fraction as F
from math import comb
from collections import defaultdict
from itertools import product


def partitions(n, k=1):
    if n == 0:
        yield ()
    else:
        for i in range(k, n+1):
            for p in partitions(n-i, i):
                yield (i,) + p


def patterns(n):
    # Each part is a star's order. b disjoint twin pairs.
    for b in range(n//2+1):
        for p in partitions(n-2*b):
            yield tuple(v-1 for v in p), b


def mul(H, d):
    a = defaultdict(F)
    for (i,j), v in H.items():
        for (k,l), w in d.items():
            a[i+k,j+l] += v*w
    return a


def enum(a,b,y):
    H = {(0,0): F(1)}
    for l in a:
        d = {(0,0): F(1)}
        d.update({(1,r): comb(l,r)*y**(r+1) for r in range(l+1)})
        H = mul(H,d)
    for _ in range(b):
        H = mul(H,{(0,0): F(1), (0,2): y*y})
    return H


def delta(s,y,r=2):
    # Missing sets of rank >= r, all small ones covered by cylinders.
    # Remaining sets have rank >= r+1. For r=2 this is the pair rule;
    # for r=1 it is the singleton rule in the fixed-present-sink fiber.
    q = y/(1+y); sig = s*q
    if s <= r:
        return r-sig  # if s<r the missing family is empty
    W = sum(comb(s-1,k)*y**k for k in range(r,s))
    N = sum(comb(s-1,k)*y**k*k for k in range(r,s))
    return min(r+1-sig, N/W-sig)


def allowed(a,b,y):
    # Lower dependency family: all star/twin-allowed sets.
    # W1 and W2 are maximum weights of supersets of a closed singleton/pair.
    W = (1+y*y)**b
    for l in a:
        W *= 1+y*(1+y)**l
    sinks = [y*(1+y)**l/(1+y*(1+y)**l) for l in a]
    pairs = [s*t for i,s in enumerate(sinks) for t in sinks[i+1:]]
    pairs += [sinks[i]*y/(1+y) for i,l in enumerate(a) if l]
    if b: pairs.append(y*y/(1+y*y))
    return W, W*max(sinks,default=F(0)), W*max(pairs,default=F(0))


def max3(n):
    y = F(3,n-3); q = F(3,n); cnt=0
    assert y**3*(1+y)**(n-4) <= 1  # any closure >=4 directly suffices
    for s in range(n+1):
        for a,b in patterns(s):
            W0,W1,W2 = allowed(a,b,y)
            L0 = 1+len(a)*y+(sum(a)+b)*y*y
            for c1 in range(n-s+1):
                for c2 in range((n-s-c1)//2+1):
                    for c3 in range((n-s-c1-2*c2)//3+1):
                        m=c1+2*c2+3*c3
                        if not m or (c1 and s<2) or (c2 and not a): continue
                        rho=m*q; B=F(0)
                        for i,j,k in product(range(c1+1),range(c2+1),range(c3+1)):
                            r=i+2*j+3*k
                            if r<=rho: continue
                            w=W2 if i else (W1 if j else W0)
                            B += comb(c1,i)*comb(c2,j)*comb(c3,k)*y**r*(r-rho)*w
                        N=sum(max(F(0),rho-g)*c*y**3 for g,c in [(1,c1),(2,c2),(3,c3)])
                        assert B <= rho*L0+N, (n,a,b,c1,c2,c3)
                        cnt+=1
    return cnt


def corners(a,b):
    return {(tuple(sorted(x for x in c if x>=0)),t)
            for c in product(*[range(-1,l+1) for l in a]) for t in range(b+1)
            if sum(x for x in c if x>=0)+2*t}


def constraints(n,a,b):
    y=F(3,n-3);q=F(3,n);s=len(a);m=sum(a)+2*b
    H=enum(a,b,y);rho=m*q;sig=s*q
    W=(1+y)**s;L0=1+s*y
    B=sum(max(F(0),j-rho)*v for (i,j),v in H.items())
    E=sum(max(F(0),i-sig)*v for (i,j),v in H.items() if j)
    BM=B-max(F(0),rho-1)*sum(a)*y*y-max(F(0),rho-2)*b*y*y
    ES=E-max(F(0),sig-1)*sum(a)*y*y-sig*b*y*y
    if s<2: return [(BM-rho*W,ES)]
    d=delta(s,y); assert d>=0
    return [(BM-rho*L0,ES-d*(W-L0)),(BM-rho*W,ES)]


def cert(n,a,b):
    lo=F(0);hi=None
    for c,t in corners(a,b):
        for x,y in constraints(n,c,t):
            # Need x + lambda*y <= 0.
            if y==0:
                if x>0: return None
            elif y>0:
                up=-x/y
                if hi is None or up<hi: hi=up
            else:
                lo=max(lo,x/(-y))
            if hi is not None and hi<lo: return None
    return lo


def special(n,L,T,alpha,beta):
    y=F(3,n-3);q=F(3,n);eta=alpha/beta;cnt=0
    # No active leaf: rank shadows in the two fixed-sink missing fibers.
    for t in range(1,T+1):
        assert delta(t,y,1)+eta*(1-q)>=0
        assert t<2 or delta(t,y,2)-eta*q>=0
        cnt+=1
    # Active sink and at least one active leaf.
    for l in range(1,L+1):
        for t in range(T+1):
            r=l*q;s=t*q;d=delta(t,y,2);W=(1+y)**t;Wmin=1+t*y
            lo=-(r+alpha*q)*Wmin-beta*d*(W-Wmin) if t>=2 else -(r+alpha*q)*W
            hi=-(r+alpha*q)*W
            u=F(0)
            for i,j in product(range(l+1),range(t+1)):
                coeff=i-r+beta*(j-s)+alpha*(1-q)
                term=coeff if j==0 and i<=1 else max(F(0),coeff)
                u+=comb(l,i)*comb(t,j)*y**(i+j+1)*term
            assert max(lo,hi)+u<=0, (n,l,t,alpha,beta)
            cnt+=1
    return cnt


def max2(n):
    specials={(9,2,6):(F(1,20),F(3,10)),(9,4,4):(F(0),F(1,5)),(10,2,7):(F(3,100),F(9,50))}
    cnt=0;bad=[];nc=0
    for a,b in patterns(n):
        if not sum(a)+2*b: continue
        cnt+=1
        v=cert(n,a,b)
        if v is not None: continue
        nonzero=[l for l in a if l]
        assert b==0 and len(nonzero)==1, (n,a,b)
        L=nonzero[0];T=len(a)-1
        assert (n,L,T) in specials
        nc+=special(n,L,T,*specials[(n,L,T)])
        bad.append((L,T))
    return cnt,bad,nc


if __name__=='__main__':
    for n in range(9,16):
        c3=max3(n); c2,bad,nc=max2(n)
        print(n,c3,c2,bad,nc,flush=True)
    print('PASS: all exact rational finite certificates')
