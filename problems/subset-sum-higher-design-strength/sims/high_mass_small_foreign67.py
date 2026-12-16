#!/usr/bin/env python3
"""Exact finite arithmetic closure of P_q=q^4, N<11."""
from math import gcd,isqrt

def prime(q):
    return q>=2 and all(q%d for d in range(2,isqrt(q)+1))

def main():
    raw=retained=0;bad=[]
    for N in (3,5,7,9):
        for w in range(1,22):
            for a in range(2,4):
                if N*a*(a-1)>w: continue
                for q in range(7,233,2):
                    if not prime(q) or gcd(q,N)!=1: continue
                    raw+=1
                    f=3*a*a-(4*w+2)*a-1
                    L2=a-1+q*w
                    if f%q or L2%2: continue
                    retained+=1
                    m=N*q**3
                    scalar=2*a*(a-1)*(m-1)*(m-2)-(q-1)*L2*((q+2*a)*m-4*a-q*L2)
                    if scalar==0: bad.append((N,q,w,a))
    print("raw, parity+congruence, survivors:",raw,retained,bad)
    assert (raw,retained)==(2060,23)
    assert not bad

if __name__=="__main__":main()
