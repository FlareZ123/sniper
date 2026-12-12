#!/usr/bin/env python3
"""Exact low-index certificates for the three Omega=4 residual shapes.
All primes and factorization loops use integer bounds. No numeric approximations.
"""
from math import isqrt, comb
from collections import Counter

def primes_upto(n):
    isprime=bytearray(b'\1')*(n+1);isprime[:2]=b'\0\0'
    for p in range(2,isqrt(n)+1):
        if isprime[p]: isprime[p*p:n+1:p]=b'\0'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if isprime[p]]

def phi_divs(factors):
    d={1:1}
    for p,a in factors:
        d={u*p**j:v*(1 if not j else (p-1)*p**(j-1)) for u,v in d.items() for j in range(a+1)}
    return d

def graph_stats(factors):
    n=1
    for p,a in factors:n*=p**a
    ph=phi_divs(factors);N=n-ph[n]-1
    E2=sum(ph[n//d]*(d-1-(d*d%n==0)) for d in ph if 1<d<n)
    assert E2%2==0
    return n,N,E2//2

def signed_rows_square(p,q):
    # p<q; tuple (sign/mass, shift, exponent of t)
    c=(p-1)*(q-1);F=c*(p+q);u=q*(q-1);v=p*(p-1)
    for sign,m in [(1,F+u),(1,F+v),(-1,F)]:
        yield sign,0,m
        yield sign*c,1,m
    yield p-1,1,p*(p-1)*q
    yield q-1,1,q*(q-1)*p

def signed_rows_repeated(p,q,r):
    # p repeated, q<r other primes
    a=p-1;b=q-1;c=r-1;P=p*a;F=P*(b+c)+a*b*c
    for x,s in [(P,1),(b*c,1),(0,-1)]:
        for y,t in [(a*b,1),(a*c,1),(0,-1)]:yield s*t,0,F+x+y
    for x,y in [(b,c),(c,b)]:
        m=b*c+a*x+a*b*c+P*x
        yield 1,0,m+x
        yield -1,0,m
    yield a,1,P*(1+b+c)

def signed_rows_free(p,q,r,s):
    a=[p-1,q-1,r-1,s-1];A=[a[1]*a[2]*a[3],a[0]*a[2]*a[3],a[0]*a[1]*a[3],a[0]*a[1]*a[2]];F=sum(A)
    for x,sgx in [(a[0]*a[1],1),(a[2]*a[3],1),(0,-1)]:
        for y,sgy in [(a[0]*a[2],1),(a[1]*a[3],1),(0,-1)]:
            for z,sgz in [(a[0]*a[3],1),(a[1]*a[2],1),(0,-1)]:yield sgx*sgy*sgz,0,F+x+y+z
    for i in range(4):
        m=F-A[i]+a[i]*(sum(a)-a[i]);yield 1,0,m+a[i];yield -1,0,m

def coefficients(rows,kmax):
    # exact binomial coefficient recurrence; aggregates duplicate rows
    rowmass=Counter()
    for c,r,d in rows:rowmass[r,d]+=c
    coeff=[0]*(kmax+1)
    for (r,d),c in rowmass.items():
        if not c:continue
        b=1
        for k in range(min(d,kmax-r)+1):
            coeff[k+r]+=c*b
            b=b*(d-k)//(k+1)
    return coeff

def checked(rows,kmax,N):
    rows=list(rows);D=max(r+d for c,r,d in rows if c>0)
    a=coefficients(rows,min(D,kmax+1))
    assert a[0]==1 and a[1]==N and all(v>0 for v in a)
    for k in range(1,len(a)-1):
        assert a[k]*a[k]>a[k-1]*a[k+1],(rows,k,a[k-1:k+2])
    return len(a)-2,D

def certify(factors,rows,K,force=False):
    n,N,E=graph_stats(factors)
    if not force and (K-2)*(2*N+8*E)<=N*N and 4*E*((K-1)**2-1)<N*(N+1):
        return 'early',0,n
    count,D=checked(rows,K-1,N)
    return 'exact',count,n

def run():
    # C = 4*tau(n)*(K-1)^2. Only n<C*least_prime^2 need testing.
    Cs,Ct,Cf=900,4800,43264
    P=primes_upto(Cf)
    from bisect import bisect_right
    counts={s:Counter() for s in ('square','repeated','free')}
    mx={s:Counter() for s in counts}
    def add(shape,factors,rows,K,force=False):
        key,c,n=certify(factors,rows,K,force);counts[shape][key]+=1;counts[shape]['indices']+=c;mx[shape][key]=max(mx[shape][key],n)
    # p^2 q^2: q^2<Cs, p<q. Special n=36 full check.
    ps=P[:bisect_right(P,isqrt(Cs-1))]
    for j,q in enumerate(ps):
        for p in ps[:j]:add('square',[(p,2),(q,2)],signed_rows_square(p,q),6 if (p,q)!=(2,3) else 18, (p,q)==(2,3))
    # p^2 q r. q<r. If p is least, q*r<Ct. If q least, p^2*r<Ct*q.
    for ip,p in enumerate(P):
        if p*p>=Ct:break
        for iq in range(ip+1,len(P)):
            q=P[iq]
            if q*q>=Ct:break
            maxr=(Ct-1)//q
            for r in P[iq+1:bisect_right(P,maxr)]:
                add('repeated',[(p,2),(q,1),(r,1)],signed_rows_repeated(p,q,r),11)
    for iq,q in enumerate(P):
        if q*q>=Ct:break
        for ip in range(iq+1,len(P)):
            p=P[ip]
            if p*p>=Ct:break
            maxr=(Ct*q-1)//(p*p)
            if maxr<=q:break
            for r in P[iq+1:bisect_right(P,maxr)]:
                if r!=p:add('repeated',[(p,2),(q,1),(r,1)],signed_rows_repeated(p,q,r),11)
    # pqrs: p<q<r<s, qrs<Cf*p. p^2<Cf.
    for ip,p in enumerate(P):
        if p*p>=Cf:break
        lim=Cf*p-1
        for iq in range(ip+1,len(P)):
            q=P[iq]
            if q**3>lim:break
            for ir in range(iq+1,len(P)):
                r=P[ir]
                if q*r*r>lim:break
                maxs=lim//(q*r)
                for s in P[ir+1:bisect_right(P,maxs)]:
                    add('free',[(p,1),(q,1),(r,1),(s,1)],signed_rows_free(p,q,r,s),27)
    for shape in counts:
        print(shape,dict(counts[shape]),'largest',dict(mx[shape]),flush=True)

if __name__=='__main__':run()
