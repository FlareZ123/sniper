#!/usr/bin/env python3
"""Finite certificate for all disjoint odd pure-vs-two comparisons.
All inequalities use integers/Fraction; the manuscript proves the unbounded
ranges and the monotonic extrapolation in d. No mass enumeration or float.
"""
from fractions import Fraction as F
from math import comb, prod


def H(b,d,e):
    return F((b-1)*d+1-2*e)*prod(F(d+j,b*d-j) for j in range(e))


def E(b,d):
    return F(b*(b-2),2)*F(2,b)**d


def eps_exact(b,d):
    r=b+1
    a1=F(r,comb(r*d,d))
    return sum((2 if q<r//2 else 1)*(-1 if d%2==0 and q%2==0 else 1)*F(comb(r,q),comb(r*d,q*d))/a1 for q in range(2,r//2+1))


def qpoly(b,d):
    return (b-1)*d*d+(b-4-2*b*b)*d+2*b-3


def test():
    # e>=d: outside two small b=3 cases, H<3/2 analytically.
    assert 14*F(2,3)**6<F(3,2)
    assert 6*F(2,5)**2<F(3,2)
    for d in (4,6):
        assert H(3,d,d)<F(3,2)
    # Universal analytic thresholds and error grid.
    assert 3*32**2*F(3,4)**32<F(3,2)
    assert 3**29>32*32**4
    assert F(33,32)**4<3
    assert F(33,32)**2*F(3,4)<1
    assert 101*16*F(9,4*101)**4<F(3,2)
    assert F(5,4)**2*F(9,4*101)<1
    assert 101**3>32*6**4
    assert F(7,6)**4<101
    assert 101**2>32*4**4
    assert 101>=2*(6+9)
    assert 4*21*E(3,21)*3*2<F(1,4)
    assert 2*21*5**4*F(2,5)**21<F(1,4)
    assert F(11,4)**3<F(9,4)**4
    # e=2 analytic quadratic bracketing and exceptional small d.
    assert qpoly(3,9)<0<qpoly(3,10)
    assert qpoly(5,12)<0<qpoly(5,13)
    assert qpoly(7,15)<0<qpoly(7,16)
    assert F(7**4*8,2)*F(2,7)**8<1
    assert E(3,13)*3*(3*13-1)<1
    assert E(5,8)*5*(5*8-1)<1
    small2=0
    for b,T in [(3,13),(5,8)]:
        for d in range(3,T):
            assert H(b,d,2)-2 != eps_exact(b,d),(b,d)
            small2+=1
    # Main finite e,b rectangle (b odd and e even).
    pairs=pruned=small=exact_fallback=brackets=above=0
    for b in range(3,101,2):
        for e in range(4,32,2):
            pairs+=1
            small_d_analytic=b*e*e*F(9,4*b)**e<F(3,2)
            ee=e*(e-1)//2
            grid=(b**(e-3)>32*e**4 or (b>=2*(ee+2*e+1) and b**(e-2)>32*e**4))
            if small_d_analytic and grid:
                pruned+=1
                continue
            T=max(e*e,128)
            for d in range(e+1,T):
                val=H(b,d,e)-2
                if abs(val)<=E(b,d):
                    # No huge factorial calls: b<=99, d<T<=900.
                    assert val!=eps_exact(b,d),(b,d,e)
                    exact_fallback+=1
                small+=1
            err=E(b,T)
            v=H(b,T,e)-2
            if v>err:
                above+=1
                continue
            assert v< -err,(b,e,T,v,err)
            lo,hi=T,2*T
            while H(b,hi,e)<=2:
                lo,hi=hi,2*hi
            while hi-lo>1:
                mid=(lo+hi)//2
                if H(b,mid,e)<=2: lo=mid
                else: hi=mid
            assert H(b,lo,e)<2-err and H(b,hi,e)>2+err,(b,e,lo,hi)
            brackets+=1
    # Exact independent derivative/subset arithmetic checks on small profiles.
    diagnostic=0
    for b in range(3,14,2):
        for d in range(3,15):
            err=eps_exact(b,d)
            assert abs(err)<=E(b,d)
            assert (err>0)==(d%2==1)
            N=(b+1)*d-1
            # Literal odd half-beta moment, full signed subset expansion.
            alpha=F(0)
            for i in range(2):
                for q in range(b+1):
                    h=i*(d-1)+q*d
                    sg=(-1)**(i*d+q*(d+1))
                    alpha+=F(sg*comb(b,q)*(N-2*h), (N+1)*(N+2)*comb(N,h))
            for e in range(2,((b-1)*d+1)//2+1,2):
                B=d-1+e
                sigma=(-1)**d
                beta=F(2*N,(N+1)*(N+2))+F(2*sigma*(N-2*B),(N+1)*(N+2)*comb(N,B))
                scale=F(2*sigma,(N+1)*(N+2)*comb(N,d-1))
                assert beta-alpha==scale*(H(b,d,e)-2-err)
                diagnostic+=1
    print('PASS',f'{pairs=} {pruned=} {small=} {exact_fallback=} {brackets=} {above=} {small2=} {diagnostic=}')

if __name__=='__main__':
    test()

# Additional non-pure and reversed-minimum inequalities.
def parts(n,m):
    if n==0:
        yield ()
    else:
        for k in range(m,n+1):
            for tail in parts(n-k,k):
                yield (k,)+tail


def moment(a):
    N=sum(a)
    coeff=[0]*(N+1)
    coeff[0]=1
    S=0
    for l in a:
        sg=(-1)**(l+1)
        for h in range(S,-1,-1):
            coeff[h+l]+=sg*coeff[h]
        S+=l
    return sum(F(v*(N-2*h),(N+1)*(N+2)*comb(N,h)) for h,v in enumerate(coeff) if v)


def nonpure_test():
    # Even L>=6 and odd L>=7, N>=4L+1, respectively.
    assert F(4,9)+F(4,17)+F(3,4)**6<1
    assert F(3,7)+F(3,14)+3*F(16,21)**8<1
    # Reversed minimum, R>=4, B>=L+2>=4.
    assert F(4,9)+F(256,729)<1
    # Finite exceptions to nonpure defect budget. The exact inequality at
    # each threshold extends monotonically in N by the written argument.
    cases=profiles=comparisons=0
    for L,N0 in [(2,13),(3,17),(4,19),(5,23)]:
        d=L+1
        p=F(N0-L,d)
        R1=F(d+1,N0-d)
        R2=F((d+1)*(d+2),(N0-d)*(N0-d-1))
        Rrest=F(comb(N0,d),comb(N0,d+L)) if L%2==0 else p*F(comb(N0,d),comb(N0,2*d))
        assert R1+R2+Rrest<1
        for N in range(4*L+1,N0,2):
            cases+=1
            for a in parts(N,L):
                if len(a)<4 or len(a)%2 or a[0]!=L:
                    continue
                if a.count(L)==1 and all(l==d for l in a[1:]):
                    continue
                I=moment(a)
                profiles+=1
                for B in range(L+2,N//2+1,2):
                    b=(B,N-B)
                    if set(a)&set(b): continue
                    assert I!=moment(b),(a,b)
                    comparisons+=1
    print('PASS nonpure',f'{cases=} {profiles=} {comparisons=}')

if __name__=='__main__':
    nonpure_test()
