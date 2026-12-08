#!/usr/bin/env python3
"""Exact diagnostics for odd cyclic punctured singleton classification.
Literal DP is independent of Fourier proof; larger orders use the exact
subset-count Ramanujan formula and force/exclude inversion. No floats.
"""
from math import gcd, comb, prod
from functools import reduce


def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]


def prime_factors(n):
    out=[]
    d=2
    while d*d<=n:
        if n%d==0:
            out.append(d)
            while n%d==0:n//=d
        d+=1
    if n>1:out.append(n)
    return out


def phi(n):
    v=n
    for p in prime_factors(n):v=v//p*(p-1)
    return v


def mobius(n):
    ps=prime_factors(n)
    return (-1)**len(ps) if prod(ps)==n else 0


def ramanujan(d,x):
    return sum(a*mobius(d//a) for a in divisors(gcd(d,x)))


def binom(n,k):return comb(n,k) if 0<=k<=n else 0


def expected(n,k,x):
    ps=prime_factors(n);g=reduce(gcd,(p-1 for p in ps))
    return x==0 and (k<ps[0] or k%((n-1)//g)==0)


def literal(n):
    K=(n-1)//2; xs=[0]+divisors(n)[:-1]
    F=[[0]*n for _ in range(K+1)]; F[0][0]=1
    for z in range(1,n):
        for k in range(min(z,K),0,-1):
            prev=F[k-1]; cur=F[k]
            for s in range(n):cur[(s+z)%n]+=prev[s]
    good={(k,x) for k in range(2,K+1) for x in xs}
    baseline={}
    for z in range(1,n):
        prev=[0]*n;prev[0]=1
        for k in range(2,K+1):
            cur=[F[k-1][s]-prev[(s-z)%n] for s in range(n)]
            for x in xs:
                key=(k,x)
                if key not in good:continue
                count=cur[(x-z)%n]
                if z==1:baseline[key]=count
                elif count!=baseline[key]:good.remove(key)
            prev=cur
    assert good=={(k,x) for k in range(2,K+1) for x in xs if expected(n,k,x)},(n,good)
    assert all(baseline[key]>0 for key in good),(n,good)
    return (K-1)*len(xs),len(good)


def averaged_and_exact(n):
    K=(n-1)//2; ds=divisors(n); nontriv=ds[1:]; xs=[0]+ds[:-1]
    ph={d:phi(d) for d in ds}; c={x:{d:ramanujan(d,x) for d in ds} for x in xs}
    for x in xs:
        for d in ds:
            assert c[x][d]==ramanujan(d,gcd(n,x))
    U={d:[0] for d in nontriv}
    for d in nontriv:
        for a in range(1,d):U[d].append(U[d][-1]+(gcd(a,d)==1))
    multiples={d:[e for e in nontriv if e%d==0] for d in nontriv}
    # Exact counts F_j(s) via all Ramanujan sums, indexed by gcd(n,s).
    F=[]
    for j in range(K+1):
        terms={d:(-1)**(j+j//d)*comb(n//d-1,j//d) for d in ds}
        row={}
        for x in xs:
            numerator=sum(c[x][d]*terms[d] for d in ds)
            v,rem=divmod(numerator,n); assert rem==0 and v>=0
            row[gcd(n,x)]=v
        F.append(row)
    gcds=[gcd(n,x) for x in range(n)]
    def incidence(k,x,z):
        return sum((-1)**(i-1)*F[k-i][gcds[(x-i*z)%n]] for i in range(1,k+1))
    nchecks=0;survivors=0;nonzero_survivors=0;positives=0
    for k in range(2,K+1):
        H={}
        for e in nontriv:
            m=n//e;s,r=divmod(k,e)
            for d in nontriv:
                if e%d:continue
                t=r*d//e
                H[e,d]=U[d][t] if m==1 else (-1)**s*(U[d][t]*comb(m-1,s)-ph[d]*binom(m-2,s-1))
        for x in xs:
            nchecks+=1
            avg_ok=all(ph[n]*sum(c[x][e]*H[e,d] for e in multiples[d])==ph[d]*c[x][n]*U[n][k] for d in nontriv[:-1])
            want=expected(n,k,x)
            if not avg_ok:
                assert not want,(n,k,x,'average failure')
                continue
            survivors+=1;nonzero_survivors+=(x!=0)
            I=incidence(k,x,1)
            # At x=0 all gcd classes are single automorphism orbits.
            # For nonzero x use every point until an actual differing count.
            zs=ds[1:-1] if x==0 else range(2,n)
            actual=I>0 and all(incidence(k,x,z)==I for z in zs)
            assert actual==want,(n,k,x,'exact incidence failure',actual,want)
            positives+=actual
    return nchecks,survivors,nonzero_survivors,positives


if __name__=='__main__':
    counts=[0,0]
    for n in list(range(5,102,2))+[125,169,243,343]:
        x,y=literal(n);counts[0]+=x;counts[1]+=y
    print('literal tests and positive designs:',*counts,flush=True)
    counts=[0]*4
    orders=list(range(5,702,2))+[729,825,945,1001,1155,1365,1575,1729,2025,2401,2835,3125]
    for n in orders:
        out=averaged_and_exact(n)
        counts=[a+b for a,b in zip(counts,out)]
    print('average-screen tests, survivors, nonzero survivors, exact positives:',*counts,flush=True)
