#!/usr/bin/env python3
"""Exact scalar certificate for a Laplace-envelope cubic capacity gap.
All decisions use integers/Fraction; no floating-point premise.
"""
from fractions import Fraction as Q
from math import comb, factorial

CLO = Q(438905609893, 10**11)
CHI = Q(438905609894, 10**11)
EPS = Q(9, 2000)
# H(a,d)=sum_t coeff[t] * log(f(t))/t / 100000 - 1582/100000
COEFF = {1: 11544, 2: -21177, 6: 13942, 21: -2744}
SCALE = 100000
CONST = 1582


def certify_exp():
    n = 22
    lo = sum(Q(2**j, factorial(j)) for j in range(n+1))
    hi = lo + Q(2**(n+1), factorial(n+1)) / (1-Q(2,n+2))
    assert CLO < lo-3 < hi-3 < CHI


def certify_poly():
    n = 21
    c = [0]*(n+1)
    c[0], c[1], c[2], c[6], c[21] = CONST, -COEFF[1], -COEFF[2], -COEFF[6], -COEFF[21]
    b = [sum(Q(c[j]*comb(k,j),comb(n,j)) for j in range(k+1)) for k in range(n+1)]
    leaves = []
    def walk(b, l, r, depth):
        if min(b)>=0:
            leaves.append((l,r,depth,min(b)))
            return
        assert depth < 30
        rows = [b]
        while len(rows[-1])>1:
            q = rows[-1]
            rows.append([(q[i]+q[i+1])/2 for i in range(len(q)-1)])
        left = [row[0] for row in rows]
        right = [row[-1] for row in rows[::-1]]
        m=(l+r)/2
        walk(left,l,m,depth+1)
        walk(right,m,r,depth+1)
    walk(b,Q(0),Q(1),0)
    assert 2*(-COEFF[2])+21*(-COEFF[21])<=SCALE
    assert COEFF[1]+6*COEFF[6]<=SCALE
    return leaves


def f(t,a,d):
    return 1+t-a*t*t+d*t*t*t


def log_unit(x,n=12):
    assert 1<=x<=2
    u=(x-1)/(x+1)
    v=u*u
    term=u
    lo=Q(0)
    for j in range(n):
        lo += 2*term/(2*j+1)
        term *= v
    hi=lo+2*term/((2*n+1)*(1-v))
    return lo,hi

LOG2=log_unit(Q(2))

def log_bounds(x):
    assert x>0
    k=0
    while x>2:
        x/=2;k+=1
    while x<1:
        x*=2;k-=1
    lo,hi=log_unit(x)
    if k>=0:
        return lo+k*LOG2[0],hi+k*LOG2[1]
    return lo+k*LOG2[1],hi+k*LOG2[0]


def h_lower(al,ah,d):
    v=-Q(CONST)
    for t,c in COEFF.items():
        if c>0:
            v += Q(c,t)*log_bounds(f(t,ah,d))[0]
        else:
            v += Q(c,t)*log_bounds(f(t,al,d))[1]
    return v/SCALE


def d_bounds(q):
    return ((1-q)**2*(CLO+2-2*q)/CHI**3,
            (1+q)**2*(CHI+2+2*q)/CLO**3)


def certify_concavity():
    alo,ahi=Q(223,1000),Q(228,1000)
    dlo,dhi=Q(52,1000),Q(104,1000)
    q=Q(141,1000)
    assert q*q>EPS*CHI
    dl,dh=d_bounds(q)
    assert alo<(1-q*q)/CHI<1/CLO<ahi
    assert dlo<dl<dh<dhi
    n=0
    max_upper=None
    # H_dd = -sum c_t t^5/f(t)^2 / SCALE; interval boxes cover the rectangle.
    for i in range(223,228):
        al,ah=Q(i,1000),Q(i+1,1000)
        for j in range(104,208):
            dl,dh=Q(j,2000),Q(j+1,2000)
            v=Q(0)
            for t,c in COEFF.items():
                mn,mx=f(t,ah,dl),f(t,al,dh)
                assert 0<mn<=mx
                v += Q(-c*t**5)/(mx*mx if c>0 else mn*mn)
            assert v<0,(i,j,v)
            max_upper=v if max_upper is None else max(v,max_upper)
            n+=1
    return n,max_upper/SCALE


def certify_gap():
    best=None
    for k in range(282):
        q0,q1=Q(k,2000),Q(k+1,2000)
        al,ah=(1-q1*q1)/CHI,(1-q0*q0)/CLO
        dl,dh=d_bounds(q1)
        # H is concave in d on the entire checked rectangle, so the minimum
        # over [dl,dh] is at one endpoint. Bound both at the full a interval.
        v=q0*q0/CHI+min(h_lower(al,ah,dl),h_lower(al,ah,dh))
        assert v>EPS,(k,float(v))
        if best is None or v<best[0]: best=(v,k)
    return best

if __name__=='__main__':
    certify_exp()
    leaves=certify_poly()
    n,upper=certify_concavity()
    best,k=certify_gap()
    print('exp(2) enclosure PASS')
    print('nonnegative Bernstein leaf intervals:',len(leaves),'max depth:',max(z[2] for z in leaves))
    print('minimum Bernstein coefficient lower bound:',float(min(z[3] for z in leaves)))
    print('concavity cells:',n,'largest upper bound (display only):',float(upper))
    print('gap cells: 282; minimum certificate lower bound (display only):',float(best),'cell',k)
    print('PASS: gap > 9/2000')
