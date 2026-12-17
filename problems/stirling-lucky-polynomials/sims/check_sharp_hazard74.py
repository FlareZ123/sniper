"""Exact scalar checks for sharp-hazard-agent74.md (no asymptotic inference)."""
from fractions import Fraction as F
from itertools import product


def negative_density(k, M, x):
    # exp(F(x))=(R(x)/q)**k, with q=(k+1)/(2k+1).
    q = F(k + 1, 2 * k + 1)
    R = lambda t: q + (1 - 2*q)*t
    E = lambda t: (R(t)/q)**k
    h = F(1, 2)
    def integ(j, a, b):
        assert j != -1
        return (R(b)**(j+1)-R(a)**(j+1))/((1-2*q)*(j+1)*q**j)
    c = 1/(q*E(M))
    high = c*E(h)**2
    assert integ(k, F(0), M) + c*integ(2*k, M, h) + high/2 == 1
    if x < M:
        p = E(x)
        T = 1-integ(k, F(0), x)
    elif x <= h:
        p = c*E(x)**2
        T = c*integ(2*k, x, h)+high/2
        assert T == p*R(x)
    else:
        p = high
        T = (1-x)*p
    if x <= h:
        assert p*R(x) <= T
    else:
        assert p <= 2 and p*(1-x) == T
    return 1


def coeffs(w):
    """[z^j] exp(sum_{r>=1} w_r z^r/r) through len(w)."""
    A = [F(1)]
    for n in range(1, len(w)+1):
        A.append(sum(w[r-1]*A[n-r] for r in range(1,n+1))/n)
    return A


def main():
    density_cases = sum(negative_density(k, F(i, 40), F(j, 40))
                        for k in (-5,-4,-3,-2,0,1,2,3,4)
                        for i in range(21) for j in range(41))
    # Monotone normalized coefficients for w_r>=1; test exact identity
    # A_n-A_{n-1}=[z^n]exp(sum (w_r-1) z^r/r).
    cycle_cases = 0
    for w in product((F(1), F(5,4), F(3)), repeat=6):
        A = coeffs(w)
        G = coeffs([v-1 for v in w])
        assert all(A[n]-A[n-1] == G[n] >= 0 for n in range(1,7))
        cycle_cases += 6
    # Exact negative coefficient domination by (1-z)^(-q).
    for q in (F(1,100),F(1,4),F(1,2),F(3,4),F(1)):
        B = coeffs([q]*12)
        for w in product((q, (q+1)/2, F(1)), repeat=5):
            A = coeffs(list(w)+[q]*7)
            assert all(a>=b for a,b in zip(A,B))
            cycle_cases += 13
    # Coupling charge: pointwise chord, exact discrepancy integral for
    # constant weight, reflection averaging gives endpoint means summing to one.
    charge_cases = 0
    for i,j,k in product(range(21),repeat=3):
        if j>k:
            continue
        u,x,y = F(i,20),F(j,20),F(k,20)
        c = lambda v: (1-u)*v+u*(1-v)
        assert abs(x-u)<=c(x) and abs(y-u)<=c(y)
        assert c(x)+c(y)+c(1-y)+c(1-x)==2
        # Mean over split and its reflection <= one, uniformly in u.
        assert abs(x-u)+abs(y-u)+abs(1-y-u)+abs(1-x-u)<=2
        charge_cases += 1
    # High crossing-gap bound, with exact square root when eps and l are squares.
    high_cases = 0
    for i in range(1,21):
        e = F(i,40)
        eps = e*e
        for j in range(1,41):
            r = F(j,40)
            l = r*r
            conditional = min(F(1), e/r)
            assert min(F(1),2*l)*conditional <= 2*e
            if l>=F(1,4):
                assert conditional<=2*e
            assert 2*eps+2*e<=3*e
            high_cases += 1
    # Reflected queue bracket with two arrivals each.
    bracket_cases = 0
    for lo,hi,c,d in product(range(7),range(7),range(3),range(3)):
        if lo>hi:
            continue
        nxtlo=max(0,lo+min(c,d)-1)
        nxthi=max(0,hi+max(c,d)-1)
        discharge=int(lo==0 and hi>0 and d==0)
        # For d=0 (U>x) lower arrival is zero; discharge is real.
        assert nxthi-nxtlo<=hi-lo+abs(c-d)-discharge
        bracket_cases += 1
    print(f"PASS: {density_cases} exact negative-density/survival cases, "
          f"{cycle_cases} cycle coefficient gates, {charge_cases} split-charge cases, "
          f"{high_cases} crossing-gap cases, {bracket_cases} reflected-queue gates")


if __name__ == '__main__':
    main()
