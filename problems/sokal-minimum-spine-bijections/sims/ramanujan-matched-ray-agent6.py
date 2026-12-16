#!/usr/bin/env python3
"""Exact rational diagnostics for matched-root Newton factorizations."""
from fractions import Fraction as F
from itertools import combinations
from math import comb

def mul(p,b):
    return [b*p[0]]+[p[i-1]+b*p[i] for i in range(1,len(p))]+[p[-1]]
def polys(roots,N):
    out=[[F(1)]]
    for b in roots[:N-1]: out.append(mul(out[-1],b))
    return out
def coeff(p,basis,N):
    f=p.copy(); row=[F(0)]*N
    for k in range(len(f)-1,-1,-1):
        row[k]=f[k]
        for j in range(k+1): f[j]-=row[k]*basis[k][j]
    assert not any(f)
    return row
def translate(p,z):
    return [sum(p[j]*comb(j,k)*z**(j-k) for j in range(k,len(p))) for k in range(len(p))]
def deriv_add(p,q,c):
    f=p.copy()
    for j in range(len(p)-1): f[j]+=c*(1-q**(j+1))*p[j+1]
    return f
def product(A,B):
    return [[sum(A[i][k]*B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def det(M):
    A=[row.copy() for row in M]; n=len(A); ans=F(1)
    for i in range(n):
        p=next((k for k in range(i,n) if A[k][i]),None)
        if p is None: return F(0)
        if p!=i: A[p],A[i]=A[i],A[p]; ans=-ans
        v=A[i][i]; ans*=v
        for k in range(i+1,n):
            if A[k][i]:
                t=A[k][i]/v
                for j in range(i+1,n): A[k][j]-=t*A[i][j]
    return ans
def all_tn(M):
    n=len(M); ntests=0
    for k in range(1,n+1):
        for I in combinations(range(n),k):
            for J in combinations(range(n),k):
                if any(i<j for i,j in zip(I,J)): continue
                v=det([[M[i][j] for j in J] for i in I])
                assert v>=0,(I,J,v)
                ntests+=1
    return ntests
def verify(q,d,z,x,c,tuned=False,N=7):
    R=polys([d*q**i for i in range(N)],N)
    r=polys([x]+[d*q**i for i in range(N)],N)
    K=[coeff(translate(deriv_add(p,q,c),z),r,N) for p in r]
    NN=[coeff(p,R,N) for p in r]
    assert all(NN[i][j]==(F(1) if i==j else x-d*q**(i-1) if i==j+1 else F(0)) for i in range(N) for j in range(N))
    if tuned:
        assert d==c*q
        S=polys([z+c]+[z+d*q**i for i in range(N)],N)
        assert all(translate(deriv_add(p,q,c),z)==S[i] for i,p in enumerate(R))
        T=[coeff(p,r,N) for p in S]
        assert K==product(NN,T)
    else:
        M=[[F(1) if i==j else c*(1-q**i) if i==j+1 else F(0) for j in range(N)] for i in range(N)]
        T=[coeff(translate(p,z),r,N) for p in R]
        assert K==product(product(NN,M),T)
    return all_tn(K)+all_tn(T)
if __name__=='__main__':
    checks=cases=0
    for q in map(F,['1/10','1/3','1/2','2/3','3/4','9/10']):
        for rr in range(1,8):
            delta=1-q**rr
            if delta<q: continue
            for s in range(rr):
                d=F(2);z=delta*d;x=z+d*q**s
                for c in [F(0),F(2),F(9)]:
                    checks+=verify(q,d,z,x,c,N=6);cases+=1
            c=F(3);d=c*q;z=delta*d;x=c+z
            checks+=verify(q,d,z,x,c,True,N=6);cases+=1
        c=F(3);d=c*q
        for extra in [F(0),F(1,7),F(2)]:
            z=d+extra;x=c+z
            checks+=verify(q,d,z,x,c,True,N=6);cases+=1
    q=F(1,2);c=F(2);z=F(1);x=F(5,2);d=x-z
    r=polys([x]+[d*q**i for i in range(5)],6)
    assert coeff(translate(deriv_add(r[5],q,c),z),r,6)[1]==-F(105,1024)
    print(f'PASS: {cases} factorizations, {checks} exact TN minors; unmatched-root negative entry -105/1024')
