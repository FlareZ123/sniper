"""Exact coefficient input for finite_interlace.cpp (no floating point).
Run: python3 long_cycle_coefficients.py 128 | ./finite_interlace
The Gessel--Reutenauer alphabet formula is proved/identified in the manuscript.
"""
from math import comb,isqrt
import sys


def all_descent_polynomials(N):
    mu=[1]*(N+1)
    for i in range(2,N+1):
        if any(i%d==0 for d in range(2,isqrt(i)+1)): continue
        for j in range(i,N+1,i): mu[j]*=-1
        for j in range(i*i,N+1,i*i): mu[j]=0
    divs=[[(d,mu[d]) for d in range(1,j+1) if j%d==0 and mu[d]] for j in range(N+1)]
    vals={(n,k):[] for n in range(3,N+1) for k in range(3,n+1)}
    for q in range(1,N+2):
        powers=[q**j for j in range(N+1)]
        p=[1]+[0]*N
        for k in range(N,2,-1):
            z=sum(mu*powers[k//d] for d,mu in divs[k]); assert z>=0 and z%k==0
            z//=k
            # Multiply by (1-x^k)^(-z), truncated at degree N.
            if z:
                c=1; old=p[:]
                for j in range(1,N//k+1):
                    numerator=c*(z+j-1)
                    assert numerator%j==0
                    c=numerator//j
                    for i in range(j*k,N+1): p[i]+=c*old[i-j*k]
            for n in range(max(k,q-1),N+1): vals[n,k].append(p[n])
    out={}
    for (n,k),v in vals.items():
        assert len(v)==n+1
        b=[(-1)**j*comb(n+1,j) for j in range(n+1)]
        a=[sum(b[i]*v[j-i] for i in range(j+1)) for j in range(n+1)]
        assert all(x>=0 for x in a), (n,k,a)
        assert a[0]==a[n-1]==a[n]==0 and a[1]>0 and a[n-2]>0
        out[n,k]=a[1:n-1]  # D_{n,k}(t)/t, degree n-3
    for n in range(3,N+1):
        for k in range(max(3,n//2+1),n+1): assert out[n,k]==out[n,n]
    return out


def small_checks(p):
    assert p[3,3]==[2]
    assert p[4,3]==p[4,4]==[3,3]
    assert p[5,3]==p[5,4]==p[5,5]==[6,12,6]
    assert p[6,3]==[12,68,68,12]
    assert p[6,4]==p[6,5]==p[6,6]==[9,53,47,11]
    # The quadratic remaining after removing t+1 from the (6,3) quotient.
    assert 12-56+12<0 and 12>0
    # The two known failures: D_{6,k}/t at -1 is -8.
    assert sum(a*(-1)**i for i,a in enumerate(p[6,4]))==-8


def write(N):
    assert N>=6
    p=all_descent_polynomials(N);small_checks(p)
    print(N)
    for n in range(6,N+1):
        print(n,n//2-1)
        for k in range(3,n//2+2):
            a=p[n,k];print(k,len(a)-1,*a)
    print(f'PASS exact coefficients and small cases through size {N}',file=sys.stderr)


if __name__=='__main__':write(int(sys.argv[1]) if len(sys.argv)>1 else 128)
