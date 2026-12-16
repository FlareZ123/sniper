#!/usr/bin/env python3
"""Exact DP versus two-root typed increasing-forest ODE; rational constants.

Run in the same directory as path_constant_certificate_agent114.py.
The enumeration checks and rational certificates are independent of floating
optimization. The real-variable proof is in path-rank-exact-agent114.md.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial, exp
from path_constant_certificate_agent114 import I, iv, logq, logi, entropy


def rank_dp(q, N):
    """Full weights W(a), before omitting one last factor per type."""
    row = {(0,) * q: 1}
    yield row
    for _ in range(N):
        nxt = defaultdict(int)
        for a, w in row.items():
            for t in range(q):
                b = list(a)
                b[t] += 1
                nxt[tuple(b)] += w * (2 + sum(a[max(0,t-1):t+2]))
        row = dict(nxt)
        yield row


def direct(q, n):
    out = defaultdict(int)
    partial = defaultdict(int)
    for word in product(range(q), repeat=n):
        a = [0] * q
        last = [1] * q
        w = h = 1
        for t in word:
            h *= last[t]
            a[t] += 1
            last[t] = 1 + sum(a[max(0,t-1):t+2])
            w *= last[t]
        assert h * __import__('math').prod(last) == w
        assert h <= w <= (n+1)**q * h
        out[tuple(a)] += w
        partial[tuple(a)] += h
    return out, partial


def forest_ode(x, N):
    """Integer EGF coefficients of T_i'=x_i exp(sum_near T_j), G=exp(2 sum T_i)."""
    q = len(x)
    t = [[0] * (N+1) for _ in x]
    h = [[1] + [0]*N for _ in x]
    g = [1] + [0]*N
    for n in range(N):
        for i in range(q):
            t[i][n+1] = x[i] * h[i][n]
        for i in range(q):
            h[i][n+1] = sum(comb(n,j)*h[i][n-j]*sum(t[k][j+1] for k in range(max(0,i-1),min(q,i+2))) for j in range(n+1))
        g[n+1] = sum(comb(n,j)*g[n-j]*2*sum(t[i][j+1] for i in range(q)) for j in range(n+1))
    return g


def exp_neg(x, n=120):
    """Rational interval for exp(-x), 0<=x<=1, alternating Taylor."""
    assert 0 <= x <= 1 and n % 2 == 0
    term = total = Q(1)
    for j in range(1,n+1):
        term *= -x/j
        total += term
    return I(total-term*x/(n+1),total)


def floorq(x): return x.numerator // x.denominator

def ceilq(x): return -floorq(-x)


def integral_q3(rho, step=Q(1,500), end=24):
    """Trapezoid bounds for R and M=int u e^-u/(1+rho*u)^2 du.

    f''>=0, integral f''=1+2rho; integral |(u f)''| <=3.
    Composite trapezoid error <=h^2/8 times integral |second derivative|.
    Tail bounds use f<=exp(-u). Fixed rational scale controls roundoff.
    """
    D=10**30
    e=exp_neg(step,40)
    elo,ehi=floorq(e.lo*D),ceilq(e.hi*D)
    lo=hi=D
    sums=[0,0,0,0]
    N=int(end/step)
    assert N*step==end
    for i in range(N+1):
        u=i*step
        w=1 if i in (0,N) else 2
        inv=(1+rho*u)**-2
        sums[0]+=w*floorq(lo*inv)
        sums[1]+=w*ceilq(hi*inv)
        sums[2]+=w*floorq(lo*inv*u)
        sums[3]+=w*ceilq(hi*inv*u)
        if i!=N:
            lo=lo*elo//D
            hi=(hi*ehi+D-1)//D
    half=step/(2*D)
    er=step**2*(1+2*rho)/8
    em=step**2*3/8
    R=I(sums[0]*half-er,sums[1]*half+er+Q(hi,D))
    M=I(sums[2]*half-em,sums[3]*half+em+(end+1)*Q(hi,D))
    return R,M


def const_q4(rho, p):
    E=exp_neg(rho)
    D=rho-1+E
    R=D/rho**2
    Theta=2-rho*(1-E)/D
    a=Theta/2; b=(1-Theta)/2
    # 3-window convolution of the four-type composition.
    u=[a,a+b,a+2*b,a+2*b,a+b,a]
    J=-logi(R)-Theta*logq(rho)
    L=3*logq(Q(3))+sum((v*(logq(x)-logi(v)) for x,v in zip(p,u)),iv(0))+J
    return L-2*logi(entropy(p)),Theta,J


def mixed_q3(rho,p):
    R,M=integral_q3(rho)
    b=M/R; a=(1-b)/2; Theta=1-b
    d=1+b
    J=-logi(R)-Theta*logq(rho)
    u=[a+b,iv(1),a+b]
    L=(1+d)*logq(Q(3))+sum((v*(logq(x)-logi(v)) for x,v in zip(p,u)),iv(0))+J
    gamma=L/d-logi(entropy(p))
    slope=logi(d)+gamma+(1-iv(1)/d)*logq(Q(27,4))
    return slope,d,gamma,J


def main():
    cases=0
    for q in range(2,6):
        rows=list(rank_dp(q,18))
        for n in range(0,7):
            brute,omitted=direct(q,n)
            assert rows[n]==brute
            for a,w in brute.items():
                assert omitted[a]<=w<=(n+1)**q*omitted[a]
            cases+=q**n
        for x in ([1]*q,list(range(1,q+1)),[3 if t%2 else 1 for t in range(q)]):
            g=forest_ode(x,18)
            for n,row in enumerate(rows):
                expected=sum(w*__import__('math').prod(xx**aa for xx,aa in zip(x,a)) for a,w in row.items())
                assert g[n]==expected
            if q==2:
                assert g==[factorial(n+1)*sum(x)**n for n in range(19)]
    print('PASS exact rank words:',cases,'; integer ODE coefficients q=2..5, n<=18, 3 fugacities')
    rho=Q(33,125)
    p=[Q(i,100000) for i in [445,11340,38215,38215,11340,445]]
    L,Theta,J=const_q4(rho,p)
    assert L.lo>logq(Q(13029,10000)).hi
    assert L.hi<logq(Q(1303,1000)).lo
    print('PASS q4 exact-profile lower constant > 1.3029; interval',exp(float(L.lo)),exp(float(L.hi)))
    rho=Q(2,3)
    p=[Q(i,1000) for i in [260,480,260]]
    slope,d,gamma,J=mixed_q3(rho,p)
    assert slope.lo>logq(Q(164,25)).hi
    assert slope.hi<logq(Q(657,100)).lo
    print('PASS q3 exact-profile initial slope > 6.56; interval',exp(float(slope.lo)),exp(float(slope.hi)))
    print('q3 mixed d interval',float(d.lo),float(d.hi),'gamma interval',exp(float(gamma.lo)),exp(float(gamma.hi)))

if __name__=='__main__': main()
