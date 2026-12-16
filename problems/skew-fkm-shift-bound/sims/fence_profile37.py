#!/usr/bin/env python3
"""Exact coefficient computation for the fixed-record profile theorem.

The reported limits use numerical quadrature only as illustrations. Coefficients
are computed with arbitrary-precision integers, independently of beta integrals.
"""
from fractions import Fraction
from math import factorial, sqrt, pi, gamma, sin, exp, floor
import argparse


def rank_coeffs(w, R):
    g = [(1,) + (0,)*(R-1)]
    for sign in w:
        if sign == '-':
            g = g[::-1]
        h = [(0,)*R]
        prefix = [0]*R
        for i,row in enumerate(g,1):
            for j in range(R):
                prefix[j] += row[j]
            h.append(tuple(i*row[j]+(prefix[j-1] if j else 0) for j in range(R)))
        g = h[::-1] if sign == '-' else h
    return tuple(sum(row[j] for row in g) for j in range(R))


def word(N,p,amplitude=0.0):
    # Prefix count is nearest lower integer to theta*k + sqrt(N)*d(k/N).
    # At sufficiently large N its increments are 0 or 1. Endpoints exact.
    a=[0]+[floor(p*k/N+sqrt(N)*amplitude*sin(pi*k/N)+1e-10)
           for k in range(1,N)]+[p]
    assert all(v-u in (0,1) for u,v in zip(a,a[1:]))
    return ''.join('+' if v-u else '-' for u,v in zip(a,a[1:]))


def scaled(b,N):
    return [float(Fraction(x,b[0]))/N**(j/2) for j,x in enumerate(b)]


def zero_limit(r,theta):
    return (2*pi*theta*(1-theta))**((r-1)/2)*pi**(r/2)/gamma(r/2)


def energy(cuts,theta,amplitude):
    v=theta*(1-theta)
    ds=[amplitude*sin(pi*t) for t in cuts]
    return sum((y-x)**2/(b-a) for a,b,x,y in zip(cuts,cuts[1:],ds,ds[1:]))/(2*v)


def profile_limit(r,theta,amplitude,M=500):
    if r==1:return 1.0
    if r==2:
        # u=sin^2(phi), eliminates both endpoint singularities.
        z=0.0
        for j in range(M):
            u=sin((j+0.5)*pi/(2*M))**2
            z+=exp(energy((0.0,u,1.0),theta,amplitude))
        return sqrt(2*pi*theta*(1-theta))*pi*z/M
    if r==3:
        # s1=x^2, s2=(1-x^2)sin^2(phi), s3=remaining.
        # Dirichlet measure becomes 4 dx dphi on the rectangle.
        z=0.0
        for i in range(M):
            u=((i+0.5)/M)**2
            for j in range(M):
                v=u+(1-u)*sin((j+0.5)*pi/(2*M))**2
                z+=exp(energy((0.0,u,v,1.0),theta,amplitude))
        return (2*pi*theta*(1-theta))*2*pi*z/(M*M)
    raise ValueError('quadrature only implemented for r<=3')


def verify_small():
    from itertools import product, permutations
    n=0
    for N in range(1,6):
        for w in map(''.join,product('+-',repeat=N)):
            b=[0]*(N+1)
            for perm in permutations(range(N+1)):
                x=perm[0];r=0
                for s,y in zip(w,perm[1:]):
                    if (s=='+' and y>x) or (s=='-' and y<x):
                        r+=1;x=y
                b[r]+=1
            assert tuple(b)==rank_coeffs(w,N+1)
            n+=1
    return n


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--sizes',nargs='+',type=int,default=[64,256,1024])
    ap.add_argument('--amplitude',type=float,default=0.15)
    args=ap.parse_args()
    print('PASS literal permutations',verify_small())
    for pfrac in (Fraction(1,2),Fraction(1,3),Fraction(2,5)):
        theta=float(pfrac)
        print('theta',theta,'zero profile limits', [round(zero_limit(r,theta),8) for r in range(1,6)])
        print('nonzero profile limits r=1..3', [round(profile_limit(r,theta,args.amplitude),8) for r in range(1,4)])
        for N in args.sizes:
            p=round(N*theta)
            for amp in (0,args.amplitude):
                w=word(N,p,amp)
                b=rank_coeffs(w,5)
                assert b[0]==factorial(p)*factorial(N-p)
                print('N',N,'amplitude',amp,'scaled', [round(v,8) for v in scaled(b,N)],flush=True)
