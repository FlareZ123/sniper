#!/usr/bin/env python3
"""Three rows, outer length two, adjacent overlap one: integral words.
Run beside SingletonOuterRow31.py and ThreeRowRibbon31.py.
"""
from collections import Counter
from fractions import Fraction
from itertools import permutations, combinations_with_replacement
from math import comb, factorial
from SingletonOuterRow31 import ceildiv, mono, word_product, affine, quadratic, wsum, wpoly, pscale,padd
from ThreeRowRibbon31 import certificate as ribbon


def allocate_linear(A,Z):
    """Degree-three words with constant 0, linear coefficient Z."""
    u,s=divmod(Z,A*A);v,h=divmod(s,A)
    R=mono((0,A,A),u)+mono((0,A,v),bool(v))+mono((0,1,h),bool(h))
    return R,2*A*u+(A+v)*bool(v)+(1+h)*bool(h)


def cube_minimum(b,W,Z,large):
    if large:
        q,h=divmod(W,b)
        R=mono((1,1,b),q)+mono((1,1,h),bool(h))
    else:
        u,w=divmod(W,b**3);v,w=divmod(w,b**2);j,h=divmod(w,b)
        R=mono((b,b,b),u)+mono((b,b,v),bool(v))+mono((1,b,j),bool(j))+mono((1,1,h),bool(h))
    poly=wsum(R)
    assert poly[0]==W and Z>=poly[1]
    L,Y=allocate_linear(b,Z-poly[1]);R+=L
    return R,poly[2]+Y


def certificate(b,o,q):
    """Top length 2, top overlap 1; bottom two rows width b, overlap o."""
    r=b+o-q;N=b+o+2
    assert 1<=o<=min(q,r)<=max(q,r)<=b
    if o==1:
        return ribbon(2,q,r)
    A=b;m=min(q,r);s=m-o
    E=comb(N,r);C=comb(N,o-1)
    aq=q*(q+3)//2;bq=(q*q+q+4)//2;Ab=(b*b+5*b+4)//2
    G=tuple(range(max(q,r)))+tuple(range(1,o))
    if m==b:
        X=E*aq-C*Ab
        Y=(E*q+C*(b*b-b+10)//2-2*C)//b
        assert Y*b==E*q+C*(b*b-b+10)//2-2*C
        R=word_product(mono((b,)),quadratic(A,X,Y,2*C))
    else:
        b0=comb(N-3,o-1);bs=comb(N-3,m-1)
        Z=C*(b*b-b+10)//2;W=2*b*C
        R,Ymin=cube_minimum(b,W,Z,b>=20)
        L=max(0,ceildiv(Ymin-C*(b-3),b0));Y=C*(b-3)+L*b0
        R+=word_product(mono((0,0)),affine(A,ceildiv(Y-Ymin,b),Y-Ymin))
        lead=sum(R.values())
        K=ceildiv(C*Ab+lead,b0)
        R+=mono((0,0,0),K*b0-C*Ab-lead)
        X=E*aq-K*bs;Y=E*bq-L*bs;Z2=E*q
        u,rs=divmod(Z2,b*b);v,h=divmod(rs,b)
        R2=mono((b,b),u)+mono((b,v),bool(v))+mono((1,h),bool(h))
        Yleft=Y-2*b*u-(b+v)*bool(v)-(1+h)*bool(h)
        Xleft=X-sum(R2.values())
        R2+=word_product(mono((0,)),affine(A,Xleft,Yleft))
        for j in range(s):
            bj,bj1=comb(N-3,o-1+j),comb(N-3,o+j)
            l,u=o+j,b-1-j
            assert l*bj1==(u+1)*bj
            R=word_product(mono((u,)),R)
            Q=affine(A,bj1-bj,bj)
            R+=word_product(word_product(mono((0,0)+tuple(range(o,l))),affine(A,K,L)),Q)
        R+=word_product(mono((0,)+tuple(range(o,m))),R2)
    out=word_product(mono(G),R)
    assert all(c>0 and len(w)==N and all(0<=i<=A for i in w) for w,c in out.items())
    return A,out


def literal_det(b,o,q):
    r=b+o-q;N=b+o+2
    la=(b+1,b,r);mu=(b-1,b-q,0)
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


def literal_count(b,o,q,t):
    r=b+o-q
    total=0
    for u in combinations_with_replacement(range(1,t+1),q):
        top=sum(t-j+1 for j in range(1,u[-1]+1))
        total+=top*sum(all(u[i]<=v[r-o+i] for i in range(o)) for v in combinations_with_replacement(range(1,t+1),r))
    return total


def main(limit):
    total=direct=terms=0
    for b in range(1,limit+1):
        for o in range(1,b+1):
            for q in range(o,b+1):
                A,R=certificate(b,o,q)
                cert=wsum(R);want=literal_det(b,o,q)
                assert cert==want,(b,o,q,cert,want)
                if b<=6:
                    for t in (1,2,3):
                        assert sum(c*t**i for i,c in enumerate(cert))==factorial(b+o+2)*literal_count(b,o,q,t)
                        direct+=1
                total+=1;terms+=len(R)
    print(f'PASS {total} exact determinant/word identities, {direct} direct filling counts, {terms} compressed terms; lower widths 1..{limit}.')

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 24)
