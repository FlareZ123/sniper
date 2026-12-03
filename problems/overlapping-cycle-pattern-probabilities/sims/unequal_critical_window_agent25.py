#!/usr/bin/env python3
"""Finite diagnostics for unequal critical-window proof; Python standard library."""
from fractions import Fraction as F
from itertools import product
from math import factorial, prod


def compositions(n,d):
    if d == 1:
        yield (n,)
    else:
        for x in range(n+1):
            for tail in compositions(n-x,d-1):
                yield (x,)+tail


def multinomial(n,p):
    for x in compositions(n,len(p)):
        w=F(factorial(n),prod(factorial(j) for j in x))*prod(a**j for a,j in zip(p,x))
        if w:
            yield x,w


def norm2(x):
    return sum(a*a for a in x)


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))


QVECS=[(F(1),F(1)),(F(1),F(1,2)),(F(1),F(0)),
       (F(1),F(1,3),F(0)),(F(1),F(1,2),F(1,4)),
       (F(1),F(1),F(0)),(F(1),F(1),F(1)),
       (F(1),F(1,3),F(1,2),F(1,4)),(F(1),F(0),F(0),F(0)),
       (F(1),F(1),F(1,4),F(0))]
variance_checks=conditional_checks=information_checks=0
for q in QVECS:
    d=len(q); Q=sum(q); alpha=Q/d; beta=1-alpha
    p=tuple(a/Q for a in q)
    r=tuple((1-a)/(d-Q) for a in q) if beta else (F(1,d),)*d
    w=(F(1,d),)*d
    a=sub(p,r)
    tr=1-norm2(p)
    tr2=sum((int(i==j)*p[i]-p[i]*p[j])**2 for i in range(d) for j in range(d))
    z2=[norm2(sub(tuple(F(int(i==j)) for j in range(d)),p)) for i in range(d)]
    diagvar=sum(p[i]*z2[i]**2 for i in range(d))-tr**2
    assert alpha*tr+alpha*beta*norm2(a)+beta*(1-norm2(r))==F(d-1,d)
    v=Q**2*tr2/2
    v2=(norm2(q)-2*sum(x**3 for x in q)/Q+norm2(q)**2/Q**2)/2
    assert v==v2
    if d==2:
        assert v==2*q[0]**2*q[1]**2/Q**2
    information_checks+=1
    for k in range(1,10):
        mean=var=F(0)
        for Y,prob in multinomial(k,p):
            y=sub(Y,tuple(k*x for x in p))
            W=norm2(y)/k-tr
            mean+=prob*W; var+=prob*W*W
            if k<=5:
                for u in range(0,5):
                    s=k+u; delta=k-alpha*s
                    exact=sum(probD*(F(d,s)*norm2(tuple(Y[j]+D[j]-F(s,d) for j in range(d)))-(d-1))
                              for D,probD in multinomial(u,r))
                    rhs=F(d,s)*(norm2(y)+2*delta*dot(y,a)+delta**2*norm2(a)+u*(1-norm2(r)))-(d-1)
                    assert exact==rhs, (q,k,u,Y,exact,rhs)
                    conditional_checks+=1
        assert mean==0 and var==2*F(k-1,k)*tr2+diagvar/k, (q,k,mean,var)
        variance_checks+=1

# Exact rational finite-sum enclosures for E[1/(k+U)] with NB(k,alpha).
# The omitted contribution is between zero and remaining mass/(k+cap+1).
reciprocal_checks=0
max_scaled=0.0
for alpha in [F(1,4),F(1,3),F(1,2),F(2,3),F(3,4),F(1)]:
    beta=1-alpha
    for k in [1,2,3,5,8,13,21,34,55,89]:
        cap=max(50,8*k+120)
        pmf=alpha**k; mass=pmf; low=pmf/k
        for u in range(1,cap+1):
            pmf*=beta*F(k+u-1,u)
            mass+=pmf; low+=pmf/(k+u)
        assert 0<=mass<=1
        high=low+(1-mass)/(k+cap+1)
        approximation=alpha/k+alpha*beta/k**2
        err=max(abs(low-approximation),abs(high-approximation))
        # Finite check only, not a proof of the analytic O(k^(-5/2)) estimate.
        assert err**2*k**5 <= 1
        max_scaled=max(max_scaled,float(err)*k**2.5)
        reciprocal_checks+=1

print(f"PASS: {variance_checks} exact multinomial variance cases; {conditional_checks} exact conditional score cases; {information_checks} information-matrix identities; {reciprocal_checks} rational reciprocal enclosures; max scaled reciprocal error {max_scaled:.6f}")
