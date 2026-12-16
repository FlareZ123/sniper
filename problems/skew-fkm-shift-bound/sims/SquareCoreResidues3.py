#!/usr/bin/env python3
"""Exact degree-preserving certificates for (a,3,3,1^b)/(1).

Arms r=a-1,s=b+2>=2. The analytic tail starts at max(r,s)=64.
The finite boundary has 1953 pairs 2<=S<=R<=63.
"""
from math import comb, factorial, prod
from NearHookResidues3 import parameters, chain, evaluate
from LCoreResidues3 import digits, esym, cubic_rows


def polynomial_part(r,s):
    R,S=max(r,s),min(r,s)
    assert S>=2
    D,M,A=parameters(R,S)
    n=R+S; p=n+4; K=max(R,4)-1
    P=p*(p-1)*(p-2); B=comb(n,S)
    Z=P*(n+1)*B//12
    GR=p*(p-1)//2*comb(n+2,S)
    GS=p*(p-1)//2*comb(n+2,R)
    J=comb(p,R+2)
    d=P//3*D-3*Z+GR+GS-J
    e=P//6*(9*D+2*M)-14*Z+(R+2)*GR+(S+2)*GS-(n-2)*J
    f=P//6*(13*D+9*M+2*sum(A))-21*Z+(2*R-1)*GR+(2*S-1)*GS-(R*S-2*n+1)*J
    g=P//6*(6*D+13*M+sum((9-2*k)*a for k,a in enumerate(A)))-10*Z-(R+2)*GR-(S+2)*GS-(n-2*R*S)*J
    c=P*M+P//6*sum((13-9*k+2*k*k)*a for k,a in enumerate(A))-2*R*GR-2*S*GS-R*S*J
    H=[P//6*(1-k)*(2-k)*(3-2*k)*a for k,a in enumerate(A)]
    return K,[d,e,f,g,c],H


def residue_rows(r,s):
    K,pp,H=polynomial_part(r,s)
    rows=[]; got=[0]*len(H)
    for k,A in enumerate(H):
        if not A: continue
        assert (k==0 and A>0) or (k>=3 and A<0)
        z=K if not k else k
        for m,w in digits(abs(A),z,5):
            v=w if not k else tuple(k-i for i in w)
            assert len(v)==5 and 0<=min(v)<=max(v)<=K and m>0
            rows.append((k,m,v))
            got[k]+=m*prod(i-k for i in v)
            c=0
            for j in range(5):
                c=esym(v,j)-k*c; pp[j]-=m*c
    assert got==H
    return K,pp,rows


def quartic_rows(K,U,E,F,G,C):
    original=(U,E,F,G,C)
    rows=list(digits(C,K,4))
    for m,w in rows:
        U-=m; E-=m*esym(w,1); F-=m*esym(w,2); G-=m*esym(w,3)
    rows += [(m,(0,)+w) for m,w in cubic_rows(K,U,E,F,G)]
    assert all(m>0 and len(w)==4 and 0<=min(w)<=max(w)<=K for m,w in rows)
    assert tuple(sum(m*esym(w,k) for m,w in rows) for k in range(5))==original
    return rows


def compressed(r,s):
    K,pp,rr=residue_rows(r,s)
    return K,rr,quartic_rows(K,*pp)


def certificate(r,s):
    R,S=max(r,s),min(r,s)
    K,rr,cc=compressed(R,S)
    long=tuple(range(R)); short=tuple(range(S))
    words=[(m,long+short[:k]+short[k+1:]+w) for k,m,w in rr]
    words += [(m,long+short+w) for m,w in cc]
    assert all(m>0 and len(w)==r+s+4 and 0<=min(w)<=max(w)<=K for m,w in words)
    return words


def value(t,r,s,comp):
    if t==0: return 0
    _,rr,cc=comp
    base=prod(t+i for i in range(r))*prod(t+i for i in range(s))
    return sum(m*(base//(t+k))*prod(t+i for i in w) for k,m,w in rr) + \
           base*sum(m*prod(t+i for i in w) for m,w in cc)


def literal(t,r,s):
    """Sum the literal core label counts, with cached prefix moments.

    Core bottom/top labels x,w have 1<=x<=w<=t. The two middle
    labels independently range from x to w. Summing each arm count
    over that interval gives a function linear in v=t-w plus a
    chain term at v-1. Prefix moments evaluate the double sum in O(t)
    arithmetic operations without using the residue/telescoping identity.
    """
    fr,fs=chain(t,r),chain(t,s)
    fa=[chain(u,r) for u in range(t)]
    fb=[chain(u,s) for u in range(t)]
    pa=pb=pva=pvb=pab=total=0
    for u in range(t):
        if u:
            aa,bb=fa[u-1],fb[u-1]
            pa+=aa; pb+=bb; pva+=u*aa; pvb+=u*bb; pab+=aa*bb
        a=(u+1)*fr-(t+1)*fa[u]; b=fa[u]-fr
        c=(u+1)*fs-(t+1)*fb[u]; d=fb[u]-fs
        z=t-u
        total+=(u+1)*a*c+(a*d+b*c)*u*(u+1)//2+b*d*u*(u+1)*(2*u+1)//6
        total+=z*(a*pb+b*pvb+c*pa+d*pva)+z*z*pab
    return factorial(r+s+4)*total


def brute(t,r,s):
    fr,fs=chain(t,r),chain(t,s)
    return factorial(r+s+4)*sum(
        (fr-chain(t-x,r)-x*chain(t-y,r-1))*(fs-chain(t-x,s)-x*chain(t-z,s-1))
        for x in range(1,t+1) for w in range(x,t+1)
        for y in range(x,w+1) for z in range(x,w+1))


def main():
    shapes=evals=direct=0
    for R in range(2,64):
        for S in range(2,R+1):
            comp=compressed(R,S); words=certificate(R,S)
            n=R+S+4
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
    for R in (64,70,100,200,500,1000):
        for S in sorted({2,3,4,5,R//2,R-1,R}):
            compressed(R,S); stress+=1
    print(f'{stress} large exact budget checks')
    for R,S in ((64,2),(64,3),(64,4),(64,64),(70,7),(100,20)):
        comp=compressed(R,S)
        for t in (0,1,2,3,6,9):
            assert value(t,R,S,comp)==literal(t,R,S)
    print('36 further exact literal evaluations; all degree/cap/residue checks PASS')

if __name__=='__main__':
    main()
