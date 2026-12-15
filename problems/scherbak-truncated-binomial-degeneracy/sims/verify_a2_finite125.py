#!/usr/bin/env python3
"""Independent exact verifier of the C++ prime table (CSV on stdin)."""
import csv, sys
from math import gcd, prod, isqrt
from fractions import Fraction

def deg_gcd(a,b,p):
    # Descending coefficients; independent from C++ ascending Euclidean division.
    def trim(x):
        i=0
        while i<len(x) and x[i]==0:i+=1
        return x[i:]
    a,b=trim(a),trim(b)
    while b:
        k=pow(b[0],-1,p)
        while len(a)>=len(b):
            v=a[0]*k%p
            a=trim([(x-v*y)%p for x,y in zip(a,b)]+a[len(b):])
        a,b=b,a
    return len(a)-1

def fall(n,r): return prod(range(n-r+1,n+1)) if n>=r else 0

def diff(m,r,p,inv):
    # Build S_m directly from the affine recurrence, not binomial coefficients.
    a=[];v=1
    for k in range(m,0,-1):
        v=v*k*inv[r-k]%p;a.append(v)
    s2=2*inv[r-2]%p
    a[0]=(a[0]-s2)%p;a[1]=(a[1]-s2*inv[r-1])%p
    return a[::-1]

def check(b,c,p):
    assert p>c and all(p%q for q in range(2,isqrt(p)+1))
    L,M=b-2,c-b;g=gcd(L,M)
    inv=[0]+[pow(i,-1,p) for i in range(1,p)]
    if g>2:
        C=[Fraction(0)]*g
        for j in range(3,c+1):
            q=Fraction(M if j<=b else -L,j);C[0]+=q;C[-j%g]-=q
        assert deg_gcd([1]*g,[v.numerator*pow(v.denominator,-1,p)%p for v in C[::-1]],p)<2
    if g>=2:
        for r in (1,2):
            assert (pow(fall(b,r),(L+M)//g,p)-pow(fall(2,r),M//g,p)*pow(fall(c,r),L//g,p))%p
    for r in range(3,b+1):
        assert (L*fall(c,r)-(L+M)*fall(b,r))%p
    special=0
    for r in range(c+1,p):
        deg=deg_gcd(diff(b,r,p,inv),diff(c,r,p,inv),p)
        if r==p-1 and b%3==2 and c%3==2:
            assert 4<=deg<=5
            # Independent closed formula for derivative at d=-1, u^3=1.
            H=[0]
            for i in range(1,c+2):H.append((H[-1]+inv[i])%p)
            def derivative(m):
                k=[0,0,0]
                for j in range(m+1):
                    k[(m-j)%3]+=H[m+1]-1-H[j]
                return [(k[i]-k[2])*inv[m+1]%p for i in (0,1)]
            A,B,D=map(derivative,(2,b,c))
            a,z=[(M*(y-x)-L*(w-y))%p for x,y,w in zip(A,B,D)]
            assert (a*a-a*z+z*z)%p
            special+=1
        else:assert deg<2
    return special

def main():
    rows=[tuple(map(int,row)) for row in csv.reader(sys.stdin)]
    expected=[(b,c) for b in range(4,64) for c in range(b+4,5*(b+1))]
    assert [(b,c) for b,c,p,a in rows]==expected and len(rows)==8100
    special=sum(check(b,c,p) for b,c,p,a in rows)
    print(f"PASS independent exact witnesses: {len(rows)} pairs; d=-1 lift cases {special}; max prime {max(x[2] for x in rows)}")
if __name__=='__main__':main()
