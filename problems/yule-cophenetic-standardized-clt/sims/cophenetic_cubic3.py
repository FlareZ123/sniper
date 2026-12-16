#!/usr/bin/env python3
"""Linear-size centered moment recursion for the Yule cophenetic statistic.

Run --self-test for exact independent gap-deletion enumeration, or provide
integer n values for Decimal evaluation at the actual normalized weights.
No external libraries. See im-results/finite-cubic-moments-agent3.md.
"""
from decimal import Decimal, localcontext
from fractions import Fraction
from itertools import permutations
from math import comb, factorial
import argparse


def moments(n, k, number=Fraction):
    """mu, variance, central third, Cov(Q,P3), Cov(Q,P4)."""
    m = n-k
    mu = number(n*m)/number(k+1)
    v = number(n*(n+1)*m*(m-1)*(k-1))/number((k+1)**2*(k+2)*(k+3))
    p = (k**3-14*k*k-19*k-4 + (10*k-14)*m*(m+k))
    tau = v*number(p)/number((k+1)*(k+4)*(k+5))
    c3 = v*number(6*(3*n+2-k))/number(k+4)
    c4 = v*number(2*(25*k*k+45*k+32+72*m*m+90*(k+1)*m))/number((k+4)*(k+5))
    return mu,v,tau,c3,c4


def cubic(n, weights, number=Fraction):
    """Return EA^2, EB^2, EA^3, E[A B^2], EB^3 (A,B centered).

    weights maps stage k to any deterministic coefficient u_k. Noise is
    B=sum u_k Q_k (Z_k-1), topology A=sum u_k(Q_k-mu_k).
    """
    h1=h2=h3=h4=ja=jb=va=vb=ta=tab=tb=number(0)
    for k in range(n,1,-1):
        u=weights(k)
        mu,v,tau,c3,c4=moments(n,k,number)
        u2=u*u;u3=u2*u
        # All right hand sides use the pre-increment state.
        va += 2*u*h1 + u2*v
        vb += u2*(v+mu*mu)
        ta += 3*u*ja + 3*u2*h2 + u3*tau
        tab += u*jb + u2*(h2+2*mu*h1) + u3*(tau+2*mu*v)
        tb += 2*u3*(tau+3*mu*v+mu**3)
        if k==2:
            break
        ja += 2*u*h2+u2*tau
        jb += u2*(tau+2*mu*v)
        h1 += u*v
        h2 += u*tau
        h3 += u*c3
        h4 += u*c4
        # Merge a uniformly random unordered pair, independent of holding time.
        inv=number(1)/number(k*(k-1))
        a=1-2*inv
        mu_next=number(n*(n-k+1))/number(k)
        lam=2*mu+2*n*(n+1)*inv-2*a*mu_next
        h1,h2,h3,h4=(a*h1, h2+lam*h1-inv*h4,
            (1-6*inv)*h3+12*n*inv*h1,
            (1-14*inv)*h4+8*n*inv*h3+24*inv*(h2+(n+2*mu)*h1))
        ja*=a;jb*=a
    return va,vb,ta,tab,tb


def brute(n, weights):
    """Independent uniform gap-order enumeration; integrate Z analytically."""
    v=[Fraction(0)]*5
    topology={k:moments(n,k)[0] for k in range(2,n+1)}
    # Check single-stage central moments/covariances too, by collecting
    # raw rational averages from exactly the same gap histories.
    raw={k:[0]*7 for k in range(2,n+1)}
    for order in permutations(range(n-1)):
        left=list(range(n)); right=list(range(n)); sizes=[1]*n
        Q=0; P3=P4=n
        A=C=B3=Fraction(0)
        for k,g in zip(range(n,1,-1),order):
            mu=topology[k]; u=weights(k)
            A+=u*(Q-mu); C+=u*u*Q*Q; B3+=2*u**3*Q**3
            rr=raw[k]
            for i,x in enumerate((Q,Q*Q,Q**3,P3,P4,Q*P3,Q*P4)):
                rr[i]+=x
            # The deleted gap joins two adjacent surviving intervals.
            l=left[g]; r=right[g+1]; a=sizes[l]; b=sizes[g+1]
            Q+=a*b;P3+=(a+b)**3-a**3-b**3;P4+=(a+b)**4-a**4-b**4
            sizes[l]=a+b;left[r]=l;right[l]=r
        for i,x in enumerate((A*A,C,A**3,A*C,B3)):
            v[i]+=x
    count=factorial(n-1)
    for k,rr in raw.items():
        q,q2,q3,p3,p4,qp3,qp4=(Fraction(x,count) for x in rr)
        actual=(q,q2-q*q,q3-3*q*q2+2*q**3,qp3-q*p3,qp4-q*p4)
        assert actual==moments(n,k),(n,k,actual,moments(n,k))
    return tuple(x/count for x in v)


def self_test():
    total=0
    for n in range(2,10):
        for pattern in (0,1):
            # Include endpoints and negative weights in one test; the other
            # follows the original summation range with varying weights.
            if pattern==0:
                weights=lambda k:Fraction((-1)**k*(k+1),n+1)
            else:
                weights=lambda k:Fraction(k+1,n+1) if 2<=k<=n-2 else Fraction(0)
            expected=brute(n,weights)
            got=cubic(n,weights)
            assert got==expected,(n,pattern,got,expected)
            total+=factorial(n-1)
        print(f'n={n}: exact five moments and all stage formulas pass (2 weight patterns)')
    print(f'{total} uniform histories across both patterns')


def true_weights(n):
    def w(k):
        if not 2<=k<=n-2:
            return Decimal(0)
        _,v,*_=moments(n,k,Decimal)
        return 1/(Decimal(n)*v.sqrt())
    return w


def numerical(n,precision=45):
    with localcontext() as ctx:
        ctx.prec=precision
        va,vb,ta,tab,tb=cubic(n,true_weights(n),Decimal)
        sq=Decimal(n).sqrt()
        print(f'n={n}: Var={va+vb:.17g}, sqrt(n)*EA^3={sq*ta:.16g}, '
              f'3sqrt(n)*EAB^2={3*sq*tab:.16g}, sqrt(n)*EB^3={sq*tb:.16g}, '
              f'sqrt(n)*ET^3={sq*(ta+3*tab+tb):.16g}')
        return va,vb,ta,tab,tb


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--self-test',action='store_true');p.add_argument('n',nargs='*',type=int)
    p.add_argument('--precision',type=int,default=45)
    args=p.parse_args()
    if args.self_test: self_test()
    for n in args.n:
        if n<4: p.error('normalized statistic requires n>=4')
        numerical(n,args.precision)
