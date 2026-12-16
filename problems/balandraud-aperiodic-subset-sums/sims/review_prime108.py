#!/usr/bin/env python3
"""Independent exact coverage of the arithmetic in A113's prime-exponent proof.

Uses integer/Fraction arithmetic only. Reconstructs parameter domains from
necessary inequalities rather than importing either author certificate.
"""
from fractions import Fraction
from math import isqrt, comb
from functools import lru_cache


def need(m):
    return (m*m+2*m+3)//4 + 1


def grow(n):
    return (n//2)*((n+1)//2)


def tri_bound(p,t):
    if t<p:
        return 1+t*(t+1)//2
    if t<=p+1:
        return (p*p+1)//2
    return min(t*(t+1)//2,(p**3+1)//2)


def layer_bound(p,c):
    # Compute individual layer sizes, rather than evaluating the author's formula.
    return 1+sum(tri_bound(p,(c+i)//(p-2))-1 for i in range(p-2))


def eligible(p,a):
    b=max((p+1)//2,need(a))
    return 1<=a and b<p and 2**a>p//2


def exp_lower(x,k):
    ans=term=Fraction(1)
    for i in range(1,k+1):
        term*=x/i
        ans+=term
    return ans


def ceiling_log2(n,d):
    assert n>=d>0
    k=0
    while d<n:
        d*=2
        k+=1
    return k


def scalar_checks():
    assert exp_lower(Fraction(81,25),15)>25
    assert exp_lower(Fraction(7,10),3)>2
    t=Fraction(269,50)
    assert t*t<29
    assert Fraction(784,625)*t*t/(1+Fraction(104,75)*t)-Fraction(7,5)/t>4
    assert Fraction(784,625)*16/(1+Fraction(8,5)*2)-Fraction(7,80)>4
    # 3.14^2>9.8, so the elementary classical pi>3.14 suffices.
    assert Fraction(314,100)**2>Fraction(49,5)
    total_s=total_d=0
    min_slack=None
    for p,s,m0 in ((13,360,540),(17,412,980),(19,435,1250),(23,479,1900)):
        assert s*s<=10000*p and m0*m0<p**5
        assert exp_lower(Fraction(49*(s-100)*m0,10*s*p*p),40)>Fraction((m0+2)**2,4)
        n=0
        for m in range(2*p-1,m0):
            for a in range(1,p):
                if not eligible(p,a):
                    continue
                b=max((p+1)//2,need(a))
                assert a*a+2*a+5<=4*p
                assert m>a
                slack=b*layer_bound(p,m-a)-need(m)
                assert slack>=0,(p,m,a,slack)
                min_slack=slack if min_slack is None else min(min_slack,slack)
                n+=1
        print('sparse',p,n)
        total_s+=n
        for d in (3,4):
            M=p**d
            count=0
            directions=(p**(d-1)-1)//(p-1)
            for m in range(1,2*p*p+1):
                if m*m>=4*M or 2*need(m)<=M+1:
                    continue
                # The actual Fourier cutoff additionally gives m<m0; testing all
                # m with m^2<4M is deliberately stronger.
                D=min(M-1,need(m)-1)
                energy=min(Fraction(p*p*ceiling_log2(M-1,1),7),
                           Fraction(p*p*ceiling_log2((M-1)*D,M-D),14))
                radius=5*energy/m
                u=-(-radius.numerator//radius.denominator)
                W=sum(max(0,u-min(r,p-r)**2)**2 for r in range(p))
                V=m*u-energy
                assert V>0 and V*V>W*(m+4*(p-2)*directions),(p,d,m)
                assert m>=2*p-1 and p*layer_bound(p,m-(2*p-1))>=need(m),(p,d,m)
                count+=1
            print('dense',p,d,count)
            total_d+=count
    print('all-prime arithmetic:',total_s,total_d,'minimum sparse slack',min_slack)
    # Pair count and greedy extraction cost are finite local inequalities; their
    # arbitrary-n algebraic proofs are supplied in the review, not inferred here.
    for n in range(1,1000):
        assert comb(n,2)<=2*grow(n)
        assert n-2*grow(n)<=1
        if n>=2:
            assert n<=2*grow(n)
    return total_s,total_d


def base_cases(p,planar):
    r=0
    while (r+1)*(r+2)<=p-1:
        r+=1
    for m in range(2*(p-r)+1,2*p-(2 if planar else 1)):
        for a in range(1,p):
            if eligible(p,a):
                assert m>=a
                yield m,a,max((p+1)//2,need(a)),m-a


def occupancy_vectors(k,p):
    # Generate histograms of all sizes, including repeated bins, via a separate
    # ascending-size recursion.  Every occupied nonzero quotient class lies
    # in 1..p and there are at most p-1 such classes.
    def rec(size,remaining,slots):
        if remaining==0:
            yield ()
        elif size<=p and slots>0 and size<=remaining<=p*slots:
            for count in range(min(slots,remaining//size)+1):
                for tail in rec(size+1,remaining-size*count,slots-count):
                    yield (size,)*count+tail
    yield from rec(1,k,p-1)


def best_allocation(p,b,ns,target):
    # Independent DP. Each state stores residual layer counts and the maximum
    # growth on the filled line attainable with those counts. The cap b+growth
    # can be saturated at p, so dominated growth states can be discarded.
    states={(0,)*max(ns,default=0):0}
    for n in ns:
        nxt={}
        for hist,g in states.items():
            for y in range(n+1):
                new=tuple(v+(j<y) for j,v in enumerate(hist))
                growth=min(p-b,g+grow(n-y))
                if growth>nxt.get(new,-1):
                    nxt[new]=growth
        states=nxt
    for hist,growth in states.items():
        q=min(p,1+sum(need(v)-1 for v in hist))
        if (b+growth)*q>=target:
            return True
    return False


def base_checks():
    rank=medium=small=0
    for p in range(5,64,2):
        for m,a,b,k in base_cases(p,False):
            # Number of independent pairs constrained by projective line capacity.
            q=min(k//2,max(0,k-(p-2)))
            assert b*min(2*p,k+1+q)>=need(m)
            rank+=1
    for p in range(17,144,2):
        for m,a,b,k in base_cases(p,True):
            if b*min(p,k+1)>=need(m):
                continue
            D=p-b
            C=(need(m)+p-1)//p
            assert k-p+1>=D
            h=2
            while grow(h)<D:
                h+=1
            assert k-h+1>=C
            medium+=1
            for n in range(2,h):
                if n*(p-1)<k:
                    continue
                y=k-n-2*(D-grow(n))
                assert y>=0
                q=1+sum(need((y+i)//n)-1 for i in range(n))
                assert q>=C
                small+=1
    print('base rank, medium, small-bin:',rank,medium,small)
    counts=[]
    for p in (7,11,13):
        count=0
        for m,a,b,k in base_cases(p,True):
            if b*min(p,k+1)>=need(m):
                continue
            for ns in occupancy_vectors(k,p):
                count+=1
                assert sum(ns)==k and len(ns)<=p-1 and max(ns)<=p
                assert best_allocation(p,b,ns,need(m)),(p,m,a,ns)
        counts.append(count)
        print('base exact occupancy histograms',p,count)
    return rank,medium,small,tuple(counts)


if __name__=='__main__':
    print('PASS',scalar_checks(),base_checks())
