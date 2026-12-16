#!/usr/bin/env python3
"""Exact standard-library regressions for Johnson-kernel and biclique positivity.
Run python3 johnson-kernel-agent23.py.  No numerical eigenvalue computations.
The proof is analytic; these finite checks are not assumptions.
"""
from fractions import Fraction
from math import comb, factorial

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):
            c[i+j]+=u*v
    return c

def rect(m,n):
    return [comb(m,k)*comb(n,k) for k in range(min(m,n)+1)]

def lam(m,n,r):
    return mul([(-1)**k*comb(r,k) for k in range(r+1)],rect(m-r,n-r))

def fw(w,D):
    return sum(((-1)**k*Fraction(x,comb(D,k)) for k,x in enumerate(w)),Fraction(0))

def order_num(w,d):
    # d! times the order-like polynomial, coefficients in ascending order.
    c=[0]*(d+1)
    for k,a in enumerate(w):
        p=[1]
        for j in range(d):
            p=mul(p,[j-k,1])
        for j,b in enumerate(p):
            c[j]+=a*b
    return c

def mixture(w,m,n):
    # Exact triangular change of basis at z=1.
    p=[lam(m,n,r) for r in range(m+1)]
    a=[]
    for r in range(m+1):
        v=Fraction(sum(comb(k,r)*w[k] for k in range(r,len(w))))
        for j in range(r):
            v-=a[j]*sum(comb(k,r)*p[j][k] for k in range(r,m+1))
        a.append((-1)**r*v/comb(m+n-2*r,m-r))
    assert all(sum(a[r]*p[r][k] for r in range(m+1))==(w[k] if k<len(w) else 0)
               for k in range(m+1))
    return a

def spectral_checks(maxd=30):
    count=0
    for d in range(2,maxd+1):
        for m in range(1,d//2+1):
            n=d-m
            for r in range(m+1):
                p=lam(m,n,r)
                expected=0 if r==0 else Fraction(d*factorial(m-1)*factorial(n-1),
                                                factorial(r-1)*factorial(d-r))
                assert fw(p,d-1)==expected
                c=order_num(p,d)
                assert min(c)>=0
                assert c[d-r]>0 and not any(c[d-r+1:])
                count+=1
    return count

def multisets(d):
    # Complete multiset enumeration of ordered bipartition sizes,
    # allowing isolated vertices (1,0) and (0,1).
    types=[(1,0),(0,1)]+[(a,b) for a in range(1,d) for b in range(1,d-a+1)]
    types.sort(key=lambda t:(sum(t),t))
    def rec(left,k,acc):
        if left==0:
            yield tuple(acc)
            return
        for i in range(k,len(types)):
            a,b=types[i]
            if a+b>left:
                break
            acc.append((a,b))
            yield from rec(left-a-b,i,acc)
            acc.pop()
    return rec(d,0,[])

def block_checks(maxd=12):
    count=0
    for d in range(1,maxd+1):
        for bs in multisets(d):
            m=sum(a for a,b in bs)
            n=sum(b for a,b in bs)
            p=[1]
            for a,b in bs:
                p=mul(p,rect(a,b))
            c=order_num(p,d)
            assert min(c)>=0
            assert (c[1]==0)==(len(bs)==1 and m>0 and n>0)
            if m and n:
                a,b=sorted([m,n])
                coeff=mixture(p,a,b)
                assert min(coeff)>=0 and sum(coeff)==1
                assert sum(coeff[r]*fw(lam(a,b,r),d-1) for r in range(a+1))==fw(p,d-1)
            count+=1
    return count

if __name__=="__main__":
    print("eigenpolynomials checked:",spectral_checks())
    print("biclique multisets checked:",block_checks())
    assert mixture([1,5,3],2,3)==[Fraction(9,10),Fraction(-1,15),Fraction(1,6)]
    print("all checks passed")
