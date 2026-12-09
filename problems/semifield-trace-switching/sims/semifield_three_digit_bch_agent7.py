#!/usr/bin/env python3
"""Finite diagnostics for the analytic consecutive-zero block, not a proof.
No finite-field package needed: only integer digit arithmetic is tested.
"""
from random import Random

def digits(x,q,n):
    out=[]
    for _ in range(n):
        x,b=divmod(x,q); out.append(b)
    assert x==0
    return out

def variation(v):
    return sum(max(0,v[i]-v[i-1]) for i in range(len(v)))

def check(q,n,u,s):
    k=n-3; R=(q**k-1)//(q-1); N=(q**n-1)//(q-1)
    a=(q+1)//2
    t=a*q**(k+1)+u
    assert 0<t<N and (a-1)*R<u<=a*R
    w=t+s*N
    v=digits(w,q,n)
    c=int(a+s>=q); A=(a+s)%q; B=s+c
    assert v[k:]==[B,A,B]
    assert (max(v[:k])>=A if c==0 else min(v[:k])<=A)
    assert variation(v)>q-1,(q,n,u,s,v)

def main():
    rng=Random(712024)
    cases=0
    # Includes non-prime powers, since the digit lemma is purely combinatorial.
    for q in range(2,32):
        for n in range(4,10):
            R=(q**(n-3)-1)//(q-1); a=(q+1)//2
            lo=(a-1)*R+1; hi=a*R
            us=range(lo,hi+1) if R<=300 else sorted({lo,lo+1,hi-1,hi,*[rng.randrange(lo,hi+1) for _ in range(100)]})
            for u in us:
                for s in range(q-1):
                    check(q,n,u,s); cases+=1
    print('PASS:',cases,'alternate exponents for the three-digit BCH block')
if __name__=='__main__': main()
