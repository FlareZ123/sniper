#!/usr/bin/env python3
"""Exact Taylor coefficient certificate for the d=2,3 scalar Hermite bounds.
All computations use rational arithmetic. No numerical graph tests are needed.
"""
from fractions import Fraction as F
from math import factorial

# Each row is (name, coefficients of X=a^p, coefficients of Y=b^p,
# polynomial in q=p-2), in ascending coefficient order.
# q-polynomials are represented by strings of exact rational numbers.
TABLE = {
    4: [
        ('-gprime(a)', '-9/40 1/5', '1/8', '9/2 162/25'),
        ('A', '1/512', '1/512', '-17/256 -379/4000 -1/32'),
        ('A-B', '1/2048', '3/2048', '-13/512 -3037/96000 1/64 1/96'),
        ('A+tB', '1/128', '1/256', '-59/256 -8333/24000 -7/32 -1/24'),
        ('B1', '3/40', '1/40 1/5', '-21/10 -2526/625'),
        ('B2', '3/32', '1/16 1/4 -1/20', '-93/32 -18537/5000'),
        ('B3', '99/1280', '117/1280 11/60 -1/10 1/60', '-441/160 -54171/20000'),
        ('B4', '3/64', '29/320', '-159/80 -228/125'),
        ('B5', '3/128', '5/128', '-15/16 -87/80'),
    ],
    6: [
        ('-gprime(a)', '-11/84 1/7', '1/12', '13/3 1114/125'),
        ('A', '1/2592', '1/2592', '-37/1296 -131/3000 -1/72'),
        ('A-B', '1/5184', '5/15552', '-17/972 -3577/162000 1/216 1/216'),
        ('A+tB', '1/648', '1/1296', '-41/432 -1169/6750 -1/8 -1/36'),
        ('B1', '1/12', '-1/60 1/5', '-11/3 -266/25'),
        ('B2', '7/72', '1/180 1/4 -1/20', '-353/72 -779/100'),
        ('B3', '61/864', '163/4320 11/60 -1/10 1/60', '-317/72 -1637/360'),
        ('B4', '7/216', '11/216', '-103/36 -1129/450'),
        ('B5', '5/432', '7/432', '-35/36 -413/360'),
    ],
}


def log_interval(m):
    # log(m) = 2 atanh((m-1)/(m+1)); positive series plus geometric tail.
    x = F(m-1, m+1)
    N = 120
    lo = 2*sum(x**(2*j+1)/ (2*j+1) for j in range(N))
    hi = lo+2*x**(2*N+1)/((2*N+1)*(1-x*x))
    scale = 10**20
    return F((lo*scale).__floor__(), scale), F((hi*scale).__ceil__(), scale)


def lower_scaled_coeff(poly, base, log_bounds, k):
    lo, hi = log_bounds
    out = F(0)
    for j, c in enumerate(poly):
        if j > k:
            break
        endpoint = lo if c >= 0 else hi
        out += c * base**2 * (factorial(k)//factorial(k-j))*endpoint**(k-j)
    return out


def eval_poly(poly, x):
    return sum(c*x**j for j,c in enumerate(poly))


def exp_interval(xlo, xhi):
    assert 0 <= xlo <= xhi < F(1,20)
    N=20
    lo = sum(xlo**j/factorial(j) for j in range(N+1))
    hi = sum(xhi**j/factorial(j) for j in range(N+1))
    hi += xhi**(N+1)/factorial(N+1)/(1-xhi/F(N+2))
    return lo,hi


def verify():
    count=0
    for t, rows in TABLE.items():
        a, b = t+1, t-1
        LA, LB = log_interval(a), log_interval(b)
        assert 1 < LB[0] <= LB[1] < LA[0] <= LA[1] < 2
        assert a**5 > b**6
        for name, sx, sy, sz in rows:
            X,Y,Z = [list(map(F,s.split())) for s in (sx,sy,sz)]
            assert a*a*X[0] + b*b*Y[0] + Z[0] == 0
            lbs = []
            for k in range(1,40):
                lb = lower_scaled_coeff(X,a,LA,k)+lower_scaled_coeff(Y,b,LB,k)
                if k < len(Z):
                    lb += factorial(k)*Z[k]
                assert lb > 0, (t,name,k,lb)
                lbs.append(lb)
                count+=1
            delta=F(1,50)
            ea=exp_interval(delta*LA[0],delta*LA[1])
            eb=exp_interval(delta*LB[0],delta*LB[1])
            ca,cb=eval_poly(X,delta)*a*a,eval_poly(Y,delta)*b*b
            upper=ca*ea[ca>=0]+cb*eb[cb>=0]+eval_poly(Z,delta)
            assert upper < 2*delta*lbs[0], (t,name,upper,2*delta*lbs[0])
            print(f't={t} {name:12s} min(k! coeff)>={float(min(lbs)):.9g}, reverse to p=1.98 certified')
        # For k>=40 all rows have positive coefficients, by these exact tests:
        # -gprime(a): k/(a log a) offsets the negative X constant;
        # B1: k/(5 log b) offsets the only possible negative Y constant;
        # B3: k(k-1)(k-2)/(60 log^3 b) offsets k(k-1)/(10 log^2 b);
        assert F(40,2*a) > F(9,40) and F(40,10)>F(1,60)
        assert 40-2 > 6*LB[1]
        # B2: X term dominates the negative quadratic Y term, using
        # alpha>=3/32, log b>1, a^2/b^2>1, log a/log b>6/5.
        assert F(6,5)**40 > F(8,15)*40*39
        assert F(6,5)>F(41,39)
    print(f'{count} strictly positive exact coefficient bounds; all tails proved.')

if __name__ == '__main__':
    verify()
