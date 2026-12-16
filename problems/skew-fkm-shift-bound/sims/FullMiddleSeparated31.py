#!/usr/bin/env python3
from collections import Counter
from fractions import Fraction
from math import comb,factorial
from itertools import permutations,combinations_with_replacement
from SingletonOuterRow31 import ceildiv,mono,word_product,affine,wsum,wpoly,pscale,padd
from TwoMiddle31 import digit_quad


def cubic_const(A,W):
    u,w=divmod(W,A**3);v,w=divmod(w,A**2);j,h=divmod(w,A)
    return mono((A,A,A),u)+mono((A,A,v),bool(v))+mono((1,A,j),bool(j))+mono((1,1,h),bool(h))


def certificate(p,q,r):
    assert q>=3 and min(p,r)>=2*q
    N=p+q+r;a=p+r-q;A=a-1;m=min(p,r);M=max(p,r);s=m-q
    D=factorial(N)//(factorial(p)*factorial(q)*factorial(r))
    B1=D*q//(p+1);B2=D*q//(r+1);E=D*q*(q-1)//((p+1)*(r+1))
    C=factorial(N)//(factorial(a+2)*factorial(q-1)**2);assert C%q==0
    R=cubic_const(A,2*C);pol=wsum(R)
    assert pol[0]==2*C
    k=ceildiv(C*(3*q-2)//q+pol[1],A*A)
    Y=C*(q-3)//q+2*A*k;Z=k*A*A-C*(3*q-2)//q-pol[1]
    v,h=divmod(Z,A);S=mono((0,A,v),bool(v))+mono((0,1,h),bool(h));R+=S
    pol=wsum(R)
    assert pol[1]==k*A*A-C*(3*q-2)//q
    Yr=Y-pol[2]
    R+=word_product(mono((0,0)),affine(A,ceildiv(Yr,A),Yr))
    lead=C//q+k-sum(R.values())
    assert lead>=0
    R+=mono((0,0,0),lead)
    R=word_product(mono(tuple(range(a-s,a))),R)
    d=k
    for j in range(s):
        l,u=q+j,a-1-j
        dp=ceildiv(d*u,l);e=l*dp-u*d
        R+=word_product(mono((0,A,A)+tuple(range(q,l))+tuple(range(a-s,u))),affine(A,dp-d,e))
        d=dp
    X=D-B1-B2+E-d;Y=D-2*E-2*A*d;Z=B1+B2+E-A*A*d
    R+=word_product(mono((0,)+tuple(range(q,m))),digit_quad(A,X,Y,Z))
    G=tuple(range(M))+tuple(range(1,q))+tuple(range(2,q))
    out=word_product(mono(G),R)
    assert all(c>0 and len(w)==N and all(0<=i<=A for i in w) for w,c in out.items())
    return A,out


def literal_det(p,q,r):
    N=p+q+r;a=p+r-q
    la=(a,r,r);mu=(r-q,r-q,0)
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


def literal_count(p,q,r,t):
    top=list(combinations_with_replacement(range(1,t+1),p));bot=list(combinations_with_replacement(range(1,t+1),r));total=0
    for m in combinations_with_replacement(range(1,t+1),q):
        total+=sum(all(u[i]<=m[i] for i in range(q)) for u in top)*sum(all(m[i]<=v[r-q+i] for i in range(q)) for v in bot)
    return total


def main(limit):
    total=direct=terms=0
    for a in range(9,limit+1):
        for q in range(3,a//3+1):
            for p in range(2*q,a-q+1):
                r=a+q-p
                A,R=certificate(p,q,r)
                cert=wsum(R);want=literal_det(p,q,r)
                assert cert==want,(p,q,r,cert,want)
                if a<=12:
                    for t in (1,2,3):
                        assert sum(c*t**i for i,c in enumerate(cert))==factorial(p+q+r)*literal_count(p,q,r,t)
                        direct+=1
                total+=1;terms+=len(R)
    print(f'PASS {total} exact determinant/word identities, {direct} direct filling counts, {terms} compressed terms; widths 9..{limit}.')

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 42)
