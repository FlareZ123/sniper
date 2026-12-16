#!/usr/bin/env python3
# Exact independent boundary for the chamber theorem: n<=N and k<n.
from math import comb
from fractions import Fraction as F
from itertools import combinations_with_replacement
import sys

def trim(p):
    while p and not p[-1]: p.pop()
    return p

def remainder(a,b):
    a=a[:]
    while a and len(a)>=len(b):
        q=a[-1]/b[-1];d=len(a)-len(b)
        for j,c in enumerate(b): a[j+d]-=q*c
        trim(a)
    return a

def quotient(a,b):
    a=a[:]; q=[F(0)]*(len(a)-len(b)+1)
    while a and len(a)>=len(b):
        c=a[-1]/b[-1];d=len(a)-len(b);q[d]=c
        for j,x in enumerate(b):a[j+d]-=c*x
        trim(a)
    assert not a
    return trim(q)

def changes(s):
    s=[x for x in s if x]
    return sum(a*b<0 for a,b in zip(s,s[1:]))

def check(p):
    p=trim(list(map(F,p)))
    if len(p)<=1:return True
    if p[0]<=0 or p[-1]<=0:return False
    a,b=p,[j*p[j] for j in range(1,len(p))]
    while b:a,b=b,remainder(a,b)
    p=quotient(p,a) # square-free part; repeated real roots allowed
    st=[p,[j*p[j] for j in range(1,len(p))]]
    while len(st[-1])>1:
        rem=remainder(*st[-2:])
        if not rem:return False
        st.append([-x for x in rem])
    return changes([(-1)**(len(s)-1)*s[-1] for s in st])-changes([s[0] for s in st])==len(p)-1

def numerator(k,c):
    n=len(c);L=[]
    for m in range(n):
        dp=[1]+[0]*(k*m)
        for ci in c:
            out=[];v=0
            for j in range(k*m+1):
                v+=dp[j]
                if j>ci*m:v-=dp[j-ci*m-1]
                out.append(v)
            dp=out
        L.append(dp[-1])
    return [sum((-1)**j*comb(n,j)*L[i-j] for j in range(i+1)) for i in range(n)]

N=int(sys.argv[1]);total=0
for n in range(2,N+1):
    count=0
    for k in range(1,n):
        for c in combinations_with_replacement(range(1,k+1),n):
            if sum(c)<=k:continue
            p=numerator(k,c)
            assert check(p),(n,k,c,p)
            count+=1
    total+=count
    print('n',n,'boundary profiles',count)
print('PASS',total)
