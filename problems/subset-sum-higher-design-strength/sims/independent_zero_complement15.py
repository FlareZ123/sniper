#!/usr/bin/env python3
"""Independent finite remainder: coefficients of (1-z^(p*g))^(d*p/g-1)
 times sum_{s=1}^{p-1} z^(g*s), then two running prefix sums.
No closed leading numerator or author layer function is used.
"""
from math import comb,isqrt

def prime(n):
    return n >= 2 and not any(n % t == 0 for t in range(2,isqrt(n)+1))

def layers(d,p,g,K):
    coeff = [0]*(K+1)
    for h in range(min(d*p//g-1,K//(p*g))+1):
        c = (-1)**h * comb(d*p//g-1,h)
        for s in range(1,p):
            at = g*(p*h+s)
            if at <= K:
                coeff[at] += c
    acc = val = 0
    for k in range(K+1):
        acc += coeff[k]
        val += acc
        coeff[k] = g*val
    return coeff

def finite():
    total=0
    byp={}
    minima={}
    for p,D in [(5,401),(7,11),(11,5)]:
        n=0
        for d in range(3,D,2):
            if d==p or not prime(d):
                continue
            K=(d*p*p-3)//2
            A=layers(d,p,1,K)
            B=layers(d,p,p,K)
            for k in range(p*p,K+1):
                # Nontrivial d character coefficient, summed over d-2 fibers.
                J=k//(d*p)
                err=4*(d-1)**2*(comb(p-1,J)+p)
                margin=(d-2)*(abs(A[k])-abs(B[k]))-err
                assert A[k] and margin>0,(p,d,k,margin)
                n+=1
                if p not in minima or margin<minima[p][0]:
                    minima[p]=(margin,d,k)
        byp[p]=n
        total+=n
    print('profiles',total,'by p',byp,'minimum integer strict margins (margin,d,k)',minima)
    assert total==171719

if __name__=='__main__':finite()
