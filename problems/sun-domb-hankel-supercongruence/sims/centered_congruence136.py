#!/usr/bin/env python3
"""Exact finite diagnostics for the centered-Domb determinant reduction.
No primality or determinant congruence is assumed outside the tested range.
"""
from math import comb, isqrt

def primes(N):
    sieve=bytearray(b"\x01")*(N+1)
    sieve[:2]=b"\x00\x00"
    for p in range(2,isqrt(N)+1):
        if sieve[p]:
            sieve[p*p:N+1:p]=b"\x00"*(((N-p*p)//p)+1)
    return [p for p in range(2,N+1) if sieve[p]]

def invseries(A,N,p):
    V=[pow(A[0],-1,p)]
    for n in range(1,N+1):
        V.append(-V[0]*sum(A[i]*V[n-i] for i in range(1,min(n+1,len(A))))%p)
    return V

def reduction(p):
    if p%3==2:
        return 0
    q=p*p
    m=(p-1)//3;s=(p-1)//2
    c=[1]
    for k in range(1,s+1):
        c.append(c[-1]*(2*k)*(2*k-1)*(3*k)*(3*k-1)*(3*k-2)*pow(k,-5,q)%q)
    assert c[m]%p!=0 and all(v%p==0 for v in c[m+1:])
    V=invseries(list(reversed(c[:m+1])),s-m,p)
    correction=sum(j*c[m+j]*V[j] for j in range(1,s-m+1))%q
    return (-1)**((p-1)//2)*pow(pow(4,m,q)*c[m],p,q)*(1-3*correction)%q

def target(p):
    if p%3==2:return 0
    for y in range(1,isqrt(p//3)+1):
        x=isqrt(p-3*y*y)
        if x*x+3*y*y==p:
            return (-1)**((p-1)//2)*(4*x*x-2*p)%(p*p)
    raise AssertionError(("missing representation",p))

def domb(n):
    return sum(comb(n,k)**2*comb(2*k,k)*comb(2*n-2*k,n-k) for k in range(n+1))

def detmodp2(A,p):
    q=p*p;n=len(A)
    A=[[x%q for x in row] for row in A];d=1
    for k in range(n):
        pos=next(((i,j) for i in range(k,n) for j in range(k,n) if A[i][j]%p),None)
        if pos is None:
            return 0 if n-k>=2 else d*A[k][k]%q
        i,j=pos
        if i!=k:A[i],A[k]=A[k],A[i];d=-d
        if j!=k:
            for row in A:row[j],row[k]=row[k],row[j]
            d=-d
        v=A[k][k];d=d*v%q
        vi=pow(v,-1,q)
        for i in range(k+1,n):
            w=A[i][k]*vi%q
            for j in range(k+1,n):
                A[i][j]=(A[i][j]-w*A[k][j])%q
    return d%q

def centered(n,ds):
    return sum(comb(n,k)*(-4)**(n-k)*ds[k] for k in range(n+1))
def centered_formula(n):
    return sum(comb(2*k,k)**2*comb(3*k,k)*comb(k,n-2*k)*4**(n-2*k)
               for k in range((n+2)//3,n//2+1))

def main():
    ps=[p for p in primes(3000) if p>3]
    for p in ps:
        assert reduction(p)==target(p),p
    print("Reduction versus quadratic-form target:",len(ps),"primes <=3000 PASS")
    small=[p for p in ps if p<=67]
    for p in small:
        ds=[domb(n) for n in range(2*p-1)]
        for n in range(2*p-1):assert centered(n,ds)==centered_formula(n),(p,n)
        actual=detmodp2([[ds[i+j] for j in range(p)] for i in range(p)],p)
        assert actual==reduction(p),(p,actual,reduction(p))
    print("Full Hankel determinant and exact centered identity:",len(small),"primes <=67 PASS")
if __name__=="__main__":main()
