#!/usr/bin/env python3
"""Integer regression for Agent 48's two-clique classification.
No finite computation is a premise of the theorem.
"""
from collections import defaultdict
from math import comb, factorial, gcd

def mul(A,B):
    C=defaultdict(int)
    for (i,j),a in A.items():
        for (k,l),b in B.items():
            C[i+k,j+l]+=a*b
    return {p:a for p,a in C.items() if a}

def B(a,b):
    C=defaultdict(int)
    for i in range(a+1):
        for j in range(b+1):
            C[i+j,i*j]+=comb(a,i)*comb(b,j)
    return dict(C)

def jet(n):
    # Coefficients in x=u+1,w=v-1, weight x+2w <= 2n.
    C=defaultdict(int)
    for i in range(n+1):
        for j in range(n+1):
            c=comb(n,i)*comb(n,j)
            for k in range(min(i*j,n)+1):
                for h in range(min(i+j,2*n-2*k)+1):
                    C[h,k]+=c*comb(i*j,k)*comb(i+j,h)*(-1)**(i+j-h)
    return {p:c for p,c in C.items() if c}

for n in range(1,21):
    expected={(2*n-2*k,k):comb(n,k)**2*factorial(k) for k in range(n+1)}
    assert jet(n)==expected,n
pairs=0
for a in range(1,21):
    for b in range(a,21):
        C=B(a,b); d=gcd(a,b); g=gcd(a+b,a*b)
        assert g==d*gcd((a+b)//d,d)
        assert {(i,j):c for (i,j),c in C.items() if (a+b)*j==a*b*i}=={(0,0):1,(a+b,a*b):1}
        assert all((a+b)*j<=a*b*i and j>=b*(i-b) for i,j in C)
        pairs+=1
A={(0,0):1,(1,0):2,(2,2):1}
D={(1,1):1,(1,0):-1}
C=defaultdict(int,mul(A,A))
for p,c in mul(D,D).items(): C[p]-=2*c
assert {p:c for p,c in C.items() if c}==B(2,2)
print(f'PASS: 20 full weighted jets; {pairs} Newton polygons and upper faces; exact exceptional norm identity')
