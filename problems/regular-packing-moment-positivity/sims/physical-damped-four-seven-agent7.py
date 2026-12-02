#!/usr/bin/env python3
"""Exact Bernstein and rational interval checks for the Agent7 damped theorem."""
from fractions import Fraction as F
from itertools import product, combinations, combinations_with_replacement
from math import comb, lcm, factorial

CASES = (
    (4, F(9,20), 3, 3060, F(191,540000)),
    (5, F(37,100), 3, 26334, F(2290335663797267,567510481933593750)),
    (6, F(31,100), 2, 27132, F(1433726090350691,262144000000000000)),
    (7, F(27,100), 2, 170544, F(2472918266435756269075579,451159470899200000000000000)),
)
def bernstein(K, tau, N):
    D = N**K*lcm(*(comb(K,h) for h in range(K+1)))
    assert all(D % (N**k*comb(K,h)) == 0
               for k in range(1,K+1) for h in range(k+1))
    pairs = list(product(range(N), range(K+1)))
    B = {(j,i): tuple(
        sum(D*comb(k,h)*j**(k-h)*comb(i,h)//(N**k*comb(K,h))
            for h in range(min(k,i)+1))
        for k in range(1,K+1)) for j,i in pairs}
    scale = (tau.denominator*D)**K
    weights = {k:(-tau.numerator)**k*(tau.denominator*D)**(K-k)
               for k in range(1,K+1)}
    inds = {k:list(combinations(range(K),k)) for k in range(1,K+1)}
    mn = scale
    count = 0
    for a in combinations_with_replacement(pairs,K):
        rows = [B[p] for p in a]
        ans = scale
        for k in range(1,K+1):
            c = 0
            for ix in inds[k]:
                b = 1
                for z in ix:
                    b *= rows[z][k-1]
                c += b
            ans += weights[k]*c
        count += 1
        mn = min(mn,ans)
    assert count == comb(N*(K+1)+K-1,K)
    return count,F(mn,scale)

ROWS = [
    (1,4,567,456),(2,4,726,567),(3,4,800,618),(4,4,844,647),
    (10,5,1039,964),(20,5,1359,990),(30,6,1710,1200),
    (40,6,1859,1203),(50,7,1917,1281),(100,7,2433,1282),
]
THRESH = {4:F(15,17),5:F(11,17),6:F(8,17),7:F(6,17)}
J = F(625,1732)
C1 = F(1307,8000)
def tail(w,p):
    assert J*w<(p+1)*(p+2)
    return J**(p+1)*w**p/(factorial(p+1)*factorial(p)*(1-J*w/((p+1)*(p+2)))
    )
def interval_checks():
    assert 192*J**2>25  # J>5/(8 sqrt(3))
    for k,tau,_,_,_ in CASES:
        assert F(3,64)+F(17,160)*THRESH[k] == F(5,16)*tau
    for k,p,x,y in ROWS:
        x,y=F(x,100),F(y,100)
        r=F(k)/(1+x); s=1/(k+x); c=THRESH[p]
        assert c*(r+s)+c*c*(1-r*s)>=1
        w=x*x/(1+x)+x*x/(k*(k+x))
        h=C1*(1+x)/(3*(1+x+x*x/3))
        h2=C1/3*(1-5*y*y/(12*(1+y+y*y/3)))
        assert h>tail(w,p)
        assert y>=F(3,2) and h2>tail(y*(1+F(1,k)),p)
    print("All 30 exact interval comparisons PASS")

if __name__=="__main__":
    for K,tau,N,n,mn in CASES:
        result=bernstein(K,tau,N)
        assert result==(n,mn) and mn>0, (K,result)
        print(K,n,mn,"PASS",flush=True)
    interval_checks()
