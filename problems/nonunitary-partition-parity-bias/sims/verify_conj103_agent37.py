#!/usr/bin/env python3
"""Exact finite closures for both assertions of arXiv:2611.38934v1 Conj. 10.3."""
from fractions import Fraction
from verify_parity_agent37 import counts, part


def marker_threshold():
    exc=[]
    for r in range(1,5):
        t=2*r
        while (2*r+1)*t-2*r*r<2*t+5*r+5:
            exc.append((r,t,(2*r+1)*t-2*r*r)); t+=1
    assert len(exc)==17
    T=0
    for e,(r,t,f) in enumerate(exc):
        assert t<12
        for j in range(5):
            M=50+5*e+j
            C=[12+(M-f+i-1)//i for i in range(1,t+1)]
            assert all(0<=f+c*i-M-12*i<i for i,c in enumerate(C,1))
            T=max(T, f+1+sum(i*(c-1) for i,c in enumerate(C,1)))
    return T


def distinct(n, allowed):
    p=[1]+[0]*n
    for k in allowed:
        for j in range(n,k-1,-1): p[j]+=p[j-k]
    return p


def X_bw(N):
    D=distinct(N,range(2,N+1,2))
    X=D[:]
    f=[0]*(N+1)
    for i in range(1,N+1): f[i]=f[i-1]+D[i-1]
    for a in range(1,(N+1)//2+1):
        X=[u+v for u,v in zip(X,f)]
        # q^2/(1+q^(2a))/(1-q^(2a+1)) times f.
        z=[0,0]+f[:-2]
        for j in range(2*a,N+1): z[j]-=z[j-2*a]
        for j in range(2*a+1,N+1): z[j]+=z[j-2*a-1]
        f=z
    return X


def literal_bw(n):
    def gen(m,lo=1):
        if m==0: yield ()
        for i in range(lo,m+1):
            for t in gen(m-i,i):yield (i,)+t
    x=y=0
    for t in gen(n):
        e=[i for i in t if i%2==0]; o=[i for i in t if i%2]
        if len(e)==len(set(e)):
            if not e or not o or max(o)<min(e): x+=1
            if not e or not o or max(e)<min(o): y+=1
    return x,y


def main():
    T=marker_threshold()
    M=2000; L=9; N=M+L*(L+1)
    A,B,E,O=counts(max(2*(T-1),N))
    assert all(E[2*m]>=5*A[2*m] for m in range(1,T))
    assert [m for m in range(1,T) if E[2*m]==5*A[2*m]]==[4,7]
    assert T==1534
    print('17 exceptional types, 85 variants; marker threshold m=',T,'finite checks=',T-1)
    d=part(N,range(1,N+1,2))
    R=Fraction(d[M-1],d[M])
    assert sum(R**(l*(l+1)) for l in range(L+1))>6
    print('log-concavity tail certificate n>=',N,'sum=',float(sum(R**(l*(l+1)) for l in range(L+1))))
    X=X_bw(N)
    Y=[d[n]+B[n] for n in range(N+1)]
    for n in range(26):assert (X[n],Y[n])==literal_bw(n),(n,X[n],Y[n],literal_bw(n))
    assert X[23]>2*Y[23]
    assert all(X[n]>2*Y[n] for n in range(25,N))
    print('BW factor-two finite checks PASS for n=23,25..',N-1)
    print('n=22..25:',[(n,X[n],Y[n],X[n]-2*Y[n]) for n in range(22,26)])

if __name__=='__main__':main()
