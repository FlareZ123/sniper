#!/usr/bin/env python3
"""Independent exact HAMP 4.3 audit and near-fair threshold theorem.
Input: A145's full anchored rows n=2..36, low four rows n=37..47.
Uses a closed Fibonacci count after deleting forced endpoints/neighbors,
not the source's forward two-state recursion. All bounds are rational.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from pathlib import Path
import sys

fib = [0, 1]
for _ in range(210):
    fib.append(fib[-1] + fib[-2])


def absence(n, d, anchored=False):
    q, rem = divmod(n, d)
    count = fib[q+3]**rem * fib[q+2]**(d-rem)
    if anchored:
        last = (n-1) % d
        L = q + (rem > 0)
        if last == 0:
            count = count // fib[L+2] * fib[L-2]
        else:
            R = q + (last < rem)
            count = count // (fib[L+2]*fib[R+2]) * fib[L]*fib[R]
    return Q(count, 2**(n-2*anchored))


def tail(n, m, anchored=False):
    return sum((absence(n,d,anchored) for d in range(1,n-m)), Q(0))


def signed_missing(n, mask):
    if mask == 0:
        return 2*n-1
    return 2*sum(not(mask & (mask >> d)) for d in range(1,n))

# Literal set enumeration validates the closed formula on small inputs.
for n in range(2, 11):
    for d in range(1,n):
        for a in (False, True):
            good = sum(not(s & (s >> d)) for s in range(1<<n)
                       if not a or (s&1 and s&(1<<(n-1))))
            assert absence(n,d,a) == Q(good,2**(n-2*a))

rows = {}
for line in Path(sys.argv[1]).read_text().splitlines():
    n,*v = map(int,line.split())
    assert n not in rows and len(v) == (n-1 if n<=36 else 4)
    assert all(c>=0 for c in v)
    assert (sum(v)==2**(n-2) if n<=36 else sum(v)<=2**(n-2))
    rows[n]=v
assert sorted(rows)==list(range(2,48))


def full(n,k):
    if k==n-1:
        return n
    return sum((t+1)*rows[n-t][k-t] for t in range(k+1))

# Source Table 1 and strict limits, transcribed from arXiv:2001.08931v1.
g0,g1,g2=[Q(x,2**44) for x in (8592305829704,4442759682300,2367846591103)]
lower=[Q(x,100000) for x in (12165,18434,18713,15728,11801,8188,5355,3334,1981,1115,580)]
upper=[Q(x,100000) for x in (12255,18614,18959,16019,12119,8523,5700,3685,2335,1471,937)]
other=max(max(upper[4:]),1-sum(lower))
assert other==Q(12119,100000)
lim_gap=Q(2895,100000)
assert lower[2]-upper[0]>lim_gap and lower[2]-other>lim_gap
r,s=Q(5,6),Q(3,4)


def coupling(n):
    m=n//2
    return tail(n,m)+4*s**(m+1)


def harris(x,y,z):
    return g2/4-g0/16-(g0+g1+g2)*x/4-(g0+g1)*y/4-3*g0*z/16

margins={}
for n in range(15,37):
    counts=[full(n,k) for k in range(n)]
    assert sum(counts)+1==2**n
    margins[n]=Q(counts[2]-max([1]+counts[:2]+counts[3:]),2**n)
for n in range(37,48):
    c=[full(n,k) for k in range(4)]
    margins[n]=min(Q(c[2]-max(c[0],c[1],c[3],1),2**n),
                   Q(c[2],2**n)-other-coupling(n))
for n in range(48,202):
    d=harris(*(tail(n-i,23,True) for i in range(3)))
    E=coupling(n)
    margins[n]=min(d,lim_gap-2*E,lower[2]-E-Q(1,2**n))
assert all(x>0 for x in margins.values())
assert r*r>=r/2+Q(1,4) and r>=s and Q(202,200)*r<1
A=s**22+804*r**100
E=201*r**100+4*s**101
uniform=min(harris(A,A,A),lim_gap-2*E,lower[2]-E-Q(1,2**202))
assert uniform>0
print('Fair minimum margin:', min((v,n) for n,v in margins.items()))
print('Fair uniform n>=202 margin lower bound:',float(uniform))

# Near-fair probability coupling. At finite n a rival gap changes by <=2n delta.
delta=Q(9,10**7)
assert all(v>2*n*delta for n,v in margins.items())
print('Minimum certified radius at n<=201:', min((v/(2*n),n) for n,v in margins.items()))
# At n>=202 the 96-bit fringe on each side is disjoint. A tail difference with
# t=n-d>=97 has a matching of at least ceil(t/2) disjoint edges. For p>=.49,
# q=1-p^2<=.7599, each model's tail error <=2*q^49/(1-q).
q=Q(7599,10000)
assert Q(1,2)-delta>=Q(49,100)
change=2*(192*delta+4*q**49/(1-q))
assert uniform>change
print('Uniform gap change at radius 9e-7:',float(change))

# Exact near-half phase transition: n=11,12,14 were ties at p=1/2.
# Group by size and verify the positive quotient of the odds polynomial.
expected={11:(5,[96,108,56,16,2]),12:(5,[68,213,163,72,18,2]),
          14:(6,[372,716,608,324,110,22,2])}
for n in range(10,15):
    hist=defaultdict(Counter)
    for mask in range(1<<n):
        hist[signed_missing(n,mask)][mask.bit_count()]+=1
    fair={k:sum(v.values()) for k,v in hist.items()}
    for k in range(n):
        assert fair[2*k]==full(n,k)
    if n==10:
        assert Q(fair[2]-fair[4],2**n)>2*n*delta
    elif n==13:
        assert Q(fair[4]-max(v for k,v in fair.items() if k!=4),2**n)>2*n*delta
    else:
        assert fair[4]==fair[2]
        assert Q(fair[4]-max(v for k,v in fair.items() if k not in (2,4)),2**n)>2*n*delta
        coeff=[hist[4][j]-hist[2][j] for j in range(n+1)]
        start,b=expected[n]
        recon=[0]*(n+1)
        for i,v in enumerate(b,start):
            assert v>0
            recon[i]+=v
            recon[i+1]-=v
        assert recon==coeff
        print('Tie polynomial n=',n,'x^',start,'(1-x)*',b)
print('PASS: independent fair certificate, and near-half threshold 11 below half, 15 at/above half.')
