#!/usr/bin/env python3
"""Finite diagnostics for the Yule cophenetic CLT (not the asymptotic proof)."""
from fractions import Fraction as F
from itertools import permutations
from math import factorial, sqrt, log
from random import Random
import argparse


def moments(n, k):
    m = n-k
    return (F(n*m, k+1), F(n*(n+1)*m*(m-1)*(k-1), (k+1)**2*(k+2)*(k+3)))


def covariance(n, i, j):
    if i > j: i,j = j,i
    return F((i-1)*(j+1), (i+1)*(j-1))*moments(n,j)[1]


def cuts_series(n, order):
    cuts = [0,n]
    q = [0]*(n+1)
    q[1] = n*(n-1)//2
    for k,g in enumerate(order,2):
        # Split a block at gap g; pair count decreases by product of daughters.
        j = next(j for j in range(len(cuts)-1) if cuts[j] < g < cuts[j+1])
        q[k] = q[k-1] - (g-cuts[j])*(cuts[j+1]-g)
        cuts.insert(j+1,g)
    assert q[n] == 0
    return q


def exact(n):
    s = [0]*(n+1)
    ss = [[0]*(n+1) for _ in range(n+1)]
    for order in permutations(range(1,n)):
        q = cuts_series(n,order)
        for i in range(2,n):
            s[i] += q[i]
            for j in range(i,n): ss[i][j] += q[i]*q[j]
    den = factorial(n-1)
    for i in range(2,n):
        assert F(s[i],den) == moments(n,i)[0]
        for j in range(i,n):
            assert F(ss[i][j],den)-F(s[i],den)*F(s[j],den) == covariance(n,i,j)
    print('exact', n, den, 'PASS')


def finite_variances(n):
    pref = 0.0
    top = 0.0
    noise0 = 0.0
    for k in range(2,n-1):
        mu,s2 = moments(n,k)
        h = (k-1)/(k+1)
        sig = sqrt(float(s2))
        top += 1+2*pref*sig/h
        pref += h/sig
        noise0 += float(mu**2/s2)
    return top/n**2, noise0/n**2, (noise0+n-3)/n**2


def simulate(n,reps,seed):
    rng = Random(seed)
    weights = {k: (float(moments(n,k)[0]),1/(n*sqrt(float(moments(n,k)[1])))) for k in range(2,n-1)}
    sums = [0.0]*4
    sq = [0.0]*4
    cross = 0.0
    for _ in range(reps):
        d = [1]*n
        q = 0
        a=b=c=0.0
        for k in range(n,2,-1):
            i = rng.randrange(k)
            j = rng.randrange(k-1)
            if j >= i: j += 1
            x,y = d[i],d[j]
            q += x*y
            d[i] = x+y
            d[j] = d[-1]
            d.pop()
            if k-1 not in weights: continue
            mu,w = weights[k-1]
            a += w*(q-mu)
            b += w*q*(rng.expovariate(1)-1)
            c += (w*q)**2
        values = (a,b,a+b,c)
        for j,v in enumerate(values): sums[j] += v; sq[j] += v*v
        cross += a*b
    mean = [x/reps for x in sums]
    var = [x/reps-m*m for x,m in zip(sq,mean)]
    print('simulation', n, reps, seed, 'mean',mean,'variance',var,'cov(A,B)',cross/reps-mean[0]*mean[1])


if __name__ == '__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--max-exact',type=int,default=9)
    p.add_argument('--simulate',type=int,default=0,help='replications at each n=100,500,2000')
    args=p.parse_args()
    for n in range(4,args.max_exact+1): exact(n)
    for n in (100,500,2000,10000,100000): print('finite',n,*finite_variances(n))
    print('limit',34/3-16*log(2),0.5,71/6-16*log(2))
    if args.simulate:
        for n in (100,500,2000): simulate(n,args.simulate,101+n)
