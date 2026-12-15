#!/usr/bin/env python3
"""Independent exact checks of CPDB conjecture 11 and the order-2..10 maxima."""
from itertools import permutations
from math import comb
from fractions import Fraction

def matrix(n, lengths):
    return [[1 if i == j+1 else 2 if j-i+1 in lengths else 0
             for j in range(n)] for i in range(n)]

def matmul(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]

def charpoly(A):
    # Newton identities from integer power traces; independent of Hessenberg recurrence.
    n=len(A)
    B=[[int(i==j) for j in range(n)] for i in range(n)]
    traces=[0]
    for k in range(1,n+1):
        B=matmul(B,A)
        traces.append(sum(B[i][i] for i in range(n)))
    c=[1]
    for k in range(1,n+1):
        q=-sum(c[k-j]*traces[j] for j in range(1,k+1))
        assert q%k==0
        c.append(q//k)
    return c

def sign_bound(n,r,parity):
    return sum(2**l*comb(r-l-1,l-1)*comb(n-r+l,l)
               for l in range(1,r//2+1) if l%2==parity)

def universal_bound(n):
    return max([1]+[sign_bound(n,r,s) for r in range(2,n+1) for s in (0,1)])

def det_bareiss(A):
    a=[row[:] for row in A]
    n=len(a)
    sign=1
    prev=1
    for k in range(n-1):
        i=next((i for i in range(k,n) if a[i][k]),None)
        if i is None:return 0
        if i!=k:a[k],a[i]=a[i],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                q=a[i][j]*p-a[i][k]*a[k][j]
                assert q%prev==0
                a[i][j]=q//prev
        for i in range(k+1,n):a[i][k]=0
        prev=p
    return sign*a[-1][-1]

def main():
    exact=[2,4,6,12,24,48,100,246,488]
    for n,expected in enumerate(exact,2):
        lengths={2} if n<=6 else {2,3} if n==7 else {2,3,7}
        A=matrix(n,lengths)
        c=charpoly(A)
        assert max(map(abs,c))==expected==universal_bound(n),(n,c,expected)
        for t in range(-n,n+1):
            d=det_bareiss([[t*int(i==j)-A[i][j] for j in range(n)] for i in range(n)])
            v=0
            for b in c:v=v*t+b
            assert d==v
        print(n,c,expected)
    assert charpoly(matrix(8,{2,3,7}))==[1,0,-14,-12,60,80,-56,-100,-8]
    # Rational growth rate r=81/40 for the length-2 and length-6 witness.
    r=Fraction(81,40)
    assert 1/r+2/r**2+2/r**6>1
    q=[1]
    for n in range(1,151):
        q.append(q[n-1]+(2*q[n-2] if n>=2 else 0)+(2*q[n-6] if n>=6 else 0))
    c=min(Fraction(q[j],1)/r**j for j in range(6))
    assert all(q[j]>=c*r**j for j in range(151))
    for n in (10,20,50,100):
        p=charpoly(matrix(n,{2,6})) if n<=20 else None
        if p is not None:
            v=sum(a*(1j)**(n-j) for j,a in enumerate(p))
            # n<=20, integer values are exactly representable here
            assert v==(1j)**n*q[n]
        print("phase-aligned absolute sum",n,q[n])
    print("All exact checks passed.")

if __name__=="__main__":main()
