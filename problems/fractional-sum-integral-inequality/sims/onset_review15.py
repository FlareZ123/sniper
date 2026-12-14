#!/usr/bin/env python3
"""Independent exact sign enclosure for the Agent61 first-onset theorem.

Uses Euler--Maclaurin with explicit periodic-Bernoulli polynomial norm bounds
for both zeta constants, a centered binomial beta integral, and positive
logarithm/exponential series for powers. No author interval inputs, floats,
Euler-transformed eta series, or target-cell integrations are used.
All interval endpoints are integers with denominator 2**256.
"""
from fractions import Fraction as Q
from math import comb, factorial
from functools import lru_cache
import json
from pathlib import Path

S = 1 << 256
AEXP = Q(500001, 1000000)
N = 10816562870
M, P, J = 64, 12, 64

def hull(lo, hi):
    lo, hi = Q(lo), Q(hi)
    if lo > hi:
        raise ValueError('reversed interval')
    return (lo.numerator*S//lo.denominator, -((-hi.numerator*S)//hi.denominator))

def endpoints(x):
    return Q(x[0], S), Q(x[1], S)

def exact(q):
    return hull(q, q)

def add(x, y):
    return (x[0]+y[0], x[1]+y[1])

def sub(x, y):
    return (x[0]-y[1], x[1]-y[0])

def scale(x, q):
    u, v = endpoints(x)
    u, v = u*q, v*q
    return hull(min(u,v), max(u,v))

def mul(x, y):
    vals = [u*v for u in endpoints(x) for v in endpoints(y)]
    return hull(min(vals), max(vals))

def inv(x):
    u, v = endpoints(x)
    if u <= 0 <= v:
        raise ValueError('division through zero')
    return hull(1/v, 1/u)

def symmetric_error(x, e):
    u,v = endpoints(x)
    return hull(u-e,v+e)

def upper(x):
    return Q(x[1],S)

def lower(x):
    return Q(x[0],S)

ZERO, ONE = exact(0), exact(1)

@lru_cache(None)
def atanh_log(y):
    if not Q(0) <= y <= Q(1,3):
        raise ValueError('atanh argument')
    # Positive series; omitted term ratios <= y^2.
    power, total = y, Q(0)
    for i in range(80):
        total += 2*power/(2*i+1)
        power *= y*y
    tail = 2*power/(161*(1-y*y))
    return hull(total,total+tail)

LN2 = atanh_log(Q(1,3))

@lru_cache(None)
def log_pos(x):
    x=Q(x)
    if x < 1:
        raise ValueError('log_pos base below one')
    k=0
    while x >= 2:
        x /= 2
        k += 1
    return add(scale(LN2,k),atanh_log((x-1)/(x+1)))

def exp_small(x):
    u,v=endpoints(x)
    if not Q(0)<=u<=v<=Q(1,2):
        raise ValueError('exp range')
    # Evaluate each endpoint by positive exact rational series. The
    # geometric bound on the positive omitted tail applies to either.
    def poly(t):
        term=total=Q(1)
        for k in range(1,81):
            term=term*t/k
            total+=term
        return total, term*t/81
    lo,_=poly(u)
    hi,nextterm=poly(v)
    return hull(lo,hi+2*nextterm)

@lru_cache(None)
def power(x,s):
    x,s=Q(x),Q(s)
    if x<=0:
        raise ValueError('power base')
    if s<0:
        return inv(power(x,-s))
    if x<1:
        return inv(power(1/x,s))
    arg=scale(log_pos(x),s/64)
    v=exp_small(arg)
    for _ in range(6):
        v=mul(v,v)
    return v

def bernoulli(n):
    B=[Q(1)]
    for k in range(1,n+1):
        B.append(-sum(Q(comb(k+1,j))*B[j] for j in range(k))/(k+1))
    return B

B=bernoulli(2*P)
B_NORM=sum(abs(Q(comb(2*P,j))*B[j]) for j in range(2*P+1))

def rising(s,k):
    r=Q(1)
    for j in range(k):
        r*=s+j
    return r

def zeta(s):
    # Euler--Maclaurin for the regularized finite sum through infinity.
    if not -1<s<1 or s+2*P-1<=0:
        raise ValueError('zeta parameter range')
    total=ZERO
    for k in range(1,M):
        total=add(total,power(Q(k),-s))
    m=power(Q(M),-s)
    total=add(total,scale(m,Q(M)/(s-1)+Q(1,2)))
    for k in range(1,P+1):
        coef=B[2*k]*rising(s,2*k-1)*Q(M)**(1-2*k)/factorial(2*k)
        total=add(total,scale(m,coef))
    err=upper(scale(m,B_NORM*abs(rising(s,2*P))*Q(M)**(1-2*P)/
                        (factorial(2*P)*(s+2*P-1))))
    return symmetric_error(total,err),err

def beta(a):
    # Symmetry and t=2x: B(1-a,1-a) = (8/3)^a integral_0^1
    # t^-a (1-(2t-1)/3)^-a dt. Integrate a centered finite binomial
    # polynomial exactly, and use the absolute geometric tail.
    c=Q(1); total=Q(0)
    for k in range(J):
        mom=sum(Q(comb(k,j)*2**j*(-1)**(k-j))/(j+1-a) for j in range(k+1))
        total += c*mom/3**k
        c *= (a+k)/(k+1)
    err=Q(3,2)/(3**J*(1-a))
    return mul(power(Q(8,3),a),hull(total-err,total+err)),err

def main():
    a=AEXP; b=1-a
    assert Q(1,2)<=a<=Q(51,100)
    za,ea=zeta(a); zm,em=zeta(a-1); be,eb=beta(a)
    c=scale(be,(2*a-1)/a)
    aa=scale(sub(scale(za,2),ONE),a/(a+1))
    b2=sub(scale(zm,-2*a*(a*a+a+1)/((a+2)*(1-a))),exact(a*(a+1)/(2*(a+2))))
    assert lower(c)>0 and upper(aa)<0 and lower(b2)>0
    rows=[]
    for n,lo,hi in [(N-1,-41,-40),(N,19,20)]:
        assert n>=20
        leading=mul(c,power(Q(n),b))
        corrected=add(add(leading,aa),scale(b2,Q(1,n)))
        error=scale(power(Q(n),-a),Q(12,n))
        h=symmetric_error(corrected,upper(error))
        assert Q(lo,10**12)<lower(h)<=upper(h)<Q(hi,10**12)
        rows.append(dict(n=n,leading=leading,corrected=corrected,error=error,H=h,margin=[lo,hi,10**12]))
    data=dict(scope='Independent exact arithmetic; analytic correspondence and all-index theorem are separate inputs.',scale=S,exponent=[a.numerator,a.denominator],M=M,P=P,J=J,bernoulli_norm=str(B_NORM),zeta_error=str(ea),zeta_minus_error=str(em),beta_inside_error=str(eb),zeta_a=za,zeta_a_minus_one=zm,beta=be,C=c,A=aa,B2=b2,rows=rows)
    path=Path(__file__).with_suffix('.json')
    path.write_text(json.dumps(data,indent=2)+'\n')
    for row in rows:
        l,h=row['H'];print(row['n'],Q(l,S),Q(h,S),row['margin'])
    print('Independent Euler--Maclaurin / centered-beta certificate passed')

if __name__=='__main__':
    main()
