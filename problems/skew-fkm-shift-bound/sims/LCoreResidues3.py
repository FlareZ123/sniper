#!/usr/bin/env python3
"""Exact sharp-cap construction for (a,3,2,1^b)/(1), two arms r,s>=2.

The analytic proof handles R=max(r,s)>=56. Symmetry reduces the finite
boundary to 2<=S<=R<=55 (1485 ordered-by-size pairs).
"""
from math import comb, factorial, prod
from itertools import combinations
from NearHookResidues3 import parameters, chain, evaluate
from TwoInteriorResidues3 import quadratic_rows


def polynomial_part(r,s):
    R,S=max(r,s),min(r,s)
    assert S>=2
    D,M,AA=parameters(R,S)
    n=r+s; p=n+3; K=max(R,3)-1
    P=p*(p-1); B=comb(n,S)
    Z=P*(n+1)*B//6
    GR=p*comb(n+2,S); GS=p*comb(n+2,R)
    d=P*D-4*Z+GR+GS
    e=P*(2*D+M)-9*Z+R*GR+S*GS
    f=P*(D+2*M+sum(AA))-5*Z-GR-GS
    c=P*(M+sum((2-k)*a for k,a in enumerate(AA)))-R*GR-S*GS
    H=[P*(1-k)**2*a for k,a in enumerate(AA)]
    return K,d,e,f,c,H


def digits(A,z,m):
    """Products of m shifts, whose total constant term is A, using radix z."""
    assert A>=0 and z>=1 and m>=1
    q,rem=divmod(A,z**m)
    if q: yield q,(z,)*m
    for j in range(m-1,-1,-1):
        a,rem=divmod(rem,z**j)
        if a: yield 1,(z,)*j+(1,)*(m-1-j)+(a,)
    assert rem==0


def esym(w,k):
    return sum(prod(x) for x in combinations(w,k))


def local_part(k,w):
    a,b,c=esym(w,1),esym(w,2),esym(w,3)
    return (1,a-k,b-k*a+k*k,c-k*b+k*k*a-k**3)


def residue_rows(r,s):
    K,U,E,F,C,AA=polynomial_part(r,s)
    rows=[]; got=[0]*len(AA)
    for k,A in enumerate(AA):
        if not A: continue
        assert A>0 and k!=1
        z=K if not k else k
        for m,w in digits(A,z,4):
            v=w if not k else tuple(k-i for i in w)
            assert len(v)==4 and 0<=min(v)<=max(v)<=K and m>0
            rows.append((k,m,v))
            got[k]+=m*prod(i-k for i in v)
            _,e,f,c=local_part(k,v)
            U-=m; E-=m*e; F-=m*f; C-=m*c
    assert got==AA
    return K,U,E,F,C,rows


def cubic_rows(K,U,E,F,C):
    original=(U,E,F,C)
    rows=list(digits(C,K,3))
    for m,w in rows:
        U-=m; E-=m*esym(w,1); F-=m*esym(w,2)
    rows += [(m,(0,)+w) for m,w in quadratic_rows(K,U,E,F)]
    assert all(m>0 and len(w)==3 and 0<=min(w)<=max(w)<=K for m,w in rows)
    assert tuple(sum(m*esym(w,k) for m,w in rows) for k in range(4))==original
    return rows


def compressed(r,s):
    K,U,E,F,C,rows=residue_rows(r,s)
    return K,rows,cubic_rows(K,U,E,F,C)


def certificate(r,s):
    R,S=max(r,s),min(r,s)
    K,rr,cc=compressed(r,s)
    long=tuple(range(R)); short=tuple(range(S))
    words=[(m,long+short[:k]+short[k+1:]+w) for k,m,w in rr]
    words += [(m,long+short+w) for m,w in cc]
    assert all(m>0 and len(w)==r+s+3 and 0<=min(w)<=max(w)<=K for m,w in words)
    return words


def value(t,r,s,comp):
    """Evaluate the actual words with their two common chain factors cached."""
    if t==0: return 0  # both chain factors contain t, at most one removed
    _,rr,cc=comp
    base=prod(t+i for i in range(r))*prod(t+i for i in range(s))
    return sum(m*(base//(t+k))*prod(t+i for i in w) for k,m,w in rr) + \
           base*sum(m*prod(t+i for i in w) for m,w in cc)


def literal(t,r,s):
    """Count labels of all three core cells, summing the two upper labels.

    The suffix sums below enumerate their possible labels; no residue
    formula or hockey-stick collapse is used.
    """
    fr,fs=chain(t,r),chain(t,s)
    fa=[chain(t-x,r) for x in range(t+1)]
    fb=[chain(t-x,s) for x in range(t+1)]
    ha=[0]*(t+2); hb=[0]*(t+2)
    for y in range(t,-1,-1):
        ha[y]=ha[y+1]+chain(t-y,r-1)
        hb[y]=hb[y+1]+chain(t-y,s-1)
    return factorial(r+s+3)*sum(
        ((t-x+1)*(fr-fa[x])-x*ha[x])*((t-x+1)*(fs-fb[x])-x*hb[x])
        for x in range(1,t+1))


def brute(t,r,s):
    fr,fs=chain(t,r),chain(t,s)
    return factorial(r+s+3)*sum(
        (fr-chain(t-x,r)-x*chain(t-y,r-1))*(fs-chain(t-x,s)-x*chain(t-z,s-1))
        for x in range(1,t+1) for y in range(x,t+1) for z in range(x,t+1))


def main():
    shapes=evals=direct=0
    for R in range(2,56):
        for S in range(2,R+1):
            comp=compressed(R,S)
            words=certificate(R,S)
            n=R+S+3
            for t in range(n+1):
                assert value(t,R,S,comp)==literal(t,R,S),(R,S,t)
                evals+=1
            shapes+=1
            if R<=7:
                for t in range(n+1):
                    assert evaluate(words,t)==literal(t,R,S)==brute(t,R,S)
                    direct+=1
    print(f'{shapes} finite boundary pairs; {evals} exact literal evaluations; '
          f'{shapes} whole-polynomial comparisons; {direct} extra fully literal checks')
    stress=0
    for R in (56,64,100,200,500,1000):
        for S in sorted({2,3,4,5,R//2,R-1,R}):
            compressed(R,S); stress+=1
    print(f'{stress} large exact budget checks')
    for R,S in ((56,2),(56,3),(56,4),(56,56),(70,7),(100,20)):
        comp=compressed(R,S)
        for t in (0,1,2,3,6,9):
            assert value(t,R,S,comp)==literal(t,R,S)
    print('36 further exact literal evaluations; all degree/cap/residue checks PASS')

if __name__=='__main__':
    main()
