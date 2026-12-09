#!/usr/bin/env python3
"""Independent exact algebra for the shifted linear-a companion."""
from fractions import Fraction as Q
from math import comb, factorial as f

def add(p,q):
    return [(p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0) for i in range(max(len(p),len(q)))]
def mul(p,q):
    out=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):out[i+j]+=a*b
    return out
def sc(p,c):return [v*c for v in p]
def rise(s,n):
    p=[1]
    for k in range(n):p=mul(p,[s+k,1])
    return p
def der(p):return [i*p[i] for i in range(1,len(p))] or [0]
def trim(p):
    while len(p)>1 and p[-1]==0:p.pop()
    return p
R=[rise(0,j) for j in range(35)]
U=[sc(R[j],Q(1,f(j))) for j in range(35)]
C=[[0]]
for j in range(1,35):
    c=[0]
    for l in range(1,j+1):c=add(c,sc(R[j-l],f(l-1)))
    C.append(c)
checks=0
for i in range(1,9):
    for s in range(1,9):
        n=i+s-1; scale=f(i)*f(n)
        p=[sc(rise(s+j,i-j),(-1)**(i-j)*comb(i,j)) for j in range(i+1)]
        observed=[0]
        for j in range(i+1):
            for k in range(i+1):observed=add(observed,mul(mul(p[j],p[k]),C[s+j+k]))
        P=[0]
        for ell in range(s):
            P_il=[0]
            for m in range(min(i,ell)+1):
                P_il=add(P_il,sc(rise(ell-m,m),Q(comb(i,m),f(m))))
            P=add(P,sc(mul(U[ell],P_il),Q(1,comb(n,ell))))
        rr=[0]
        for l in range(s,i):
            for m in range(l,i):
                w=Q(f(i)*f(i+s-1-l)*comb(i-m+l-1,l),f(n)*f(i-l)*comb(i,l)*(m+1))
                rr=add(rr,sc(mul(U[l],U[m]),w))
        predicted=sc(add(P,mul([1,-1],rr)),scale)
        assert trim(predicted)==trim(observed),(i,s,predicted,observed)
        h=sc(R[i+s],f(i)); tangent=add(add(sc(h,s+2*i),mul([1,-1],der(h))),sc(observed,-1))
        assert all(v>=0 for v in tangent),(i,s,tangent)
        checks+=1
print('Exact shifted telescoping identity and tangent checks:',checks)
checks=0
for i in range(1,21):
    for ell in range(1,21):
        p=[0]
        for m in range(min(i,ell)+1):p=add(p,sc(rise(ell-m,m),Q(comb(i,m),f(m))))
        q=sc(rise(ell+1,i),Q(1,f(i)))
        assert all(v>=0 for v in add(q,sc(p,-1))), (i,ell)
        checks+=1
print('Independent truncated-Vandermonde coefficient inequality checks:',checks)
