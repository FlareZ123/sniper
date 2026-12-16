#!/usr/bin/env python3
"""Independent exact interval certificate for A100's arbitrary 3-primary tail.
No external libraries. Run with assertions enabled. Monotone interval boxes
replace most of the original per-occupancy comparisons. No imported A100 code.
"""
from collections import Counter
from math import isqrt, comb
from functools import lru_cache


def f(m):
    # Source threshold, with floor removed by balancing two integer factors.
    a=(m+1)//2
    return 1+a*(m+1-a)


def tri(s):
    return s*(s+1)//2


def q(c,l):
    """Distribute c nonzero terms as evenly as possible among l layers."""
    c=max(c,0)
    t,r=divmod(c,l)
    return 1+l*(f(t)-1)+r*(f(t+1)-f(t))


def cap(M,N,m):
    """Invert F(a)*M/N <= F(m)-1 and F(a)<N exactly."""
    # Use two exact monotone integer bounds, followed by neighboring checks.
    x=min(N-1, (f(m)-1)//(M//N))
    a=isqrt(4*x-1)-1
    assert f(a)<=x<f(a+1)
    return a


def credit_box(M, H, N, a, lo, hi, zfun, target, stats):
    """Both credits increase with the fiber count, the second also with F(v).
    Over a closed interval of origin occupancies v, zfun is nonincreasing.
    Use z(hi) and F(lo), or bisect. An accepted interval certifies all v.
    """
    if lo>hi:
        return
    z=min(M//N,zfun(hi))
    first=f(a)*(M//H)+(H-f(a))*(N//H)*z
    second=f(lo)*(M//N)+(N-f(lo))*z
    stats['credit_boxes']+=1
    if max(first,second)>=target:
        stats['covered_occupancies']+=hi-lo+1
        return
    assert lo<hi, (M,H,N,a,lo,z,first,second,target)
    mid=(lo+hi)//2
    credit_box(M,H,N,a,lo,mid,zfun,target,stats)
    credit_box(M,H,N,a,mid+1,hi,zfun,target,stats)


def zlower(c,N):
    c=max(0,c)
    best=c+1
    for J,B in ((3,1),(9,7)):
        if N>=J:
            # Removing min(c,B) terms is safe even if fewer duplicates exist:
            # delete at most B to achieve the cap, then if necessary delete
            # arbitrary further terms and use unit growth on restoring them.
            e=min(c,B)
            best=max(best,q(c,N//J+B),q(c-e,N//J)+e)
    return best


def faith_boxes(M, m, c_lo, c_hi, projected, powers, caps, stats):
    """For a signed envelope with c positive terms, a deficiency would imply
    ell<= largest odd <=1+(2c-1)/n. It suffices to bound the capacity at c_hi
    strictly below c_lo. This handles whole intervals of envelope sizes.
    """
    if c_lo>c_hi:
        return
    G=M//3 if projected else M
    for n in powers:
        if n>=G:break
        N=n*(3 if projected else 1)
        ell=min(G//n,1+(2*c_hi-1)//n)
        if ell%2==0:ell-=1
        if ell<3:continue
        a=caps[N]-(1 if projected else 0)
        b=min(ell*N, a+(ell-1)*N)
        for J,e in ((3,1),(9,7)):
            if J<=N:
                b=min(b,ell*(N//J)+e,a+(ell-1)*(N//J)+e)
        if c_lo<=b:
            assert c_lo<c_hi, (M,m,c_lo,projected,n,ell,b)
            mid=(c_lo+c_hi)//2
            faith_boxes(M,m,c_lo,mid,projected,powers,caps,stats)
            faith_boxes(M,m,mid+1,c_hi,projected,powers,caps,stats)
            return
    stats['faith_boxes']+=1
    stats['faith_sizes']+=c_hi-c_lo+1


def triangle_boxes(M,m,N,slo,shi,caps,stats):
    if slo>shi:return
    z=zlower(slo-caps[N],N)
    if z>=M//N or ((N+1)//2)*z>=tri(shi)+1:
        stats['triangle_boxes']+=1
        stats['triangle_sizes']+=shi-slo+1
        return
    # Author reported no refined case needed; independently require this.
    assert slo<shi,(M,m,N,slo,z,tri(shi)+1)
    mid=(slo+shi)//2
    triangle_boxes(M,m,N,slo,mid,caps,stats)
    triangle_boxes(M,m,N,mid+1,shi,caps,stats)


def p_lower(M,N0,s,powers,caps):
    # The lift of the exact stabilizer of the projection is either G or
    # a subgroup of order N0*3^j; enumerate all possible lifted orders.
    ans=M//N0
    for N in powers:
        if N<N0:continue
        z=3 if N==M//3 else min(M//N,zlower(s-caps[N],N))
        ans=min(ans,(N//N0)*z)
    return ans


def run():
    totals=Counter()
    for D in range(4,14):
        M=3**D;k=isqrt(M);powers=[3**j for j in range(1,D)]
        stats=Counter()
        for m in range(1,isqrt(4*M)+1):
            if not (2*f(m)>M+1 and f(m-1)<M):continue
            stats['m']+=1
            caps={N:cap(M,N,m) for N in powers}
            target=min(M,f(m))
            for N in powers:
                amax=caps[N]
                credit_box(M,3,N,1,1,amax,lambda v:max(1,q(m-v,N)-2),target,stats)
                for loss,L in ((2,N),(4,2*N//3)):
                    credit_box(M,3,N,0,0,0 if N==3 else amax,
                               lambda v:q(m-v-loss,L),target,stats)
            if D<6:continue
            for a in range(caps[9]+1):
                g=max(9-f(a),3)
                assert max(0,a-1)+g-1<=7
                for N in powers[1:]:
                    credit_box(M,9,N,a,a,a if N==9 else caps[N],
                               lambda v:q(m-v-2*g,N//3+1),target,stats)
            if D<7:continue
            # Cauchy pair bound on the ternary torsion, followed by union bound.
            h=max(3**r for r in range(D+1) if 3**r*(m*m-M)<=M*(m-1))
            out=m-caps[M//3]
            if m<=2*k-2:cases=[(m%2,2)]
            elif m==2*k-1:cases=[(1,3)]
            elif m==2*k:cases=[(0,3),(2,4)]
            else:cases=[(1,4)]
            for d,r in cases:
                for p in range(r):
                    n=max(0,(out-2*p-d+1)//2)
                    numer=(h-1)*sum(comb(n,j) for j in range(min(n,r-p-1)+1))
                    assert numer < (1<<n),(M,m,d,r,p,n,h)
                    stats['split_terms']+=1
            s0=m//2-1
            # Non-line invalid-subgroup products and full projections.
            for N in powers[1:-1]:
                triangle_boxes(M,m,N,s0,k-1,caps,stats)
            # The line-lift and its exact integer boundary correction.
            if caps[3]>=1:
                faith_boxes(M,m,s0-1,k-2,True,powers,caps,stats)
                for s in range(s0,k):
                    c=s-1; t=(tri(s)+2)//2
                    assert 2*f(c)+f(c-2)>=tri(s)+1
                    if f(c)<t:
                        b=min(f(c),M//3-t+1)
                        assert b>0
                        # Strict inequality lambda>c-c(c-3)/b; exact floor+1.
                        lb=(c*b-c*(c-3))//b+1
                        assert f(c-1)+lb>=t,(M,m,s,b,lb)
                    stats['line_boundary']+=1
            faith_boxes(M,m,k,k+1,False,powers,caps,stats)
            pairs=((k-1,k),) if m==2*k-1 else ((k,k),(k-1,k+1)) if m==2*k else ()
            for s,t in pairs:
                for N in powers:
                    assert p_lower(M,N,s,powers,caps)+p_lower(M,N,t,powers,caps)>=M//N+2
                    stats['overlap']+=1
        totals.update(stats)
        print(D, dict(stats),flush=True)
    print('TOTAL',dict(totals))

if __name__=='__main__':run()
