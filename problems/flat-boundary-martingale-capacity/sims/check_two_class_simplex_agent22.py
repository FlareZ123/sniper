#!/usr/bin/env python3
"""Exact rational diagnostics for the two-area-class simplex theorem.
No finite tests are used as premises of the analytic proof.
"""
from fractions import Fraction as Q
from math import comb


def cdf(p, q, h):
    if p == 0:
        return Q(1)
    if q == 0:
        return Q(0)
    n = p + q - 1
    return sum(comb(n, j) * h**j * (1-h)**(n-j) for j in range(p, n+1))


def hinge(p, q, h):
    if p == 0:
        return h
    if q == 0:
        return Q(0)
    n = p+q-1
    return n*comb(n-1,p-1)*sum(Q((-1)**j*comb(q-1,j), (p+j)*(p+j+1))*h**(p+j+1) for j in range(q))


def terms(p, q, A, B, h):
    n, P = p+q-1, p*A+q*B
    F, N = cdf(p,q,h), hinge(p,q,h)
    G = p*A*cdf(p-1,q,h)+q*B*cdf(p,q-1,h)
    D = p*A*hinge(p-1,q,h)+q*B*hinge(p,q-1,h)
    w = n*comb(n-1,p-1)*h**(p-1)*(1-h)**(q-1)
    assert G == P*F+(p*A-P*h)*w/n
    assert D == Q(n+1,n)*P*N+(p*A-P*h)*F/n
    return F,N,G,D,G*N-F*D


def root_bracket(p,q,A,B,steps=48):
    lo,hi=Q(0),Q(1)
    for _ in range(steps):
        h=(lo+hi)/2
        if terms(p,q,A,B,h)[-1] < 0:
            lo=h
        else:
            hi=h
    return lo,hi


def main():
    checks=roots=0
    for p in range(1,9):
        for q in range(1,9):
            if p+q<3: continue
            n=p+q-1
            for A,B in [(1,2),(2,3),(1,5),(3,3),(5,1)]:
                seen_positive=False
                for i in range(1,24):
                    h=Q(i,24)
                    F,N,G,D,J=terms(p,q,A,B,h)
                    assert F>0 and N>0 and D>0
                    if J>0: seen_positive=True
                    if seen_positive: assert J>=0
                    if q==1 or B<=A: assert J<0
                    checks+=1
                if B>A and q>=2:
                    lo,hi=root_bracket(p,q,A,B)
                    assert lo>Q(p*A,p*A+q*B) and hi<1
                    assert terms(p,q,A,B,lo)[-1]<0<=terms(p,q,A,B,hi)[-1]
                    h=(lo+hi)/2
                    F,N,G,D,_=terms(p,q,A,B,h)
                    rho=Q(p*A*(p-1),n)/h+Q(q*B*(q-1),n)/(1-h)
                    assert rho>D/N
                    assert D/N<Q(n+1,n)*(p*A+q*B-B)
                    roots+=1
    lo,hi=root_bracket(1,3,1,2)
    assert Q(64055103,10**8)<lo<hi<Q(64055104,10**8)
    h=(lo+hi)/2
    F,N,G,D,_=terms(1,3,1,2,h)
    print(f'PASS {checks} exact beta identity/sign checks; {roots} unique-root brackets')
    print(f'tetrahedron h={float(h):.12f}, Lambda/V={float(N/D):.12f}')


if __name__=='__main__':
    main()
