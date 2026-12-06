#!/usr/bin/env python3
"""Exact certificates for the odd residual triple reduction and C=0 roots."""
from fractions import Fraction as Q
from math import comb, prod


def mul1(a,b,c):
    z=[0]*(len(a)+1)
    for i,x in enumerate(a):
        z[i]+=x*c
        z[i+1]+=x*b
    return z


def numerator(e,shift=0):
    # Polynomial in X=L-shift after clearing the positive denominator.
    a=e+4;m=e+3
    den=[(2,2*shift+a-i+1) for i in range(1,m+1)]
    ans=[1]
    for b,c in [(1,shift+a)]+den:
        ans=mul1(ans,b,c)
    for j,w in ((1,1),(2,2),(e,1),(e+3,1)):
        t=[w]
        for b,c in [(1,shift+a-2*j)]+[(1,shift+i) for i in range(1,j+1)]+den[j:]:
            t=mul1(t,b,c)
        ans=[x-y for x,y in zip(ans,t)]
    return ans


def val(f,x):
    a=0
    for c in f[::-1]:
        a=a*x+c
    return a


def ratio(L,N,j):
    return prod(Q(L+i,N-L-i+1) for i in range(1,j+1))


def weighted_ratio(L,e,j):
    N=3*L+e+4
    return ratio(L,N,j)*Q(N-2*L-2*j,N-2*L)


def direct_moment(parts):
    # Literal y-weight integral of product F_l, exact integer coefficients.
    poly=[1]
    for l in parts:
        coeff=[2*comb(l,i) if (l-i)%2 else 0 for i in range(l+1)]
        out=[0]*(len(poly)+len(coeff)-1)
        for i,x in enumerate(poly):
            for j,y in enumerate(coeff):
                out[i+j]+=x*y
        poly=out
    return sum(Q(x,i+2) for i,x in enumerate(poly))/2**sum(parts)


def main():
    for L,N,j,expected in ((2,12,3,Q(47,60)),(3,15,3,Q(29,33)),
                           (4,18,3,Q(345,364)),(5,21,3,Q(1)),
                           (6,24,5,Q(607,612))):
        assert ratio(L,N,1)+3*ratio(L,N,2)+ratio(L,N,j)==expected
    assert 5**70>1848*145**4*3**70
    assert 3*147**4<5*145**4
    identity=0;direct=0;finite=0;brackets=[]
    for e in range(2,140,2):
        a=e+4;H=e+5
        f=numerator(e,e+5)
        signs=[1 if x>0 else -1 for x in f if x]
        assert signs[0]==1 and signs[-1]==-1
        assert sum(x!=y for x,y in zip(signs,signs[1:]))==1
        # Exactly one positive root: divide by the highest positive degree.
        hi=1
        while val(f,hi)>0:
            hi*=2
        lo=0
        while hi-lo>1:
            mid=(lo+hi)//2
            if val(f,mid)>0:
                lo=mid
            else:
                hi=mid
        assert val(f,lo)>0 and val(f,hi)<0
        brackets.append((e,lo+e+5,hi+e+5))
        finite+=1
        g1=Q(a+2,3)+Q(e*e+4*e+7,H)-a-Q(a-1,2)-Q(a,2)
        f1=Q(8*e*(e-15)+(e+3)*(e-6),36)
        assert g1-f1==Q(-e*e+11*e,4)-6+Q(12,H)
        for L in (a+1,2*a+1,3*a+5,brackets[-1][1],brackets[-1][2]):
            R=lambda j:weighted_ratio(L,e,j)
            A=1-R(1)-2*R(2)
            assert A==Q((3*L+a+2)*(H*L+e*e+4*e+7),
                        (L+a)*(2*L+a-1)*(2*L+a))
            D=A-R(e)-R(e+3)
            den=(L+a)*prod(2*L+a-i+1 for i in range(1,e+4))
            assert D*den==val(f,L-e-5)
            identity+=1
        if e<=20:
            L=a+2
            assert L%2==0
            alpha=(L,L+1,L+e+3);beta=(L+2,L+2,L+e)
            N=sum(alpha)
            assert N==sum(beta)
            G=Q(2,(N+1)*comb(N,L))*Q(N-2*L,N+2)
            R=lambda j:weighted_ratio(L,e,j)
            D=1-R(1)-2*R(2)-R(e)-R(e+3)
            assert direct_moment(alpha)-direct_moment(beta)==(-1)**(L+1)*G*D
            direct+=1
    assert finite==69
    print('PASS',finite,'unique positive real roots strictly between consecutive integers;',
          identity,'exact cleared identities;',direct,'literal polynomial moment checks;',
          'five scalar budgets and exponential threshold')
    print('first and last root brackets:',brackets[0],brackets[-1])


if __name__=='__main__':main()
