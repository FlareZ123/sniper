#!/usr/bin/env python3
"""Exact regression/certificates for exceptional pole degree theorem.
Run: python exceptional_degree_check43.py ./exceptional_degree43_mod
"""
from fractions import Fraction
from math import comb
import subprocess,sys

CERTS = {
4: [(5,[1,12,15]),(11,[2,3,3,8,12]),(13,[1,2,3,4,18]),(43,[28])],
6: [(3,[4,21,42]),(5,[1,2,13,13,14,24]),(17,[1,2,16,48])],
8: [(5,[1,4,7,112]),(7,[1,2,3,34,84]),(13,[5,6,113]),(19,[11,113])],
10: [(3,[24,24,35,113]),(7,[2,6,24,68,96]),(23,[1,1,2,18,26,32,116])],
12: [(11,[2,3,13,14,24,227]),(17,[1,11,11,57,203])],
14: [(3,[3,7,17,33,51,121,156]),(5,[1,2,8,10,32,57,66,212]),
     (7,[2,3,18,24,102,239]),(11,[3,9,12,14,44,306]),(13,[1,4,6,11,34,48,122,162])],
16: [(5,[1,21,118,368]),(7,[1,2,9,43,116,162,175]),(11,[1,5,10,13,30,59,390]),(19,[96,412])],
18: [(7,[1,35,607]),(11,[59,67,82,118,120,197])],
20: [(3,[1,2,4,4,12,28,35,137,573]),(7,[2,4,6,38,56,79,611]),
     (13,[4,7,15,35,87,101,547]),(17,[1,33,37,725])],
}
P4 = [-1,-20,-167,-718,-1397,912,11254,23372,10137,-39388,-72041,
      -30658,44441,78096,62878,6132,-69478,-75640,-1264,43952,23405,
      -3472,-8165,-3118,202,528,187,30,2]
def trim(a):
    while a and not a[-1]: a.pop()
    return a
def add(a,b,sgn=1):
    c=a[:] + [0]*max(0,len(b)-len(a))
    for i,x in enumerate(b): c[i]+=sgn*x
    return trim(c)
def scale(a,c): return trim([c*x for x in a])
def mul(a,b):
    if not a or not b: return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): c[i+j]+=x*y
    return trim(c)
def power(a,k):
    b=[1]
    for _ in range(k): b=mul(b,a)
    return b
def divexact(a,b):
    assert b[-1]==1
    a=a[:]; q=[0]*(len(a)-len(b)+1)
    for i in range(len(q)-1,-1,-1):
        c=a[i+len(b)-1]; q[i]=c
        for j,x in enumerate(b): a[i+j]-=c*x
    assert not any(a)
    return trim(q)
def integer_poly(k):
    g=[int(i%2==0) for i in range(2*k+1)]
    A=[1]+[0]*(k-1)+[-1]; B=[1]+[0]*(k+1)+[-1]
    C=[0]*k+[1,1]
    a=mul(g,mul(A,A)); b=add(scale(mul(g,mul(A,B)),2),mul(C,C)); c=mul(g,mul(B,B))
    L0,L1=[2],b
    for _ in range(2,k+1): L0,L1=L1,add(mul(b,L1),mul(mul(a,c),L0),-1)
    R=add(add(L1,mul(g,power(a,k)),-1),divexact(power(c,k),g),-1)
    F=divexact(R,[0]*4+[comb(2*k,i) for i in range(2*k+1)])
    m=2*k*k-4
    assert len(F)==2*m+1 and F==F[::-1] and F[0]==-1
    V,U=[2],[0,1]; H=add([F[m]],scale(U,F[m+1]))
    for j in range(2,m+1):
        V,U=U,add([0]+U,V,-1); H=add(H,scale(U,F[m+j]))
    P=[0]*(m+1)
    for j,cj in enumerate(H):
        for i in range(j+1): P[m-j+i]+=cj*comb(j,i)
    return trim(P)
def sign_Q(beta,k):
    g=sum(beta**(2*j) for j in range(k+1)); A=1-beta**k; B=1-beta**(k+2); C=beta**k*(1+beta)
    lo,hi=Fraction(1),Fraction(2)
    for _ in range(180):
        mid=(lo+hi)/2
        if mid**(2*k)<g: lo=mid
        else: hi=mid
    low=A*lo**(k+1)-B*hi**(k-1)-C
    high=A*hi**(k+1)-B*lo**(k-1)-C
    return 1 if low>0 else -1 if high<0 else 0
def main(exe):
    assert integer_poly(4)==P4
    assert sign_Q(Fraction(35141647280717,10**14),4)==1
    assert sign_Q(Fraction(35141647280718,10**14),4)==-1
    for k in (4,6,8,10):
        P=integer_poly(k); n=2*k*k-4-(k%6==0)
        leading={0:2*k*(2*k+1)//3,2:1,4:2}[k%6]
        assert len(P)==n+1 and P[-1]==leading and P[0]==-1 and sum(P)==1
        for prime in (5,7,11,13,43):
            v=list(map(int,subprocess.check_output([exe,str(k),str(prime),'coefficients'],text=True).split()))
            assert v==trim([x%prime for x in P])
    print('PASS: independent integer generator, A115 coefficients and crossing bracket, modular cross-checks',flush=True)
    for k,cert in CERTS.items():
        n=2*k*k-4-(k%6==0); mask=(1<<(n+1))-1
        for prime,ds in cert:
            v=list(map(int,subprocess.check_output([exe,str(k),str(prime)],text=True).split()))
            assert v==ds and sum(v)==n
            possible=1
            for d in v: possible|=possible<<d
            mask&=possible
        assert mask==(1|(1<<n))
        print(f'PASS: k={k}, degree={n}, {len(cert)} squarefree finite-field factorizations',flush=True)
if __name__=='__main__': main(sys.argv[1])
