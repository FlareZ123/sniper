#!/usr/bin/env python3
"""Exact supplementary checks for Agent 1's beta-permutation theorem."""
from fractions import Fraction as Q
from math import comb, factorial
from random import Random


def beta(a,b):
    return Q(factorial(a-1)*factorial(b-1),factorial(a+b-1))


def kernel(a,b,c,h,e,i,j):
    D=a+b+c+h
    assert c in (0,1) and e in (0,1) and D>=e+2
    if h==0:
        def pos(k,n):
            return comb(k+n-1,n) if k else int(n==0)
        return pos(b,i)*pos(a,j)*beta(i+j+e+1,D-e-1)
    return sum((-1)**k*comb(h+k-1,k)*comb(b+h+i-1,i-k)
               *comb(a+h+j-1,j-k)*beta(i+j-k+e+1,D-e+k-1)
               for k in range(min(i,j)+1))


def rook(m,n,L,R,pad=0):
    """Linear coefficient by exact increasing-rook DP and natural labels."""
    K=min(m,n)
    dp=[[0]*(K+1) for _ in range(n+1)]
    for z in dp:
        z[0]=1
    for i in range(m):
        nd=[[0]*(K+1) for _ in range(n+1)]
        nd[0][0]=1
        for j in range(1,n+1):
            nd[j][0]=1
            ok=L[i]<j<=n-R[i]
            for s in range(1,min(i+1,j)+1):
                nd[j][s]=dp[j][s]+nd[j-1][s]-dp[j-1][s]+ok*dp[j-1][s-1]
        dp=nd
    D=m+n+pad
    return sum(Q((-1)**s*dp[n][s],comb(D-1,s)) for s in range(K+1))/D


def opposite(m,n,a,b,c,d,pad=0):
    return rook(m,n,[b if i>=a else 0 for i in range(1,m+1)],
                [n-d+1 if i<=c else 0 for i in range(1,m+1)],pad)


def overlap_kernel(lengths,pad,zero):
    # X,U,Z,Y,V,W; leaf extraction of Y,U,W; internal zero specialization.
    p,k,q,j,v,l=lengths
    E=[(0,3,j+1),(0,4,1),(1,4,k+1),(2,4,1),(2,5,l+1)]
    x,y=[i for i in (0,2,4) if i!=zero]
    assert lengths[zero]==0
    a=b=c=0
    h=pad
    for u,w,t in E:
        if x in (u,w) and y in (u,w):c+=t
        elif x in (u,w):a+=t
        elif y in (u,w):b+=t
        else:h+=t
    return kernel(a,b,c,h,0,lengths[x],lengths[y])


def main():
    rng=Random(137)
    retained=0
    for _ in range(5000):
        a,b,h=[rng.randrange(8) for _ in range(3)]
        c,e=rng.randrange(2),rng.randrange(2)
        i,j=rng.randrange(15),rng.randrange(15)
        if a+b+c+h<e+2:continue
        val=kernel(a,b,c,h,e,i,j)
        assert val>=0,(a,b,c,h,e,i,j,val)
        retained+=1
    print('bivariate coefficient tests passed:',retained)
    for _ in range(1000):
        p,q,j,k,ell=[rng.randrange(10) for _ in range(5)]
        m=p+1+q;n=j+1+k
        val=rook(m,n,[0]*p+[j+1]*(q+1),[0]*m,ell)
        exp=kernel(j+1,q+1,1,ell,0,p,k)
        assert val==exp and val>0,(p,q,j,k,ell,val,exp)
    print('1000 padded single rectangle identities passed')
    for _ in range(500):
        p,q,j,k,ell=[rng.randrange(7) for _ in range(5)]
        m=p+1+q;n=j+1+k
        exp=kernel(j+1,q+1,1,ell,1,p,k)
        val=rook(m,n,[0]*m,[n-j]*(p+1)+[0]*q,ell)-rook(m,n,[0]*m,[0]*m,ell)
        assert val==exp and val>0,(p,q,j,k,ell,val,exp)
    print('500 strict deficit identities passed')
    for _ in range(1000):
        ar=[rng.randrange(7) for _ in range(6)]
        zero=rng.choice([0,2,4]);ar[zero]=0
        p,k,q,j,v,l=ar
        m=p+k+q+2;n=j+v+l+2;a=p+1;c=p+k+2;b=j+1;d=j+v+2
        ell=rng.randrange(8)
        val=opposite(m,n,a,b,c,d,ell);exp=overlap_kernel(ar,ell,zero)
        assert val==exp and val>0,(ar,ell,val,exp)
    print('1000 padded opposite rectangle kernel identities passed')
    for _ in range(1000):
        m,n=rng.randrange(1,20),rng.randrange(1,20)
        c,a=sorted((rng.randrange(1,m+1),rng.randrange(1,m+1)))
        b,d=sorted((rng.randrange(1,n+1),rng.randrange(1,n+1)))
        if a==c and b==d:continue
        ell=rng.randrange(8)
        L=[b if i>=a else 0 for i in range(1,m+1)]
        R=[n-d+1 if i<=c else 0 for i in range(1,m+1)]
        baseline=rook(m,n,[0]*m,[0]*m,ell)
        f1=rook(m,n,L,[0]*m,ell);f2=rook(m,n,[0]*m,R,ell)
        f=rook(m,n,L,R,ell)
        assert f1>baseline and f2>baseline and f==f1+f2-baseline,(m,n,a,b,c,d,ell)
    print('1000 disjoint-corner draws checked (excluding cyclic equality)')


if __name__=='__main__':
    main()
