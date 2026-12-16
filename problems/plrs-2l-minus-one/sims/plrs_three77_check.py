#!/usr/bin/env python3
"""Independent integer DP for the consecutive-three-factor first-gap formula."""
from math import gcd
from argparse import ArgumentParser

def prediction(a, c, d):
    b = a + 1
    S = a + b + c - 2
    L = d * (S + 1) - 2
    e = next(e for e in range(1, c) if (b * e) % c < e)
    star = a * (c + b * e - 1)
    h = (S * pow(b, -1, c)) % c
    safe = b * h <= S
    F = d * star + 1 if d >= 4 or safe else L + 4
    return L, F, safe, star

def literal_r(a, c, d):
    b = a + 1
    odd, even = (a,b) if a % 2 else (b,a)
    r = [1] * (d*odd)
    for step, length in [(2,d*even//2),(d,c)]:
        nr = [0] * (len(r)+step*(length-1))
        for j in range(length):
            for i, x in enumerate(r):
                nr[i+step*j] += x
        r = nr
    assert r[0] == r[1] == r[-1] == 1
    assert all(x>0 for x in r)
    assert all(r[j] <= 2*r[j-1] for j in range(1,len(r)))
    return r

def literal_gaps(r, F):
    # R*B=(R-S_L)/(1-z), zero-based Brown coefficient indexing.
    b = []
    f = 0
    for n in range(F):
        if n<len(r):
            f += r[n]-1
        b.append(f-sum(r[j]*b[n-j] for j in range(1,min(n+1,len(r)))))
    assert min(b[:-1], default=0) >= 0 and b[-1] == -1

def verify(a,c):
    b=a+1
    S=a+b+c-2
    _, _, safe, star=prediction(a,c,3)
    P=[0]*(star+1)
    P[0]=1
    for v in (a,b,c):
        for j in range(v,len(P)):
            P[j] += P[j-v]
    E=[P[j]-(P[j-1] if j else 0) for j in range(len(P))]
    assert min(E)>=-1 and max(E[:-1])<=1 and E[-1]==2
    M=[E[j]-(E[j-S] if j>=S else 0) for j in range(len(E))]
    first_middle=next((j for j,x in enumerate(M) if x>=2),None)
    assert first_middle == (None if safe else S+1)
    for d in (3,4,5):
        L,F,_,_=prediction(a,c,d)
        r=literal_r(a,c,d)
        assert len(r)==L
        if a<=12 and c<=12:
            literal_gaps(r,F)
    return len(P)

if __name__=='__main__':
    ap=ArgumentParser();ap.add_argument('--max',type=int,default=32);args=ap.parse_args()
    count=positions=0
    for a in range(3,args.max+1):
        for c in range(3,args.max+1):
            if gcd(a,c)==gcd(a+1,c)==1:
                positions+=verify(a,c);count+=1
    print(f'PASS {count} coprime parameter pairs; {positions} exact denumerant positions')
