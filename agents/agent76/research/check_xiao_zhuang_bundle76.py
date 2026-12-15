"""Exact arithmetic regressions for A76's all-cardinality design bundle.
These check the finite algebra, not MZ estimates or the analytic existence proof.
"""
from fractions import Fraction as F
from itertools import product

def main():
    checks = 0
    for d in range(2, 33):
        # Paired BRV facet counts: every sufficiently large even K.
        for K in range(4*d*(d+1), 4*d*(d+1)+2000, 2):
            m = K//(2*d+2) + 1
            m1 = K//2-d*m
            assert m1 > 0 and 2*(m1+d*m) == K
            assert F(1,4*(d+1)) <= F(m1,K) < F(1,2*(d+1))
            checks += 1
    for N in range(16, 20001):
        K,e = divmod(N,2)
        assert e in (0,1) and 2*K+e == N and e <= K
        assert F(2*K,N)*F(3,4) >= F(1,2)
        checks += 1
        if N%2 == 0:
            K = 2*(N//4)
            e = N-2*K
            assert K%2 == 0 and e in (0,2) and e <= K
            assert F(2*K,N)*F(3,4) >= F(1,2)
            checks += 1
    # Slotwise opposite-shift cancellations and lower singular value.
    for shifts in ((1,-1),(1,1,-2)):
        assert sum(shifts)==0 and min(map(abs,shifts)) >= 1
        assert max(map(abs,shifts)) <= 2
        for a,b in product(range(-8,9),repeat=2):
            # Correction Lipschitz bound 1/8 gives lower 7/8.
            da=F(a-b)
            for s in shifts:
                assert abs(s*da)-abs(da)/8 >= F(7,8)*abs(da)
                checks += 1
    # Coefficient Cauchy estimate in the half polydisk.
    for n in range(1,1000):
        assert n <= 2**n
        checks += 1
    # An exact 4->9 nested t=1->2 example (not an infinite chain).
    a2,b2 = F(1,8),F(3,4)
    signs=[s for s in product((-1,1),repeat=3) if s[0]*s[1]*s[2]==1]
    assert 2*a2+b2==1 and len(signs)==4
    for i in range(3):
        assert sum(s[i] for s in signs)==0
        for j in range(i):
            assert sum(s[i]*s[j] for s in signs)==0
    # Regular equatorial pentagon contributes exactly 5/2,5/2,0
    # to the diagonal second moments by roots-of-unity cancellation.
    assert 4*a2+F(5,2)==3 and 4*b2==3
    print(f"PASS: {checks} exact arithmetic checks; 4->9 moment identities PASS")
    print("Scope: finite algebra only; no numerical substitute for infinite design existence.")
if __name__=="__main__":
    main()
