#!/usr/bin/env python3
"""Exact scalar q=3 closure checks, not a Fourier support or rank census."""
from math import isqrt

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
checks=0
def check(x):
    global checks
    assert x
    checks+=1
# Sample both orderings, including P=125, X=128 (one-unit gap).
for b in range(5,15):
    X=2**b
    for p in (p for p in range(5,isqrt(3*X)+1,2) if prime(p)):
        P=p*p
        while P<=3*X:
            F=P-P//p
            T=min(P+3*X-1,X+3*P-1)
            check(abs(P-X)>=3)
            check(5*F>=4*P)
            check(T-X-2*F<2*X)
            if P>X:
                check(4*X+2*F>T and X*F>T)
            else:
                check(4*X>T)
            for c in range(1,b):
                J=2**c; L=2*J-4
                K=X//J
                check(K>=2 and L>=0)
                check((J//2-1)*(p-1)>=L)
                check(J//2*F>=L and 2*(J//2-1)*F>=L)
                cheap_k=(X-J)+X//2+3*(P-1)+1+L
                cheap_y=3*(X-J)+(P-1+F+L)+1
                neither=2*(X-J)+2*(P-1)+1+L
                check(cheap_k==3*X//2+3*P+J-6 and cheap_k>T)
                check(cheap_y==3*X+P+F-J-4 and cheap_y>T)
                check(neither==2*X+2*P-5)
                check(neither-T==abs(X-P)-4)
                check(neither+1>=T)
            P*=p
print(f"Passed {checks} exact scalar assertions.")
