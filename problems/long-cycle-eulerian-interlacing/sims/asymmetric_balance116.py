#!/usr/bin/env python3
"""Exact enclosure of an asymmetric fixed-core differential construction.
The Decimal iteration proposes multiplicities.  The independent Fraction
certificate encloses the literal finite product without enumerating its
astronomically many factors; only the interval comparison is trusted.
"""
from decimal import Decimal as D, localcontext, ROUND_HALF_EVEN
from fractions import Fraction as F
from math import prod


def primitive(r, b):
    p = [0] * (r + 1)
    for i in range(1, r + 1):
        p[i] = b**i - sum(p[d] for d in range(1, i) if i % d == 0)
        assert p[i] % i == 0
    return p[r] // r


def necklace_pair(r,b):
    """For odd r, M_(2r)(b)=(M_r(b^2)-M_r(b))/2; gap=M_r(b)."""
    assert r % 2 == 1 and r >= 3 and b >= 2
    B = primitive(r,b)
    P = primitive(r,b*b)
    assert (P-B) % 2 == 0
    A = (P-B)//2
    assert A == primitive(2*r,b)
    assert A+B == primitive(2*r,-b)
    assert A>0 and B>0
    return A,B


def propose(T, targets):
    bs = sorted(targets)
    rs = {}
    for a in bs:
        r = 3
        while a**r < T*r:r += 2
        rs[a] = r
    assert len(set(rs.values())) == len(rs)
    ab = {(a,b):necklace_pair(rs[a],b) for a in bs for b in bs}
    # Solve the continuous approximation B*log(1+m/A)=target.
    # Its error is rigorously bounded below, independently of Decimal.
    with localcontext() as ctx:
        ctx.prec = len(str(T)) + 100
        m = {a: D(ab[a,a][0])*((D(T+targets[a])/D(ab[a,a][1])).exp()-1) for a in bs}
        def logk(a,b,ma):
            A,B=ab[a,b]
            return D(B)*(1+ma/D(A)).ln()
        for _ in range(200):
            nex={}
            for b in bs:
                R=D(T+targets[b])-sum(logk(a,b,m[a]) for a in bs if a!=b)
                A,B=ab[b,b]
                assert R>0
                nex[b]=D(A)*((R/D(B)).exp()-1)
            m=nex
            err=max(abs(sum(logk(a,b,m[a]) for a in bs)-D(T+targets[b])) for b in bs)
            if err < D('1e-30'):break
        else: raise RuntimeError('iteration did not converge')
        m={a:int(m[a].to_integral_value(rounding=ROUND_HALF_EVEN)) for a in bs}
    return rs,m,ab


def series(z,N):
    """Exact lower and upper enclosure of log((1+z)/(1-z))."""
    assert 0<=z<=F(1,3)
    z2=z*z
    cur=z
    low=F(0)
    for i in range(N):
        low += 2*cur/(2*i+1)
        cur *= z2
    upper=low+2*cur/((2*N+1)*(1-z2))
    return low,upper


def log_interval(x,N):
    assert x>=1
    k=max(0,x.numerator.bit_length()-x.denominator.bit_length())
    while x < (1<<k):k-=1
    while x >= (1<<(k+1)):k+=1
    y=x/(1<<k)
    z=(y-1)/(y+1)
    l,u=series(z,N)
    l2,u2=series(F(1,3),N)
    return l+k*l2,u+k*u2


def K_interval(A,B,m):
    """Literal K=sum_{i=0}^{m-1} log(1+B/(A+i)), m>=0.
    Integrals of 1/(A+x) and 1/(A+x)^2 yield the uniform envelope:
       B*log(1+m/A) - (B^2/2)*(1/A+1/A^2) <= K
       K <= B*log(1+m/A)+B/A.
    All arithmetic here is exact rational.
    """
    assert A>0 and B>0 and m>=0
    # Extra terms account for the logarithmic range reduction as well.
    N=B.bit_length()+16
    lo,hi=log_interval(F(A+m,A),N)
    lo=B*lo-F(B*B,2)*(F(1,A)+F(1,A*A))
    hi=B*hi+F(B,A)
    return max(F(0),lo),hi


def verify(T, targets, rs, ms, ab):
    result={}
    for b in sorted(targets):
        I=[K_interval(*ab[a,b],ms[a]) for a in sorted(targets)]
        lo=sum(x[0] for x in I)-T
        hi=sum(x[1] for x in I)-T
        # All three alphabet levels have absolute error < 1/10.
        assert lo>targets[b]-F(1,10) and hi<targets[b]+F(1,10)
        result[b]=lo,hi
        print(f'alphabet {b}: K(b)-T in [{float(lo):.12f}, {float(hi):.12f}]')
    bs=sorted(targets)
    for a,b in zip(bs,bs[1:]):
        lo=result[a][0]-result[b][1]
        hi=result[a][1]-result[b][0]
        d=targets[a]-targets[b]
        assert lo>d-F(1,5) and hi<d+F(1,5)
        print(f'difference at {a}: [{float(lo):.12f}, {float(hi):.12f}] target={d}')


def main():
    T=2**120
    targets={2:0,3:-1,4:0}
    rs,ms,ab=propose(T,targets)
    print('T =',T)
    print('exact core (cycle length : multiplicity):')
    for a in sorted(rs):print(2*rs[a],':',ms[a])
    verify(T,targets,rs,ms,ab)
    print('PASS exact asymmetric differential enclosure')
    # Finite repeated-two boundary checks. Not a substitute for the
    # asymptotic all-core proof, which is analytic.
    def compare(m,q):
        def numer(v): return prod(v*v+v+2*i for i in range(m))
        lhs=numer(q+1)*q**(2*m-1)
        rhs=numer(q)*(q+1)**(2*m-1)
        return (lhs>rhs)-(lhs<rhs)
    for m in list(range(3,101))+[200,500,1000]:
        assert compare(m,2*m-3)<0 and compare(m,2*m-2)>0
    assert F(3,2)*(-2+F(1,2))+F(31,12)==F(1,3)>0
    assert F(3,2)*(-3+F(1,2))+F(31,12)==-F(7,6)<0
    assert F(2,3)/F(9,2)==F(4,27)
    print('PASS 101 repeated-transposition boundary pairs and scalar shifts')

if __name__=='__main__':main()
