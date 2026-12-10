#!/usr/bin/env python3
from collections import Counter
from fractions import Fraction
from itertools import permutations, combinations_with_replacement
from math import comb, factorial
from SingletonOuterRow31 import ceildiv, mono, word_product, affine, quadratic, wsum, wpoly, pscale,padd,certificate as singleton


def certificate(b,o,q):
    """Top length 2, full top overlap. Nonstraight sector o<q."""
    r=b+o-q;N=b+o+2
    assert 1<=o<q and 1<=o<=r and 2<=q<=b
    if r==1:
        A,G,R=singleton(b,2,q)
        return A,word_product(mono(G),R)
    A=b-1;m=min(q,r);s=m-o
    small={
        (3,1,2):{(0,0,2):7,(0,1,2):1,(0,2,2):1,(1,1,2):12},
        (3,2,3):{(0,0):21,(2,2):21},
        (4,1,2):{(0,1,2):14,(1,1,1):42},
        (4,2,3):{(0,0,1):44,(0,1,1):70,(0,2,2):2,(0,3,3):10,(2,2,2):42},
        (5,1,2):{(0,0,1):14,(0,0,2):3,(0,1,2):36,(0,4,4):3,(1,1,1):64},
        (6,1,2):{(0,1,1):162,(0,2,5):18,(1,1,2):45},
    }
    if (b,o,q) in small:
        G=tuple(range(max(q,r)))+tuple(range(1,o))+(1,)
        return A,word_product(mono(G),Counter(small[b,o,q]))
    E=comb(N,r)*(q+2);C=comb(N,o-1)*(b+3)
    assert C*b%2==0 and E*(q-1)%2==0
    b0=comb(N-3,o-1);bs=comb(N-3,m-1)
    z=2*C;Y0=C*b//2-2*C
    u,rs=divmod(z,A*A);v,h=divmod(rs,A)
    R=mono((A,A),u)+mono((A,v),bool(v))+mono((1,h),bool(h))
    cost=2*A*u+(A+v)*bool(v)+(1+h)*bool(h)
    L=max(0,ceildiv(cost-Y0,b0));Y=Y0+L*b0
    R+=word_product(mono((0,)),affine(A,ceildiv(Y-cost,A),Y-cost))
    lead=sum(R.values())
    K=ceildiv(C*b//2+lead,b0)
    R+=mono((0,0),K*b0-C*b//2-lead)
    for j in range(s):
        bj,bj1=comb(N-3,o-1+j),comb(N-3,o+j)
        l,u=o+j,b-1-j
        assert l*bj1==(u+1)*bj
        R=word_product(mono((u,)),R)
        Q=affine(A,bj1-bj,bj)
        R+=word_product(word_product(mono((0,)+tuple(range(o,l))),affine(A,K,L)),Q)
    X=E*(q-1)//2-K*bs;Y=E-L*bs
    R+=word_product(mono((0,)+tuple(range(o,m))),affine(A,X,Y))
    G=tuple(range(max(q,r)))+tuple(range(1,o))+(1,)
    out=word_product(mono(G),R)
    assert all(c>0 and len(w)==N and all(0<=i<=A for i in w) for w,c in out.items())
    return A,out


def literal_det(b,o,q):
    r=b+o-q;N=b+o+2
    la=(b,b,r);mu=(b-2,b-q,0)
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
    r=b+o-q;total=0
    for u in combinations_with_replacement(range(1,t+1),q):
        top=sum(1 for i,j in combinations_with_replacement(range(1,t+1),2) if i<=u[-2] and j<=u[-1])
        total+=top*sum(all(u[i]<=v[r-o+i] for i in range(o)) for v in combinations_with_replacement(range(1,t+1),r))
    return total


def main(limit):
    total=direct=terms=0
    for b in range(2,limit+1):
        for o in range(1,b):
            for q in range(o+1,b+1):
                A,R=certificate(b,o,q)
                cert=wsum(R);want=literal_det(b,o,q)
                assert cert==want,(b,o,q,cert,want)
                if b<=6:
                    for t in (1,2,3):
                        assert sum(c*t**i for i,c in enumerate(cert))==factorial(b+o+2)*literal_count(b,o,q,t)
                        direct+=1
                total+=1;terms+=len(R)
    print(f'PASS {total} exact determinant/word identities, {direct} direct filling counts, {terms} compressed terms; widths 2..{limit}.')

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 24)
