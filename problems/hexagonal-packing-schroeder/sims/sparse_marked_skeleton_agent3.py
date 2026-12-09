#!/usr/bin/env python3
"""Exact small forest and sparse-boundary coefficient replay."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, exp, factorial, log1p, sqrt


def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0


@lru_cache(None)
def forests(m):
    if m == 0:
        return ((),)
    return tuple((children,)+rest for s in range(1,m+1)
                 for children in forests(s-1) for rest in forests(m-s))


def depths(f,d=1):
    for t in f:
        yield d, not t
        yield from depths(t,d+1)


def core(f):
    return tuple(core(t) for t in f if t)


def core_leaves(c):
    return sum(1 if not t else core_leaves(t) for t in c)


def proper(f):
    def binary(t):
        return len(t)<=2 and all(binary(u) for u in t)
    return len(f)==1 and binary(f[0])


def R(m,l,t):
    if t<0: return Q(1)
    if t>m-l: return Q(0)
    return Q(C(m-t,l)*C(m+t,l-1),C(m,l)*C(m,l-1))


def W(m,l,s,b):
    r=m-s+b; p=2*s-2*b+1
    if r<=0 or s>m or b>s: return Q(0)
    return Q(C(r,l)*(p*C(r+p-1,l-b-1)+b*C(r+p,l-b)),r)


def w_ratio(m,l,s,b):
    assert l>b and m-s+1>=l and s>=b
    a=m-s+1; N=m+s-1; K=l-2
    out=Q(a,m-s+b)*Q(2*s-2*b+1,2*s-1)
    for j in range(1,b): out*=Q(a+j,a+j-l)
    for j in range(b-1): out*=Q(K-j,N-j)
    rb=Q(b*(m+s-b+1),(2*s-2*b+1)*(l-b))
    r1=Q(m+s,(2*s-1)*(l-1))
    return out*(1+rb)/(1+r1)


def main():
    forest_count=tail_count=core_count=proper_count=ratio_count=0
    for m in range(1,10):
        hist=defaultdict(Counter); shapes=defaultdict(Counter); pr=Counter(); nn=Counter()
        for f in forests(m):
            ds=list(depths(f)); l=sum(b for _,b in ds); nn[l]+=1
            for d,_ in ds: hist[l][d]+=1
            shapes[l][core(f)]+=1
            pr[l]+=proper(f)
            forest_count+=1
        for l in range(1,m+1):
            r=m-l; N=Q(C(m,l)*C(m,l-1),m)
            assert nn[l]==N
            for t in range(r+2):
                observed=Q(sum(v for d,v in hist[l].items() if d>t),m*nn[l])
                assert observed==R(m,l,t)
                if t<=r: assert R(m,l,t)-R(m,l,t+1)==W(m,l,t+1,1)/(m*N)
                tail_count+=1
            cat=Q(C(2*l-2,l-1),l)
            assert pr[l]==cat*C(m-1,2*l-2)
            proper_count+=1
            for c,a in shapes[l].items():
                b=core_leaves(c)
                assert a==C(l-b+2*r,2*r)
                core_count+=1
            assert nn[l]==sum(C(l-core_leaves(c)+2*r,2*r) for c in forests(r))
    for m in range(3,30):
        for l in range(3,m+1):
            for b in range(2,min(l-1,4)+1):
                for s in range(b,m-l+2):
                    if W(m,l,s,1):
                        assert W(m,l,s,b)/W(m,l,s,1)==w_ratio(m,l,s,b)
                        ratio_count+=1
    print(dict(forests=forest_count,depth_tails=tail_count,proper_count=proper_count,core_counts=core_count,weight_ratios=ratio_count))
    # Exact normalization of both endpoint limiting marked-tree laws.
    for r in range(11):
        for k in range(1,9):
            total=Q(0)
            for s in range(k,r+k+1):
                mass=Q((2*s-k+1)*factorial(r)*factorial(r+1),factorial(r-s+k)*factorial(r+s+1))
                total+=mass*Q(factorial(k)*C(s,k)*C(s,k-1),s)
            assert total==1
    def mul(a,b):
        out=[Q(0)]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b): out[i+j]+=x*y
        return out
    for L in range(1,11):
        for k in range(1,9):
            total=Q(0)
            for b in range(1,min(L,k)+1):
                poly=[Q((-1)**i*C(L-1,i)) for i in range(L)]
                if b<L:
                    poly=mul(poly,[Q(C(L-b-1,i)) for i in range(L-b)])
                    poly=mul(poly,[b,2*(L-b)+b])
                    poly=[x*Q(factorial(L-1),factorial(L-b)) for x in poly]
                else:
                    poly=[x*factorial(L) for x in poly]
                e=k+b-1
                integral=sum(c/Q(e+i) for i,c in enumerate(poly))
                total+=integral*Q(factorial(k),factorial(b)*factorial(b-1)*factorial(k-b))
            assert total==1
    print('168 endpoint normalization checks passed (88 fixed nonleaf, 80 fixed leaf).')
    # Deterministic diagnostics for diverging regimes.
    for m,l in [(100000,100),(100000,99900),(100000,50000),(1000000,20)]:
        r=m-l; h=sqrt(m*r/l); a=l/r
        errs=[]
        for x in (.5,1,2):
            s=round(x*h); t=s-1
            logR=sum(log1p(-(m+l+(2*l-1)*i)/((m-i)*(r+i+2))) for i in range(t))
            delta=(m+l+(2*l-1)*t)/((m-t)*(r+t+2))
            local=h*exp(logR)*delta
            errs.append((x,round(local/(2*x*exp(-x*x)),6),round(float(w_ratio(m,l,s,3))/a**2,6)))
        print(m,l,round(h,6),errs)

if __name__=='__main__': main()
