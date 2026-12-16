#!/usr/bin/env python3
from collections import Counter
from fractions import Fraction
from itertools import permutations, combinations_with_replacement
from math import comb, factorial
from SingletonOuterRow31 import ceildiv, mono, word_product, affine, quadratic, wsum, wpoly, pscale,padd,pmul
from ThreeRowRibbon31 import certificate as ribbon


def digit_quad(A,X,Y,Z):
    assert min(X,Y,Z)>=0
    u,rs=divmod(Z,A*A);v,h=divmod(rs,A)
    R=mono((A,A),u)+mono((A,v),bool(v))+mono((1,h),bool(h))
    cost=2*A*u+(A+v)*bool(v)+(1+h)*bool(h)
    R+=word_product(mono((0,)),affine(A,X-sum(R.values()),Y-cost))
    return R


def certificate(p,r,x,y):
    """Middle length 2, both outer >=3, overlaps x,y in {1,2}."""
    assert min(p,r)>=3 and x in (1,2) and y in (1,2)
    if x==y==1:return ribbon(p,2,r)
    if x==2 and y==1:return certificate(r,p,1,2)
    N=p+r+2;a=N-x-y;A=a-1;m=min(p,r);M=max(p,r)
    if p==r==3:
        small={(1,2):{(0,0,0,0,1):7,(0,0,0,0,2):1,(0,0,0,1,2):2,(0,0,0,2,4):2,(0,0,0,4,4):3,(0,0,1,1,1):1,(0,0,1,1,3):44,(0,0,1,3,3):1,(0,0,3,3,3):4,(0,1,1,1,1):1,(1,1,1,1,1):164,(1,1,1,3,4):1,(1,2,2,2,2):1},
               (2,2):{(0,0,0,3,3):8,(0,0,2,3,3):8,(0,1,1,2,3):1,(0,1,1,3,3):2,(0,1,3,3,3):1,(1,1,1,1,3):66,(1,1,1,2,3):1,(1,1,2,2,3):11}}
        return A,word_product(mono((0,1,2)),Counter(small[x,y]))
    D=comb(N,2)*comb(p+r,p)
    if x==1:
        o=1;s=m-1;C=N
        B1=comb(N,r);B2=comb(N,p)*(r+2)
        c=lambda j:comb(a-1,j)
        K=C;J=K*c(s)
        R=word_product(mono(tuple(range(a-s,a))),Counter({(1,1,2):C,(0,0,1):2*C}))
        seed=mono((0,1,3),2)
        X=D-B1-B2-2*J;Y=D-B1*(p-1)-8*J;Z=B1*p+B2-6*J
    else:
        o=2;s=m-2;C=N*(N-1)
        B1=comb(N,r)*(p+2);B2=comb(N,p)*(r+2);E=comb(N,p+1)
        c=lambda j:comb(a,j+1)
        K=ceildiv(C,c(0));J=K*c(s)
        seed=mono((0,2,4))
        R=word_product(mono(tuple(range(a-s,a))),Counter({(1,1,2):C,(0,1,2):C//2})+mono((0,2,4),K*c(0)-C))
        X=D-B1-B2+E-J;Y=D-2*E-6*J;Z=B1+B2+E-8*J
    for j in range(s):
        cj,cp=c(j),c(j+1);l=o+j;u=a-1-j
        assert l*cp==u*cj and cp>=cj
        R+=word_product(seed,mono((0,)+tuple(range(o,l))+tuple(range(a-s,u)),K*(cp-cj)))
    R+=word_product(mono((0,)+tuple(range(o,m))),digit_quad(A,X,Y,Z))
    G=tuple(range(M))+tuple(range(1,o))
    out=word_product(mono(G),R)
    assert all(c>0 and len(w)==N and all(0<=i<=A for i in w) for w,c in out.items())
    return A,out


def literal_det(p,r,x,y):
    N=p+r+2;a=N-x-y
    la=(a,r+2-y,r);mu=(a-p,r-y,0)
    ans=(0,)*(N+1)
    for perm in permutations(range(3)):
        fac=factorial(N)*(-1)**sum(perm[i]>perm[j] for i in range(3) for j in range(i+1,3))
        word=[]
        for i,j in enumerate(perm):
            k=la[i]-mu[j]-i+j
            if k<0:break
            fac=Fraction(fac,factorial(k));word.extend(range(i-j,la[i]-mu[j]))
        else:
            assert len(word)==N and fac.denominator==1
            ans=padd(ans,pscale(wpoly(word),int(fac)))
    return ans


def literal_count(p,r,x,y,t):
    total=0
    top=list(combinations_with_replacement(range(1,t+1),p));bot=list(combinations_with_replacement(range(1,t+1),r))
    for m in combinations_with_replacement(range(1,t+1),2):
        total+=sum(all(u[i]<=m[2-x+i] for i in range(x)) for u in top)*sum(all(m[i]<=v[r-y+i] for i in range(y)) for v in bot)
    return total


def main(limit):
    total=direct=terms=0
    for s in range(6,limit+1):
        for p in range(3,s-2):
            r=s-p
            for x,y in [(1,1),(1,2),(2,1),(2,2)]:
                A,R=certificate(p,r,x,y)
                cert=wsum(R);want=literal_det(p,r,x,y)
                assert cert==want,(p,r,x,y,cert,want)
                if s<=10:
                    for t in (1,2,3):
                        assert sum(c*t**i for i,c in enumerate(cert))==factorial(s+2)*literal_count(p,r,x,y,t)
                        direct+=1
                total+=1;terms+=len(R)
    print(f'PASS {total} exact determinant/word identities, {direct} direct filling counts, {terms} compressed terms; outer sums 6..{limit}.')

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 28)
