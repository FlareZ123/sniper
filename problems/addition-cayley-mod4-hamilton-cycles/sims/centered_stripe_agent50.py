#!/usr/bin/env python3
"""Exact centered-stripe theorem: independent dual and actual primal checks."""
from math import gcd
from random import Random
from staircase_agent50 import DSU

def parameters(r,s):
    assert r>=3 and r%2==s%2==1 and s>r and gcd(r,s)==1
    k,b=divmod(s,r);eps=1 if k%2==0 else -1
    J=(eps*pow(s,-1,r))%r
    Q=r*(k+1)//2 if k%2 else r*k//2+b
    B=J*(k+1)//2 if k%2 else J*k//2+(J*b-eps)//r
    return eps,Q,B

def expected(n,r,s):
    eps,Q,B=parameters(r,s)
    assert n%4==1 and n%(2*r)==eps%(2*r) and (n-1)//2>=r+s
    return gcd(Q,(n-eps)//(2*r)-B)

def dual(n,r,s):
    m=(n-1)//2;D=r+s;f=[((i+(r-1)//2)//r)%2 for i in range(m+1)]
    ds=DSU(m+1);E=0
    for d in (r,s,D):
        for i in range(m+1-d):
            j=i+d
            if f[i]==f[j]:ds.join(i,j);E+=1
        for i in range(1,(d-1)//2+1):
            j=d-i
            if j<=m and f[i]==f[j]:ds.join(i,j);E+=1
        for i in range(max(1,n-d-m),(n-d-1)//2+1):
            j=n-d-i
            if i<j<=m and f[i]==f[j]:ds.join(i,j);E+=1
    return E,ds.c-1

def primal(n,r,s):
    D=r+s;center=s*pow(2,-1,n)%n
    def f(x):
        x%=n;x=min(x,n-x)
        return ((x+(r-1)//2)//r)%2
    ds=DSU(n);degree=[0]*n
    for a in (0,r,D):
        for v in range(n):
            w=(a-v)%n
            if w<=v:continue
            def face(x):
                z=x if a==0 else (-x if a==r else x-r)
                return f(z-center)
            if face(v)!=face(w):
                ds.join(v,w);degree[v]+=1;degree[w]+=1
    assert degree==[2]*n,(n,r,s,degree)
    return ds.c

def main():
    R=Random(5012686);count=direct=ham=0
    for r in range(3,62,2):
        for s in range(r+2,252,2):
            if gcd(r,s)!=1:continue
            eps,Q,B=parameters(r,s)
            K0=(2*(r+s)+1-eps+2*r-1)//(2*r)
            if K0%2!=(eps==-1):K0+=1
            for K in [K0,K0+2,K0+4,K0+2*R.randrange(1,2*Q+1)]:
                n=2*r*K+eps;want=expected(n,r,s)
                E,C=dual(n,r,s)
                assert E==(n-1)//2-1 and C==want,(n,r,s,eps,Q,B,K,E,C,want)
                count+=1
                if R.randrange(10)==0:
                    assert primal(n,r,s)==want
                    direct+=1;ham+=want==1
    print(f'{count} exact folded-dual identities; {direct} direct primal factors ({ham} Hamilton): PASS')
if __name__=='__main__':main()
