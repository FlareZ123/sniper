"""Exact two-denominator harmonic rounding and unrestricted AM-HM obstruction."""
from fractions import Fraction
from math import gcd
from bisect import bisect_right
from collections import defaultdict


def factor(n):
    out = []
    p = 2
    while p*p <= n:
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            out.append((p,e))
        p = 3 if p == 2 else p+2
    if n > 1:
        out.append((n,1))
    return out


def divisors(factors):
    ds = [1]
    for p,e in factors:
        ds = [d*p**j for d in ds for j in range(e+1)]
    return ds


def pair_opt(m,n,r,D):
    """Maximize (min denominator, -max denominator), gcd(r,m*n*D)=1."""
    M = m*n*D*D
    assert gcd(M,r) == 1
    a,b = [],[]
    na=nb=1
    for p,e in sorted(factor(M),key=lambda x:-x[1]):
        if na <= nb:
            a.append((p,e)); na*=e+1
        else:
            b.append((p,e)); nb*=e+1
    B=defaultdict(list)
    for d in divisors(b):
        B[d%r].append(d)
    for v in B.values():
        v.sort()
    target=n*D
    best=None
    for u in divisors(a):
        V=B[(-m*D*pow(u,-1,r))%r]
        idx=bisect_right(V,target//u)
        for j in (idx-1,idx):
            if not 0<=j<len(V):
                continue
            d=u*V[j]; e=M//d
            assert d*e==M and (d+m*D)%r==0 and (e+n*D)%r==0
            x=(d+m*D)//r; y=(e+n*D)//r
            assert Fraction(m,x)+Fraction(n,y)==Fraction(r,D)
            z=(min(x,y),-max(x,y),m,x,n,y)
            if best is None or z>best:
                best=z
    return best


def optimize(t,r,D):
    return max(z for m in range(1,t//2+1)
               if (z:=pair_opt(m,t-m,r,D)) is not None)


def amhm_cap(t,r,D):
    """Upper bound on the minimum for ANY t-term representation."""
    H=Fraction(t*D,r); S=t*H
    s=-(-S.numerator//S.denominator)-S
    def necessary(x):
        h=H-x
        return t*(t-1)*h*h>=s*(H-t*h)
    lo=0; hi=int(H)
    while lo<hi:
        m=(lo+hi+1)//2
        if necessary(m):
            lo=m
        else:
            hi=m-1
    return lo


def small_test():
    total=0
    for t in range(2,8):
        for D in range(2,24):
            for r in range(2,13):
                if gcd(r,D)!=1:
                    continue
                for m in range(1,t):
                    n=t-m; M=m*n*D*D
                    if gcd(r,M)!=1:
                        continue
                    brute=[]
                    for d in divisors(factor(M)):
                        e=M//d
                        if (d+m*D)%r or (e+n*D)%r:
                            continue
                        x=(d+m*D)//r; y=(e+n*D)//r
                        brute.append((min(x,y),-max(x,y),m,x,n,y))
                    got=pair_opt(m,n,r,D)
                    want=max(brute,default=None)
                    assert got==want,(t,r,D,m,got,want)
                    if got:
                        assert got[0]<=amhm_cap(t,r,D)
                    total+=1
    print('small exhaustive pair checks:',total,'PASS')


if __name__=='__main__':
    small_test()
    rows=[(14,131,58075341924600,39,6206513413100,6206525001346),
          (15,131,58075341924600,39,6649652324700,6649848184715),
          (14,227,381637961218800,40,23537067132240,23537142807259)]
    for t,r,D,b,want,cap in rows:
        best=optimize(t,r,D)
        U=amhm_cap(t,r,D)
        assert (best[0],U)==(want,cap)
        print(t,r,D,b,best,'Xcap=',U,'k bounds=',best[0]//b,U//b,
              'delta=',t-Fraction(best[0]*r,D),'PASS')
