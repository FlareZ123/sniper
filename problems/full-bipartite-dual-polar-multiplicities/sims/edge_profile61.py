#!/usr/bin/env python3
"""Exact rational diagnostics for EdgeProfile61 (not a proof of the continuum theorem)."""
from fractions import Fraction as F


def coeffs(Q, a, n, difference=False):
    # C for H0(x); d for F(-x) in a>=Q.
    b, p = (a-Q, a*Q) if difference else (1-a, a)
    cs = [F(1)]
    for i in range(1, n+1):
        cs.append((b*cs[-1]+(p*cs[-2] if i>1 else 0))/(1-Q**i))
    return cs


def product_bounds(Q, a, N):
    P = K = F(1)
    for j in range(1, N+1):
        P *= 1-Q**j
        K *= 1+a*Q**(j-1)
    qtail = Q**(N+1)/(1-Q)
    atail = a*Q**N/(1-Q)
    assert atail < 1 and qtail < 1
    return P*K*(1-qtail), P*K/(1-atail)


def r_bounds(Q, a, n, N=64):
    C = coeffs(Q,a,n)[-1]
    L,U=product_bounds(Q,a,N)
    return L*C,U*C


def sign(Q,a,n,N=64):
    L,U=r_bounds(Q,a,n,N)
    return -1 if U<1 else (1 if L>1 else 0)


def root_interval(Q,n,bits=30):
    lo,hi=Q,F(1)
    assert sign(Q,lo,2*n,N=128)==-1
    assert sign(Q,hi,2*n,N=128)==1
    for _ in range(bits):
        mid=(lo+hi)/2
        s=sign(Q,mid,2*n,N=128)
        if s==0:
            # Unresolved because product truncation or exact root; do not infer sign.
            raise AssertionError((Q,n,mid,'uncertain'))
        if s>0: hi=mid
        else: lo=mid
    return lo,hi


def main():
    checks=0
    # Includes the extended nonphysical a>1/2 used to locate all thresholds.
    for i in range(1,11):
        Q=F(i,20)
        for j in range(i+1,20):
            a=F(j,20)
            n=24
            d=coeffs(Q,a,n,True)
            C=coeffs(Q,a,n)
            running=F(0)
            for k in range(n+1):
                running+=(-1)**k*d[k]
                assert d[k]>0 and C[k]==running
                checks+=1
            r=[None]+[d[k]/d[k-1] for k in range(1,n+1)]
            for k in range(1,n+1):
                if k%2:
                    assert r[k]<a
                    if k>=3: assert C[k]>C[k-2]
                else:
                    assert r[k]>a/(1-Q**k)
                    if k>=4:
                        assert a<r[k]<a+(Q/a)**2*(r[k-2]-a)<r[k-2]
                checks+=1
            # Coefficientwise derivative pairing, including actual convolution.
            for b in (Q,Q*Q,Q**3):
                for t in range(0,n+1,2):
                    value=sum(d[t-m]*b**m*(-F((-1)**m,1)/(1-b)+a**(m+1)/(1+a*b))
                              for m in range(t+1))
                    assert value<0
                    checks+=1
    roots=0
    previous=None
    for Q in (F(1,10),F(1,5),F(1,3),F(2,5),F(1,2)):
        brackets=[root_interval(Q,n) for n in range(8)]
        assert all(brackets[n+1][1]<brackets[n][0] for n in range(7))
        if previous is not None:
            assert all(p[1]<b[0] for p,b in zip(previous,brackets))
        previous=brackets
        roots+=len(brackets)
    # Concrete counterexample to unconditional continuous even overshoot.
    assert sign(F(2,5),F(41,100),0)==-1
    assert sign(F(1,3),F(1,2),0)==1
    print(f'{checks} exact identities/inequalities; {roots} certified root brackets; PASS')


if __name__=='__main__':
    main()
