#!/usr/bin/env python3
"""Exact scalar certificate for mixed-order BGGH at least prime >=53.
See the accompanying analytic proof for the unbounded tail and the group bridge.
Standard-library integer/rational arithmetic only. Run without -O.
"""
from fractions import Fraction as R
from math import isqrt
from nearhalf_mixed94 import F, Q, primes, factorization, projection_bound

P_MIN = 53
N_MAX = 9_000_000


def orders():
    # The sieve bound is enough since every prime factor of a composite
    # order has a complementary factor >=53. Sorted factor tuples are unique.
    ps = [p for p in primes(N_MAX//P_MIN) if p >= P_MIN]
    def visit(cur=1, fac=(), start=0):
        if len(fac) >= 2:
            yield cur, fac
        for i in range(start,len(ps)):
            p=ps[i]; x=cur*p
            if x>N_MAX or (not fac and x*p>N_MAX):
                break
            yield from visit(x,fac+(p,),i)
    yield from visit()


def min_quad(A,B,C,lo,hi):
    assert lo<=hi
    cand={lo,hi}
    if A>0:
        t=(-B)//(2*A)
        cand.update((max(lo,min(hi,t)),max(lo,min(hi,t+1))))
    return min(A*j*j+B*j+C for j in cand)


def triangle_margin(B,b,a,s0,k):
    assert B>0 and b>0 and 0<=a<s0<=k-1
    # 4b times B*(1+(s-a)^2/(4b)+(s-a)/2)-T(s)-1.
    A=B-2*b
    C=2*b*B-2*B*a-2*b
    D=4*b*B+B*a*a-2*b*B*a-4*b
    return min_quad(A,C,D,s0,k-1)


def scalar_checks():
    # Density and origin bound, then cheap extraction with b<=.28m.
    assert (2-R(139,100)**2)*53**2-2*R(139,100)*53-3>0
    assert (2-R(139,100)**2)*53>2*R(139,100)
    assert 53*R(14,100)**2>1
    assert 3*R(58,100)**2>1
    assert 53*R(58,100)>1
    assert 53*R(28,100)**2*R(139,100)**2>8
    # Coset cap: all d=a+b losses, piecewise in H order.
    # h>=225: a+b<=.272h for prime and composite h.
    assert R(4,15)+R(1,225)<=R(34,125)
    assert R(2,15)+R(4,53)<=R(34,125)
    # h<=100: density m>=h; d<=.57h.
    assert R(139,100)**2*53>=100
    assert (R(57,100)-R(1,53))**2*53>16
    # 100<h<225: density m>=2h/3; d<=.41h.
    assert R(139,100)**2*53>=225*R(2,3)**2
    for beta,t in [(R(34,125),R(1,3)),(R(57,100),R(1)),(R(41,100),R(2,3))]:
        assert 2*(1-beta)*t+beta**2-2*beta>0
        assert 53*(1-beta)>1
        assert t<=1
    # Maximal offending H: extraction b<=.30h always and <=.14h when h>=225.
    assert (R(30,100)-R(1,53))**2*53>4
    assert R(2,15)+R(1,225)<R(14,100)
    assert R(4,53)<R(14,100)
    assert R(86,100)-3*R(14,100)>R(4,10)
    assert R(86,100)-R(3,2)*R(30,100)>R(4,10)
    assert 53*R(4,10)>2
    assert 3*(R(86,100)-R(30,200))**2>1
    # The large-X projection tail.
    assert (R(36,100)*R(139,100)-R(44,100))*53>R(5,2)
    assert (R(235,1000)*R(139,100)-R(29,100))*53>R(3,2)
    assert 53*R(29,100)**2>4
    assert (R(139,800))**2*76>R(25,11)
    assert 53**2>R(25,11)*76
    assert R(56,1000)**2*3000>R(100,11)
    assert (R(695,1000)-R(56,1000)-R(63,100))*3000>R(5,2)
    assert R(139,800)*3000>22**2
    assert R(63,100)**2>R(4,11)
    # Envelope sparsity <.57h, excludes nonzero HP/KST atom periods.
    assert (R(57,100)-R(1,53))**2*53>16
    assert 3*(1-R(57,100))>1
    assert R(2,3)/R(57,100)>1
    # Lower endpoint I: N=k^2/2>20(k-1) for k>=53.
    assert 53**2>40*(53-1)
    # Odd middle: no small composite orders; k>=163 then old boxes work.
    for k in range(53,163,2):
        fs=factorization(k*k+k+1)
        assert len(fs)==1 or fs[0]<P_MIN,(k,fs)
    # Longest invariant run, n >= (k-2)/5. n^2/2 > M/53.
    assert 53*(163-2)**2>50*(163**2+163+1)
    assert 3*163>262
    # Noninvariant run of ceil((2k+1)/5) points has n^2/4>M/53.
    assert 53*(2*163+1)**2>100*(163**2+163+1)
    # Sign-consistent subset length is at most ceil((2k+1)/5),
    # which is <=.28*(2k) for k>=163. Odd consecutive interval n^2-5>=n^2/2.
    assert R(56,100)*163>=R(2*163+5,5)
    assert 32**2>=10


def check():
    scalar_checks()
    count=rows=fallback=tr=refined=refined_origins=endpoint=0
    maxM=0; min_coarse=10**100; min_refined=10**100; min_endpoint=10**100
    for M,fs in orders():
        count+=1;k=isqrt(M)
        lo=isqrt(2*M-2)-2
        while 2*F(lo)<=M+1:lo+=1
        assert 2*F(lo-1)<=M+1<2*F(lo)
        hi=isqrt(4*M-1)
        ds={1}
        for p in fs:ds|={d*p for d in ds}
        ds-={1,M}
        for h in sorted(ds):
            q=M//h;l=next(p for p in fs if h%p==0)
            c=max(0,lo//2-3-isqrt(lo*lo//q));z,cap=projection_bound(c,h,l,lo);rows+=1
            if z<q:
                assert h==l,(M,h,'composite lift residual')
                fallback+=1; maxM=max(maxM,M); B=(h+1)//2
                for m in range(lo,hi+1):
                    if F(m-1)>=M:continue
                    s0=m//2-2;a0=isqrt(4*min(h-1,(F(m)-1)//q)-1)-1
                    v=triangle_margin(B,cap,a0,s0,k);tr+=1
                    if v>=0:
                        min_coarse=min(min_coarse,v);continue
                    refined+=1
                    # Since an invalid V has nonempty origin W∩H, a>=1.
                    # Origin-aware extraction gives L_nonzero^2<4(h-B').
                    for a in range(1,a0+1):
                        BB=max(B,F(a));bb=isqrt(4*(h-BB)-1)
                        vv=triangle_margin(BB,bb,a,s0,k)
                        assert vv>=0,(M,h,m,a,s0,vv)
                        min_refined=min(min_refined,vv); refined_origins+=1
            # KST requires only > (q+1)/2 coverage, not full coverage.
            c=max(0,k-2-isqrt((2*k)**2//q));z,_=projection_bound(c,h,l,2*k-1)
            assert 2*z>q+1,(M,h,'endpoint half-coverage residual')
            min_endpoint=min(min_endpoint,2*z-q-1);endpoint+=1
    print('orders',count,'proper-divisor projection rows',rows)
    print('prime-lift fallbacks',fallback,'max fallback M',maxM)
    print('triangle product rows',tr,'refined rows',refined,'refined origin rows',refined_origins)
    print('minimum accepted coarse/refined scaled margins',min_coarse,min_refined)
    print('endpoint half-coverage rows',endpoint,'min 2z-q-1',min_endpoint)
    print('small odd middle composite endpoint rows below 163: 0')
    print('PASS: no residual')

if __name__=='__main__': check()
