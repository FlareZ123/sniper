#!/usr/bin/env python3
"""Exact necessary-window exclusion for Espinosa's corrected HA conjecture.

Uses the two-sided product bound in ha-two-sided-separation-agent123.md.
No floating point decision, no primality assumption for the low level.
Decimal Newton iteration only seeds an integer monotone search.
"""
from __future__ import annotations
import argparse
from collections import Counter, defaultdict
from decimal import Decimal, localcontext
from fractions import Fraction
from functools import lru_cache
from math import isqrt
from time import monotonic

TIERS = ((24, 26, 51), (50, 28, 110), (100, 29, 224))
# (lower endpoint 10^d, excluded maximum level K, certified lower bound U).


def ceildiv(a, b):
    return -(-a // b)


class LogIntervals:
    def __init__(self, bits):
        self.bits = bits
        self.S = 1 << bits
        self.log2 = self.atanh(1, 3, 0)
        self.table = {}

    def atanh(self, num, den, shift):
        """Integer intervals scaled by S for log((den+num)/(den-num)).
        shift=0: z<=1/3; otherwise z<=2^-shift, shift>=2.
        Tail <= z^(2N) <= 1/S for the indicated number of terms.
        """
        assert 0 <= 3*num <= den
        if shift:
            assert shift >= 2 and (num << shift) <= den
        if num == 0:
            return 0, 0
        N = ceildiv(self.bits, 2*shift if shift else 3)
        S = self.S
        zl, zh = S*num//den, ceildiv(S*num, den)
        z2l, z2h = zl*zl//S, ceildiv(zh*zh, S)
        pl, ph = zl, zh
        sl = sh = 0
        for i in range(N):
            d = 2*i+1
            sl += pl//d
            sh += ceildiv(ph, d)
            pl = pl*z2l//S
            ph = ceildiv(ph*z2h, S)
        return 2*sl, 2*sh+1

    @lru_cache(maxsize=16384)
    def log(self, p):
        assert p >= 1
        j = p.bit_length()-1
        q = 1 << j
        # 8-bit leading mantissa: remainder atanh argument <= 2^-9.
        m = 256*p//q
        assert 256 <= m < 512
        if m not in self.table:
            self.table[m] = self.atanh(m-256, m+256, 0)
        a, b = self.table[m]
        c, d = self.atanh(256*p-m*q, 256*p+m*q, 9)
        return a+c+j*self.log2[0], b+d+j*self.log2[1]

    def ratio(self, p, q):
        a, b = self.log(p)
        c, d = self.log(q)
        return a-d, b-c

    def threshold(self, p, k, power=None):
        a, b = self.log(p)
        power = p**(k+1) if power is None else power
        return power*a//(p-1), ceildiv(power*b,p-1)

    def log_upper(self, p):
        return p.bit_length()*self.log2[1]


def check_margin(A,d,K,u,M=0,missing=0):
    """Check (4-weight)U > sum log(1.34k)/k - 2 log(.79).
    M high levels >=K+1 are allowed, and missing is an excluded low level.
    Uses U>=u and monotonicity of (U+log(1.34k))/k for k>=1.
    """
    Llo,Lhi=A.log(10**d)
    logLhi=A.log(Lhi)[1]-A.bits*A.log2[0]
    assert Llo-logLhi > u*A.S
    levels=[(k,1) for k in range(1,K+1) if k!=missing]
    if M: levels.append((K+1,M))
    weight=sum((Fraction(m,k) for k,m in levels),Fraction(0))
    constant=sum((Fraction(m*A.ratio(67*k,50)[1],k*A.S)
                  for k,m in levels),Fraction(0))
    margin=(4-weight)*u-constant+Fraction(2*A.ratio(79,100)[0],A.S)
    assert weight<4 and margin>0,(d,K,u,M,missing,margin)
    return (100*margin.numerator)//margin.denominator


def nth_root(n,k):
    lo,hi=0,1<<ceildiv(n.bit_length(),k)
    while lo+1<hi:
        m=(lo+hi)//2
        if m**k<=n: lo=m
        else: hi=m
    assert lo**k<=n<(lo+1)**k
    return lo


def primes_to(n):
    if n<2: return
    s=bytearray(b'\x01')*(n+1)
    s[:2]=b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if s[p]: s[p*p:n+1:p]=b'\x00'*((n-p*p)//p+1)
    for p in range(2,n+1):
        if s[p]: yield p


def root_guess(t,k):
    """Non-evidentiary seed; all decisions use integer endpoint checks."""
    with localcontext() as ctx:
        ctx.prec=max(40,len(str(t))//k+25)
        target=Decimal(t)
        lt=target.ln()
        x=((lt-(lt/k).ln())/k).exp()
        for _ in range(12):
            lx=x.ln()
            f=x**(k+1)*lx/(x-1)
            slope=f/x*(k+1/lx-1/(x-1))
            y=x-(f-target)/slope
            if abs(y-x)<Decimal('0.000001'):
                x=y
                break
            x=y
        return max(2,int(x))


def nearby(A,a,b,k):
    """All integers p>=2 with T(p,k) possibly in [a,b].
    A proof of T(p-1)<a and then of T(last)>b makes completeness
    independent of seed accuracy and interval-predicate monotonicity.
    """
    a=max(2,a)
    if b<a: return
    S=A.S
    p=root_guess(a,k)
    local={}
    def v(q):
        if q not in local: local[q]=A.threshold(q,k)
        return local[q]
    for _ in range(4):
        if p>2 and v(p-1)[1]>=a*S:
            p-=1
        elif v(p)[1]<a*S:
            p+=1
        else: break
    else:
        lo,hi=1,nth_root(3*b,k)+2
        assert v(hi)[0]>b*S
        while lo+1<hi:
            m=(lo+hi)//2
            if v(m)[1]<a*S: lo=m
            else: hi=m
        p=hi
    assert p==2 or v(p-1)[1]<a*S
    while v(p)[0]<=b*S:
        if v(p)[1]>=a*S: yield p,v(p)
        p+=1
    assert v(p)[0]>b*S


def window(A,p,k,lo,hi,bounds=None):
    a,b=A.threshold(p,k) if bounds is None else bounds
    S=A.S
    # Every changed threshold T>n/2; hence n<2T. Use an upper log
    # bound at min(hi,ceil(2T_upper)). Both signs are included.
    upper=min(hi,ceildiv(2*b,S))
    if upper<lo: return None
    w=ceildiv(8*k*A.log_upper(upper),S)
    first=max(lo,a//S-w)
    last=min(hi,ceildiv(b,S)+w)
    return (first,last) if first<=last else None


def scan(lo,hi,d,K,u):
    assert lo>=10**d and lo<=hi
    A=LogIntervals(hi.bit_length()+128)
    S=A.S
    base_margin=check_margin(A,d,K,u)
    margin2=check_margin(A,d,K,u,8,2)
    margin3=check_margin(A,d,K,u,8,3)
    h=K+1
    pmax=nth_root(3*hi,h)
    high=[]
    levels=Counter()
    t0=monotonic()
    for p in primes_to(pmax):
        power=p**h
        k=h
        while power<=3*hi:
            v=A.threshold(p,k,power*p)
            if v[0]>2*hi*S: break
            i=window(A,p,k,lo,hi,v)
            if i is not None:
                high.append((*i,p,k))
                levels[k]+=1
            power*=p
            k+=1
    events=defaultdict(int)
    for a,b,p,k in high:
        events[a]+=1
        events[b+1]-=1
    live=mx=0
    for t,delta in sorted(events.items()):
        live+=delta
        assert live>=0
        mx=max(mx,live)
    assert live==0
    assert mx<=8,('too many overlapping high intervals',mx)
    print('high census',{'lo':lo,'hi':hi,'K':K,'pmax':pmax,
          'high_intervals':len(high),'max_high_overlap':mx,
          'margin_floor_hundredths':[base_margin,margin2,margin3],
          'seconds':round(monotonic()-t0,2)},flush=True)
    low2=low3=0
    survivors=[]
    def low_intersections(a,b,k):
        w=ceildiv(8*k*A.log_upper(b),S)
        for q,v in nearby(A,a-w,b+w,k):
            i=window(A,q,k,a,b,v)
            if i is not None: yield q,i
    for idx,(a,b,p,k) in enumerate(high):
        for q,(c,e) in low_intersections(a,b,2):
            low2+=1
            for r,(f,g) in low_intersections(c,e,3):
                low3+=1
                survivors.append((f,g,p,k,q,r))
        if idx and idx%10000==0:
            print('checked',idx,'of',len(high),'low2',low2,
                  'seconds',round(monotonic()-t0,2),flush=True)
    assert not survivors,('surviving windows',survivors[:20])
    print('PASS',{'lo':lo,'hi':hi,'K':K,'high_intervals':len(high),
          'max_high_overlap':mx,'level2_intersections':low2,
          'level2_and_3_intersections':low3,'seconds':round(monotonic()-t0,2)},flush=True)
    A.log.cache_clear()


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--hi-exponent',type=int,default=150)
    parser.add_argument('--lo-exponent',type=int,default=24)
    args=parser.parse_args()
    assert 24<=args.lo_exponent<=args.hi_exponent
    A=LogIntervals(256)
    for d,K,u in ((6,17,11),(12,22,24),*TIERS,(1000,30,2294)):
        print('effective cutoff',d,K,check_margin(A,d,K,u),flush=True)
    A.log.cache_clear()
    for i,(d,K,u) in enumerate(TIERS):
        next_d=TIERS[i+1][0] if i+1<len(TIERS) else args.hi_exponent
        lo=10**max(d,args.lo_exponent)
        hi=10**min(next_d,args.hi_exponent)
        if lo<=hi and d<=args.hi_exponent and next_d>=args.lo_exponent:
            scan(lo,hi,d,K,u)
    print('PASS: all tier windows excluded',flush=True)
