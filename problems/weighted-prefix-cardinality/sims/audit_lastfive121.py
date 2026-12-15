#!/usr/bin/env python3
"""Independent exact audit of all cached nontrivial sign decisions."""
from fractions import Fraction as F
import sys

def trim(p):
    p=list(p)
    while p and not p[-1]: p.pop()
    return p

def divmodp(a,b):
    a=trim(map(F,a));b=trim(map(F,b));assert b
    q=[F(0)]*max(0,len(a)-len(b)+1)
    while a and len(a)>=len(b):
        i=len(a)-len(b);v=a[-1]/b[-1];q[i]=v
        for j,c in enumerate(b):a[i+j]-=v*c
        a=trim(a)
    return trim(q),a

def quotient(a,b):
    q,r=divmodp(a,b);assert not r;return q

def gcd(a,b):
    while b:a,b=b,divmodp(a,b)[1]
    return [v/a[-1] for v in a]

def derivative(a):return [i*a[i] for i in range(1,len(a))]

def variations(s):
    s=[v>0 for v in s if v];return sum(a!=b for a,b in zip(s,s[1:]))

def positive_roots(a):
    if len(a)<=1:return 0
    seq=[a,derivative(a)]
    while True:
        _,r=divmodp(seq[-2],seq[-1])
        if not r:break
        seq.append([-v for v in r])
    return variations(next(v for v in p if v) for p in seq)-variations(p[-1] for p in seq)

def nonnegative(a):
    a=trim(map(F,a))
    if not a:return True
    if a[-1]<0 or next(v for v in a if v)<0:return False
    if len(a)<=1:return True
    c=gcd(a,derivative(a));w=quotient(a,c);i=1
    while len(w)>1:
        y=gcd(w,c);z=quotient(w,y)
        if i%2 and positive_roots(z):return False
        w=y;c=quotient(c,y);i+=1
    return True

def main():
    for path in sys.argv[1:]:
        n=0
        with open(path) as f:
            for line in f:
                expected,*a=map(int,line.split())
                assert expected in (0,1)
                actual=nonnegative(a)
                assert actual==bool(expected),(path,n,a,expected,actual)
                n+=1
        print('PASS independent Fraction/Yun/Sturm audit',path,n,'decisions')
if __name__=='__main__':main()
