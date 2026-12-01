#!/usr/bin/env python3
"""Exact arithmetic diagnostics for weighted Hoggatt moments (not the proof)."""
from fractions import Fraction as F
from math import comb, factorial, prod

def det(a):
    a = [list(map(F, row)) for row in a]
    result = F(1)
    for i in range(len(a)):
        p = next((j for j in range(i, len(a)) if a[j][i]), None)
        if p is None:
            return F(0)
        if p != i:
            a[p], a[i] = a[i], a[p]
            result = -result
        v = a[i][i]
        result *= v
        for j in range(i+1, len(a)):
            q = a[j][i]/v
            for k in range(i+1, len(a)):
                a[j][k] -= q*a[i][k]
            a[j][i] = 0
    return result

def choose(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def H(d,n,k):
    return prod(F(factorial(i)*factorial(n+i), factorial(k+i)*factorial(n-k+i))
                for i in range(d)) if 0 <= k <= n else 0

def A(d,n,t):
    return sum(H(d,n,k)*t**k for k in range(n+1))

def hankel(d,t,m,r=0):
    a = [A(d,n+r,t) for n in range(2*m-1)]
    return det([[a[i+j] for j in range(m)] for i in range(m)])

def main():
    count=0
    for d in range(1,8):
        for n in range(13):
            for k in range(-2,n+3):
                assert det([[choose(n,k+i-j) for j in range(d)] for i in range(d)])==H(d,n,k)
                count+=1
    print('Exact binomial determinant identities:',count)
    count=0
    for j in (1,2):
        for k in range(15):
            for l in range(15):
                lhs=sum(F(comb(k,a)*comb(l,a)*factorial(a)*factorial(j),factorial(a+j))
                        for a in range(min(k,l)+1))
                rhs=F(factorial(j)*factorial(k+l+j),factorial(k+j)*factorial(l+j))
                assert lhs==rhs
                count+=1
    print('Exact mixed disk moment identities:',count)
    for d,t,m in [(3,F(1,100),3),(3,F(1,10),4),(3,F(1,2),6),(4,F(1,10),3),(5,F(1,10),3)]:
        a=hankel(d,t,m)
        if a>=0:
            for m in range(2,11):
                a=hankel(d,t,m)
                if a<0: break
        assert a<0
        assert hankel(d,1/t,m)==a*t**(-m*(m-1))
        print('Negative ordinary Hankel:',d,str(t),m,str(a))
    for t in (F(0),F(1,10),F(1),F(10)):
        for d in (1,2):
            for r in (0,1):
                for m in range(1,6):
                    assert hankel(d,t,m,r)>=0
    print('Low-dimensional controls passed.')

if __name__=='__main__':
    main()
