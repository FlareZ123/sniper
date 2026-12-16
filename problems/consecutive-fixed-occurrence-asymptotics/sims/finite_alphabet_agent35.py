#!/usr/bin/env python3
"""Independent word/cluster checks and first-order large-alphabet diagnostics.
Python 3; mpmath only for high-precision roots. No root calculation is a proof premise.
"""
from itertools import product
from math import comb
from collections import defaultdict
import mpmath as mp

def marked(v, a, b, c):
    if v == '123':
        return a < b < c
    if v == '132':
        return a < c < b
    raise ValueError(v)

def dp(k, nmax, v, z):
    a = [1, k, k*k]
    states = {(i,j):1 for i,j in product(range(k),repeat=2)}
    for _ in range(3,nmax+1):
        nxt = defaultdict(int)
        for (i,j), value in states.items():
            for h in range(k):
                nxt[j,h] += value*(z if marked(v,i,j,h) else 1)
        states = nxt
        a.append(sum(states.values()))
    return a[:nmax+1]

def denominator(k,nmax,v,z):
    q = z-1
    w = [0]*(nmax+1)
    w[0] = 1
    if nmax == 0:
        return w
    w[1] = -k
    if v == '123':
        a,b = 1,-1
        for n in range(2,min(k,nmax)+1):
            a,b = b,q*(a+b)
            w[n] = b*comb(k,n)
    elif v == '132':
        for s0 in range(k):
            c = [1]+[0]*((nmax-1)//2)
            for s in range(s0+1,k):
                for j in range(len(c)-1,0,-1):
                    c[j] += q*(k-1-s)*c[j-1]
            for j in range(1,len(c)):
                w[2*j+1] -= c[j]
    return w

def reciprocal(w):
    a = [1]
    for n in range(1,len(w)):
        a.append(-sum(w[j]*a[n-j] for j in range(1,n+1)))
    return a

def W123(k,x):
    a,b = mp.mpf(1),-mp.mpf(1)
    term = mp.mpf(1)
    total = term
    for n in range(1,k+1):
        term *= (k-n+1)*x/(k*n)
        if n == 1:
            total -= term
        else:
            a,b=b,-a-b
            total += b*term
    return total

def W132(k,x):
    p = mp.mpf(1)
    total = p
    for j in range(1,k):
        p *= 1-x*x*(j-1)/(k*k)
        total += p
    return 1-x*total/k

def main():
    checks = 0
    for k in range(2,8):
        for v in ('123','132'):
            for z in (-1,0,1,2,3):
                a = dp(k,12,v,z)
                b = reciprocal(denominator(k,12,v,z))
                assert a == b,(k,v,z,a,b)
                checks += len(a)
    print('Exact independent integer DP/cluster comparisons:',checks,'PASS')
    mp.mp.dps = 55
    R1 = 2*mp.pi/(3*mp.sqrt(3))
    R2 = mp.findroot(lambda x: mp.sqrt(mp.pi/2)*mp.erf(x/mp.sqrt(2))-1,1.3)
    kappa1 = mp.mpf(1)/2
    kappa2 = (mp.mpf(2)/3*mp.exp(R2*R2/2)+(R2*R2-4)/6)/R2
    for v,R,kappa,W in [('123',R1,kappa1,W123),('132',R2,kappa2,W132)]:
        print(v,'R=',mp.nstr(R,20),'rho=',mp.nstr(1/R,20),'kappa=',mp.nstr(kappa,20))
        for k in (8,16,32,64,128,256,512,1024,2048,4096):
            Rk = mp.findroot(lambda x:W(k,x),(R*mp.mpf('0.8'),R))
            slope = k*(1/Rk-1/R)
            print(k,mp.nstr(slope,18), 'K*(slope-kappa)=',mp.nstr(k*(slope-kappa),12))
if __name__ == '__main__':
    main()
