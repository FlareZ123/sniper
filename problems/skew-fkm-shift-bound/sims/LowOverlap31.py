#!/usr/bin/env python3
"""Three-row skew diagrams, adjacent overlaps at most half each row length."""
from collections import Counter
from fractions import Fraction
from math import comb,factorial
from itertools import permutations,combinations_with_replacement
from SingletonOuterRow31 import ceildiv,mono,word_product,affine,wsum,wpoly,pscale,padd
from ThreeRowRibbon31 import certificate as ribbon


def H(k):return tuple(range(1,k))


def balance(A,hi,lo,x,y,d):
    """d' H_x H_y - d H_hi H_lo, allowed affine rounded exchanges."""
    assert hi+lo==x+y and lo<=min(x,y)<=max(x,y)<=hi and hi-1<=A
    out=Counter();s=min(x,y)-lo
    for j in range(s):
        l=lo+j;u=hi-1-j
        dp=ceildiv(d*u,l);e=l*dp-u*d
        common=H(lo+j)+H(hi-j-1)
        out+=word_product(mono(common),affine(A,dp-d,e));d=dp
    return d,out


def parameters(p,q,r,x,y):
    assert 1<=2*x<=min(p,q) and 1<=2*y<=min(q,r)
    N=p+q+r;a=N-x-y;P=p+q-x;R=q+r-y;A=a-1
    D=factorial(N)//(factorial(p)*factorial(q)*factorial(r))
    B1=factorial(N)//(factorial(P+1)*factorial(x-1)*factorial(r))
    B2=factorial(N)//(factorial(R+1)*factorial(y-1)*factorial(p))
    C=factorial(N)//(factorial(a+2)*factorial(x-1)*factorial(y-1))
    return N,a,A,P,R,D,B1,B2,C


def cycle_seed(A,C):
    Z=2*C;u,rs=divmod(Z,A*A);v,h=divmod(rs,A)
    R=mono((A,A),u)+mono((A,v),bool(v))+mono((1,h),bool(h))
    lam=2*A*u+(A+v)*bool(v)+(1+h)*bool(h)
    k=ceildiv(3*C+lam,A)
    e=A*k-3*C-lam
    R+=mono((0,e),bool(e));n=sum(R.values())
    assert n<=C+k
    R+=mono((0,0),C+k-n)
    return k,R


def certificate(p,q,r,x,y):
    N,a,A,P,R,D,B1,B2,C=parameters(p,q,r,x,y)
    if x==y==1:return ribbon(p,q,r)
    V0=H(p)+H(q)+H(r);V3=H(a)+H(x)+H(y)
    k,base=cycle_seed(A,C);k1=k//2;k2=k-k1
    out=word_product(mono(V3),base);spent=0
    for left,right,z,ov,other,merged,B,ki in [(p,q,r,x,y,P,B1,k1),(q,r,p,y,x,R,B2,k2)]:
        d,T=balance(A,a,other,merged,z,ki)
        out+=word_product(mono((0,A)+H(ov)),T)
        assert B>=A*d
        h=B+ceildiv(B,A)
        V=H(merged)+H(ov)+H(z)
        out+=word_product(mono((0,)+V),affine(A,h-B-d,B-A*d))
        Hc,T=balance(A,merged,ov,left,right,h)
        out+=word_product(mono((0,0)+H(z)),T)
        spent+=Hc
    assert spent<=D
    out+=mono((0,0)+V0,D-spent)
    out=word_product(mono((0,)),out)
    assert all(c>0 and len(w)==N and all(0<=i<=A for i in w) for w,c in out.items())
    return A,out


def literal_det(p,q,r,x,y):
    N=p+q+r;a=N-x-y
    la=(a,q+r-y,r);mu=(a-p,r-y,0)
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


def literal_count(p,q,r,x,y,t):
    top=list(combinations_with_replacement(range(1,t+1),p));bot=list(combinations_with_replacement(range(1,t+1),r));total=0
    for m in combinations_with_replacement(range(1,t+1),q):
        total+=sum(all(u[i]<=m[q-x+i] for i in range(x)) for u in top)*sum(all(m[i]<=v[r-y+i] for i in range(y)) for v in bot)
    return total


def shapes(limit):
    for a in range(4,limit+1):
        for x in range(1,a//2+1):
            for y in range(1,a//2+1):
                N=a+x+y
                for q in range(2*max(x,y),N-2*x-2*y+1):
                    for p in range(2*x,N-q-2*y+1):
                        r=N-p-q
                        yield p,q,r,x,y


def main(limit):
    total=direct=terms=0
    for p,q,r,x,y in shapes(limit):
        if x==y==1:continue
        A,R=certificate(p,q,r,x,y)
        cert=wsum(R);want=literal_det(p,q,r,x,y)
        assert cert==want,(p,q,r,x,y,cert,want)
        if p+q+r<=10:
            for t in (1,2,3):
                assert sum(c*t**i for i,c in enumerate(cert))==factorial(p+q+r)*literal_count(p,q,r,x,y,t)
                direct+=1
        total+=1;terms+=len(R)
    print(f'PASS {total} exact word certificates, {direct} direct filling counts, {terms} compressed terms; widths <= {limit}.')

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 21)
