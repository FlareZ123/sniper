#!/usr/bin/env python3
"""Exact Kim-Park counts and carry-lemma base certificates."""
from collections import defaultdict

def counts(N,m):
    """f[0..N], t[0..N+1]; b_k by group-count cycle-index recurrence."""
    m=min(m,N)
    f=[1]+[0]*N
    t=[0,1]+[0]*N
    b=[[0]*(N+1) for _ in range(m+1)]
    b[0][0]=1
    p=[0]*(N+1)
    for n in range(1,N+1):
        for j in range(n,N+1,n): p[j]+=n*t[n]
        v=sum(p[j]*f[n-j] for j in range(1,n+1))
        assert v%n==0
        f[n]=v//n
        for k in range(1,min(m,n)+1):
            v=0
            for i in range(1,k+1):
                row=b[k-i]
                v+=sum(f[d]*row[n-i*d] for d in range(1,(n-k+i)//i+1))
            assert v%k==0
            b[k][n]=v//k
        t[n+1]=sum(b[k][n] for k in range(1,min(m,n)+1))
    return f,t

def carry(a,L,r,ks):
    reserves=defaultdict(int)
    for s,k in enumerate(ks,1):
        j=s*k+1
        assert j>L
        reserves[j]+=r*a[s]
    for j,c in reserves.items():
        assert a[j]-r*a[j-1]>=c,(j,a[j],a[j-1],c)
    return 1+sum((k-1)*s*a[s] for s,k in enumerate(ks,1))

if __name__=='__main__':
    N=87
    cases=0; ratio_checks=0
    for m in range(3,N+1):
        f,t=counts(N,m)
        assert (f[:5],t[1:5])==([1,1,2,5,14],[1,1,3,8])
        assert carry(t,5,3,[6,3,2,2])==51
        assert carry(f,5,3,[5,3,2,2])==84
        for n in range(5,N):
            assert f[n+1]>=3*f[n],(m,n,'f')
            assert t[n+1]>=3*t[n],(m,n,'t')
            ratio_checks+=2
        for n in range(N+1):
            assert t[n+1]<3*f[n],(m,n,'upper')
            if n>=11: assert t[n+1]>2*f[n],(m,n,'lower')
        cases+=1
    print('caps',cases,'growth checks',ratio_checks,'PASS; carry thresholds t=51, f=84')

# Exact rational analytic bounds (no floating-point comparisons).
from fractions import Fraction as Q
from math import factorial

def exp_upper(z,K=12):
    return sum((z**k/Q(factorial(k)) for k in range(K+1)),Q(0))+z**(K+1)/factorial(K+1)/(1-z/(K+2))

def H_upper(q):
    return sum(a*(sum(q**(j*k)/k for k in range(2,5))+q**(5*j)/(5*(1-q**j)))
               for j,a in enumerate((Q(1),Q(2),Q(5),Q(14),Q(985,2)),1))

assert Q(1,2)-sum(a*Q(1,5)**k for k,a in enumerate((1,2,5,14),1))==Q(985,2)*Q(1,5)**5
assert H_upper(Q(1,3))<Q(19,200)
assert H_upper(Q(2,5))<Q(1,5)
assert exp_upper(Q(219,200))<Q(299,100)
assert exp_upper(Q(1,5))<Q(5,4)
assert exp_upper(Q(1))<3
assert Q(5,4)*Q(3**5,41)*(1+3*sum(a*Q(2,5)**k for k,a in enumerate((1,2,5,14),1)))<40
assert 40*Q(5,6)**46<Q(1,100)
assert counts(5,3)[0][5]>=41
print('rational analytic inequalities PASS')
