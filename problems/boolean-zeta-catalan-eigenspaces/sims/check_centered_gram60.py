#!/usr/bin/env python3
"""Exact centered Bernoulli Gram certificates for odd Boolean Q3.
No external dependencies. A finite certificate, not an all-degree theorem.
"""
import argparse
from fractions import Fraction
from functools import lru_cache
from math import comb, factorial, lcm

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return c

@lru_cache(None)
def power(a,n):
    assert n>=0
    return (1,) if n==0 else tuple(mul(a,power(a,n-1)))

def bernoulli(n):
    b=[Fraction(1)]
    for r in range(1,n+1):
        if r>1 and r%2:
            b.append(Fraction(0))
        else:
            b.append(-sum(comb(r+1,j)*b[j] for j in range(r))/(r+1))
    return b

def basis(m):
    """Scaled centered W_m basis P_c(t)=t*B(t^2)."""
    q=(m+3)//6
    for j in range(q-1):
        yield mul(mul((-9,4),power((-1,4),2*j+2)),
                  power((3,4),(m-9)//2-3*j))

def centered_rows(m):
    d=(m+1)//2
    for b in basis(m):
        row=[0]*d
        for j,c in enumerate(b):
            row[(m-2*j-1)//2]=factorial(2*j+1)*c
        assert row[0]==0
        yield row[1:]

def gram(m,b):
    """Positive integer denominator times -m! G, centered formula."""
    d=(m+1)//2
    phi=[b[2*j]/factorial(2*j) for j in range(d+1)]
    den=lcm(*(x.denominator for x in phi))
    h=[int(x*den) for x in phi]
    rows=list(centered_rows(m))
    hr=[[sum(row[j-1]*h[d-i-j] for j in range(1,d-i+1))
         for i in range(1,d)] for row in rows]
    a=[[sum(x*y for x,y in zip(row,col)) for col in hr] for row in rows]
    assert a==[list(t) for t in zip(*a)]
    return a,den

def uncentered(b):
    p=[Fraction(0)]*(2*len(b))
    for i,c in enumerate(b):
        n=2*i+1
        for j in range(n+1):
            p[j]+=c*comb(n,j)*Fraction(-1,2)**(n-j)
    return p

def check_uncentered(m,b,a,den):
    """Independent literal Bernoulli formula and invariant constraints."""
    rows=[]
    for p0 in basis(m):
        p=uncentered(p0)
        p+=[Fraction(0)]*(m+1-len(p))
        assert p==p[::-1] and p[0]==p[1]==0
        for j in range(m+1):
            assert sum(p[i]*comb(i,j)*(-1)**j for i in range(j,m+1))==-p[j]
        rows.append([x*factorial(j) for j,x in enumerate(p)])
    for i,x in enumerate(rows):
        for j,y in enumerate(rows):
            exact=sum(x[r]*y[s]*(-1)**(r+s)*b[r+s+1-m]/factorial(r+s+1-m)
                      for r in range(m+1) for s in range(max(0,m-1-r),m+1))
            assert exact==Fraction(a[i][j],den),(m,i,j)

def positive_definite(a):
    """Symmetric fraction-free elimination; pivots are leading minors."""
    prev=1
    for i in range(len(a)):
        p=a[i][i]
        assert p>0,(i,p)
        for j in range(i+1,len(a)):
            for k in range(j,len(a)):
                x,r=divmod(a[j][k]*p-a[i][j]*a[i][k],prev)
                assert r==0
                a[j][k]=a[k][j]=x
        prev=p

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--max-degree',type=int,default=169)
    parser.add_argument('--min-degree',type=int,default=9)
    args=parser.parse_args()
    assert 9<=args.min_degree<=args.max_degree
    b=bernoulli(args.max_degree+1)
    cases=pivots=0
    for m in range(9,args.max_degree+1,4):
        if m<args.min_degree:
            continue
        a,den=gram(m,b)
        if m<=25:
            check_uncentered(m,b,a,den)
        positive_definite(a)
        cases+=1
        pivots+=len(a)
        print(f'm={m} dimension={len(a)}: exact negative definite G',flush=True)
    print(f'PASS {cases} degrees, {pivots} positive leading minors of -m! G')

if __name__=='__main__':
    main()
