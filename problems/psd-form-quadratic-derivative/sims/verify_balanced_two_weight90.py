#!/usr/bin/env python3
"""Independent exact interpolation replay of the denominator-cleared signs.

No numerical LP, floating-point arithmetic, or third-party dependency.
Each function is polynomial of degree at most 10 (see proof).
"""
from fractions import Fraction as F


def values(m, high, r):
    n = 9-m
    x = F(1) if high else (n-1+r)/n
    B, T, W = m+n*x, m+n*x*r, m+n*x*r*r
    a = T + (B-8 if high else (B-8*x)*r)
    rho, sig = 16-B, 16*x-B
    s = sig if high else F(1)
    L, H = a-T+8-B, a-T+(8*x-B)*r
    v = r*(4+F(5,8)*r)
    C = rho*(6*a-2*T+4-B-n*x*v)-L*L
    E = s*((6*a-2*T)*r+(4*x-B)*r*r-m*v)-(H*H if high else 0)
    D = 4*(m-1)*(n-1)*r*(1+r)*rho*rho*s*s
    R = (15*W*a*D
         -m*(n-1)*r*(1+r)*s*s*(4*(m-1)*rho+C)**2
         -4*(m-1)*(n-1)*r*rho*rho*s*s*m*n*x*((1+r)**2+v)**2
         -n*(m-1)*(1+r)*rho*rho*(4*r*r*(n-1)*x*s+E)**2
         -4*(m-1)*(n-1)*r*(1+r)*s*s*m*L**3
         -4*(m-1)*(n-1)*r*(1+r)*rho*rho*n*x*H**3)
    return C,E,R,rho,sig


def interpolate(ys):
    """Power coefficients of p through samples p(0),...,p(k)."""
    diffs=list(ys); coeff=[F(0)]*len(ys); base=[F(1)]
    for k in range(len(ys)):
        for j,c in enumerate(base): coeff[j]+=c*diffs[0]
        diffs=[b-a for a,b in zip(diffs,diffs[1:])]
        nxt=[F(0)]*(len(base)+1)
        for j,c in enumerate(base):
            nxt[j]-=c*k/(k+1); nxt[j+1]+=c/(k+1)
        base=nxt
    return coeff


def main():
    count=0
    for m in range(2,8):
        for high in ([False] if m<=5 else [False,True]):
            lo=F(1,16) if high else F(0)
            hi=F(1) if high or m<=5 else F(1,8)
            samples=[]
            for u in range(11):
                r=(lo+hi*u)/(1+u)
                samples.append([(1+u)**10*p for p in values(m,high,r)])
            for j,ys in enumerate(zip(*samples)):
                coeff=interpolate(ys)
                assert min(coeff)>=0 and coeff[-1]>0
                assert not high or coeff[0]>0
                # Independent endpoint and an extra polynomial identity test.
                assert coeff[-1]==values(m,high,hi)[j]
                u=11; r=(lo+hi*u)/(1+u)
                assert sum(c*u**k for k,c in enumerate(coeff))==(1+u)**10*values(m,high,r)[j]
                count+=1
            print(f'm={m}, high={high}: five exact signs PASS')
    assert count==40
    print('PASS: 40 degree-10 homogeneous coefficient certificates')

if __name__=='__main__': main()
