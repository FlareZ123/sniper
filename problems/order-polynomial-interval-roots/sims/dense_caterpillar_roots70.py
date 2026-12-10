#!/usr/bin/env python3
"""Exact finite diagnostics for dense simple fractional roots on caterpillars.
No floating-point evaluation of the polynomials or cutoff error is used.
"""
from fractions import Fraction as F
from math import comb, factorial
from itertools import product

def leaf_coeff(d,L):
    """Literal nested transform in falling-factorial Newton basis."""
    a=[F(1)]
    for i in reversed(range(d)):
        ell=L-i
        c=[F(0)]*(len(a)+1)
        for k,ak in enumerate(a):
            c[k]+=(k+1)*ak
            c[k+1]+=ak
        a=[ck*F(ell,ell+k) for k,ck in enumerate(c)]
    return a

def fall_eval(a,t):
    v=F(0)
    for k in reversed(range(len(a))):
        v=a[k]+(t-(k+1))*v
    return v

def H(d,k,t):
    # Partial fraction formula: (t-k) h_{d-1}(t,...,t-k).
    a,b=t.numerator,t.denominator
    e=d+k-1
    v=sum((-1 if j%2 else 1)*comb(k,j)*(a-b*j)**e
          for j in range(k+1))
    return F((a-b*k)*v,b**(e+1)*factorial(k))

def A0(d,L,t):
    out=F(1)
    for i in range(d):
        out*=F(L-i)/(L+t-i-1)
    return out

def truncated(d,L,t,J):
    # Exact completed-path sum with K<J, normalized by A0>=1.
    assert 0<=t<=1 and L>2*(d+J+1) and J>=1
    s=t**d
    w=F(1)
    for k in range(1,J):
        w*= (t-k)/(L+t-d-k)
        s+=w*H(d,k,t)
    # Every cutoff path has J shifts, <=d stops; at most 2^(d+J)
    # paths, stop multipliers <=2, shifts <=2J/L, stop factors <=J+1.
    # Residual falling-basis coefficient sum <=(d+1)^d and evaluation
    # at t-J has abs <=(J+d+1)^d times that sum.
    E=F(2**(2*d+J)*(2*J)**J*(J+1)**d*(d+1)**d*(J+d+1)**d,L**J)
    return s,E

def exact_small_checks():
    checks=0
    for d in range(1,9):
        L=2*(2*d+17)
        a=leaf_coeff(d,L)
        for t in (F(0),F(1,5),F(2,3),F(1)):
            for J in (1,3,d+1):
                s,E=truncated(d,L,t,J)
                assert abs(fall_eval(a,t)/A0(d,L,t)-s)<=E
                checks+=1
    # Directly enumerate stop sequences to check H formula.
    from itertools import combinations_with_replacement
    for d in range(1,7):
        for k in range(6):
            for t in (F(0),F(1,3),F(4,5),F(1)):
                out=F(0)
                for seq in combinations_with_replacement(range(k+1),d-1):
                    v=t-k
                    for j in seq:v*=t-j
                    out+=v
                assert H(d,k,t)==out
                checks+=1
    print("exact small identities and cutoff comparisons:",checks,flush=True)

def main():
    exact_small_checks()
    J=192
    for r in (F(1,5),F(1,2),F(4,5)):
        d=3000
        c=(7-r)/(6-r)
        L=2*int(c**d/2)
        assert L%2==0 and L>d+1
        a,b=r-F(1,20),r+F(1,20)
        s,E=truncated(d,L,a,J)
        assert s>E
        s,E=truncated(d,L,b,J)
        assert s< -E
        # The order polynomial quotient equals 1 at t=1 for all d,L.
        # The sign at b and continuity also certify a root in (b,1).
        print("r=%s, d=%d, L bits=%d: exact signs +,-,+ at %s,%s,1"
              %(r,d,L.bit_length(),a,b),flush=True)

def odd_common_height_checks():
    # A common even L with d odd and 1 <= L/c^d < c^2 for all targets.
    L=2**740
    J=192
    for r in (F(1,5),F(1,2),F(4,5)):
        c=(7-r)/(6-r)
        # Find the largest odd d with c^d <= L, by exact comparisons.
        lo,hi=0,4096
        while lo+1<hi:
            mid=(lo+hi)//2
            if c**mid<=L:lo=mid
            else:hi=mid
        d=lo if lo%2 else lo-1
        assert d%2==1 and c**d<=L<c**(d+2)
        a,b=r-F(1,20),r+F(1,20)
        s,E=truncated(d,L,a,J)
        assert s< -E
        s,E=truncated(d,L,b,J)
        assert s>E
        print("common L=2^740, r=%s, odd d=%d: exact signs -,+ at %s,%s"
              %(r,d,a,b),flush=True)

if __name__=="__main__":
    import sys
    if "--odd" in sys.argv:
        odd_common_height_checks()
    else:
        main()
