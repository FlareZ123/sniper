#!/usr/bin/env python3
"""Independent exact product recurrence for locally colored forest/tree counts.
F = product over tree weights (1-x^w)^(-t_w).
B = product over positive forest weights (1-v*x^w)^(-f_w).
Each update multiplies by a truncated binomial factor, rather than using
logarithmic differentiation or the candidate's cycle-index recurrence.
"""
from fractions import Fraction as Q
from math import comb, factorial

def counts(N,m):
    m=min(m,N)
    f=[0]*(N+1); f[0]=1
    t=[0]*(N+2); t[1]=1
    g=[[0]*(N+1) for _ in range(m+1)];g[0][0]=1
    for w in range(1,N+1):
        coeff=[comb(t[w]+k-1,k) for k in range(1,N//w+1)]
        for n in range(N,w-1,-1):
            f[n]+=sum(coeff[k-1]*f[n-k*w] for k in range(1,n//w+1))
        coeff=[comb(f[w]+k-1,k) for k in range(1,min(m,N//w)+1)]
        for n in range(N,w-1,-1):
            for k in range(1,min(m,n)+1):
                g[k][n]+=sum(coeff[j-1]*g[k-j][n-j*w]
                              for j in range(1,min(k,n//w,len(coeff))+1))
        t[w+1]=sum(g[k][w] for k in range(1,min(m,w)+1))
    return f,t

def exp_bound(z,d=14):
    return sum(z**i/Q(factorial(i)) for i in range(d+1))+z**(d+1)/factorial(d+1)/(1-z/(d+2))

def H_bound(a,x):
    return sum(v*(sum(x**(j*k)/k for k in range(2,7)) + x**(7*j)/(7*(1-x**j))) for j,v in enumerate(a,1))

def reserve(a,ks):
    by={}
    for s,k in enumerate(ks,1):by[s*k+1]=by.get(s*k+1,0)+3*a[s]
    assert all(j>5 and a[j]>=3*a[j-1]+r for j,r in by.items())
    return 1+sum((k-1)*s*a[s] for s,k in enumerate(ks,1))

def check():
    N=99; grow=upper=lower=0; minratio=None
    for m in range(3,N+1):
        f,t=counts(N,m)
        assert f[:5]==[1,1,2,5,14] and f[5]>=41
        assert t[1:5]==[1,1,3,8]
        assert reserve(t,(6,3,2,2))==51
        assert reserve(f,(5,3,2,2))==84
        for n in range(5,87):
            assert f[n+1]>=3*f[n] and t[n+1]>=3*t[n];grow+=2
        for n in range(46):
            assert t[n+1]<3*f[n];upper+=1
        for n in range(11,N+1):
            assert t[n+1]>2*f[n];lower+=1
            rat=Q(t[n+1],f[n]);minratio=rat if minratio is None else min(minratio,rat)
        if m==3:
            r=Q(39,10)
            assert all(100*f[n]>=r**n for n in range(100))
            assert 2*sum(f[j]/r**(j+1) for j in range(28))>1
        if m%10==0:print('cap',m,'PASS',flush=True)
    S=[[1]]
    for n in range(1,60):
        S.append([0]+[j*(S[-1][j] if j<len(S[-1]) else 0)+S[-1][j-1] for j in range(1,n+1)])
    for k in range(36,60):
        N=k-1
        moments=[sum(s*k**j for j,s in enumerate(row)) for row in S[:N+1]]
        sh=lambda s:sum(comb(N,i)*s**(N-i)*moments[i] for i in range(N+1))
        assert 200*sh(3)>=601*sh(1)
    q=Q(1743,1000);assert (1+1/(60*q+1))**59>q and q*q-q/60>Q(601,200)
    r=Q(1,5);a=(1,2,5,14,Q(985,2));b=(1,1,3,8,Q(915,4));R=Q(2,5)
    assert sum(a[j-1]*r**j for j in range(1,6))==Q(1,2)
    assert sum(b[j-1]*r**j for j in range(1,6))==Q(7,20)
    assert Q(5,4)**5<Q(7,4)**2 and Q(5,4)**7<Q(3,2)**4
    assert H_bound(a,Q(1,3))<Q(19,200) and H_bound(a,R)<Q(1,5)
    assert H_bound(b,R)<Q(3,20)
    for z,bnd in [(Q(219,200),Q(299,100)),(Q(1,5),Q(5,4)),(Q(1),Q(3)),(Q(3,20),Q(7,6)),(Q(1,2),Q(5,3)),(Q(103,90),Q(16,5))]:assert exp_bound(z)<bnd
    assert Q(5,4)*Q(3**5,41)*(1+3*sum(a[j-1]*R**j for j in range(1,5)))<40
    assert 40*Q(5,6)**46<Q(1,100)
    assert Q(7,6)*(1+Q(5,6)*sum(Q(64,25)**k/k for k in range(1,36)))<10**13
    assert 801*100*10**13*Q(25,39)**100<1
    print('caps=97 growth=',grow,'upper=',upper,'lower=',lower,'minimum finite lower ratio=',minratio,'PASS')
    print('independent Touchard moments, rational tail and bootstrap PASS')

def compact_check():
    # Cap monotonicity brackets every m>=5 by m=5 and m>=99.
    # For weight <=99 no vertex has more than 99 nonempty groups.
    N=99
    data={m:counts(N,m) for m in (3,4,5,N)}
    for a,b in ((3,3),(4,4),(5,N)):
        f,t=data[a];F,T=data[b]
        for lo,hi,ks in ((t,T,(6,3,2,2)),(f,F,(5,3,2,2))):
            by={}
            for s,k in enumerate(ks,1):by[s*k+1]=by.get(s*k+1,0)+3*hi[s]
            assert all(lo[j]>=3*hi[j-1]+r for j,r in by.items())
        assert all(f[n+1]>=3*F[n] and t[n+1]>=3*T[n] for n in range(5,87))
        assert all(T[n+1]<3*f[n] for n in range(46))
        assert all(t[n+1]>2*F[n] for n in range(11,N+1))
    print('four-sequence cap bracket PASS; 492 growth, 138 upper, 267 lower comparisons')

if __name__=='__main__':
    check()
    compact_check()
