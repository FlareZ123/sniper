#!/usr/bin/env python3
"""Exact rational regression for the cut-aware q=9 2-domination lemma."""
from fractions import Fraction as F
from itertools import product
from math import comb


def binom_pmf(m, p):
    return [F(comb(m, k)) * p**k * (1-p)**(m-k) for k in range(m+1)]


def deficient_prob(dist, x):
    """P(N + Bernoulli(x) <= 1), where dist[k]=P(N=k)."""
    return dist[0] + dist[1] * (1-x)


def group_parameters(a, b, p):
    m = a+b
    A0 = F((a == 0) + (b == 0), 2)
    A01 = F((a <= 1) + (b <= 1), 2)
    B0 = (1-p)**m
    B01 = B0 + m*p*(1-p)**(m-1) if m else F(1)
    c = (1-p) * max(F(1,2), 2*p)
    direct = (1-p) * max(F(0), A0-B0, A01-B01)
    retained = c*p*max(0,m-1)
    return A0,A01,B0,B01,direct,retained


def test_exactly_one_influence():
    for den in range(2, 31):
        for num in range(1, den+1):
            b = F(num, den)
            for k in range(1, 101):
                exactly_one = k*b*(1-b)**(k-1)
                assert exactly_one <= max(F(1,2), b), (k,b,exactly_one)


def test_bernoulli_sensitivity_identity():
    distributions = [
        [F(1),F(0),F(0),F(0)],
        [F(0),F(1),F(0),F(0)],
        [F(1,3),F(1,3),F(1,3),F(0)],
        [F(1,7),F(2,7),F(3,7),F(1,7)],
    ]
    probs = [F(i,20) for i in range(11)]
    for dist in distributions:
        for x,y in product(probs, repeat=2):
            lhs = deficient_prob(dist,x)-deficient_prob(dist,y)
            rhs = (y-x)*dist[1]
            assert lhs == rhs


def test_low_group_direct_identity_and_retained_slot():
    probs = [F(1,10), F(1,5), F(1,4), F(3,10), F(2,5), F(1,2)]
    laws = [
        [F(1),F(0),F(0),F(0)],
        [F(0),F(1),F(0),F(0)],
        [F(1,3),F(1,3),F(1,3),F(0)],
        [F(1,7),F(2,7),F(3,7),F(1,7)],
    ]
    for m in range(1,13):
        for a in range(m+1):
            b=m-a
            for p in probs:
                A0,A01,B0,B01,direct,retained=group_parameters(a,b,p)
                for law in laws:
                    actual0 = F((a==0)+(b==0),2)
                    actual01 = F((a<=1)+(b<=1),2)
                    actual_bad = actual0*law[1] + actual01*law[0]
                    virtual = binom_pmf(m,p)
                    virt0=virtual[0]
                    virt01=virtual[0]+virtual[1]
                    virtual_bad = virt0*law[1] + virt01*law[0]
                    delta=actual_bad-virtual_bad
                    exact=(A01-B01)*law[0]+(A0-B0)*law[1]
                    assert delta == exact, (a,b,p,law,delta,exact)
                    assert delta <= max(F(0),A0-B0,A01-B01), (a,b,p,law,delta)
                assert F((a>=1)+(b>=1),2) >= p
                for threshold in range(2,m+1):
                    assert F((a>=threshold)+(b>=threshold),2) >= 0
                assert direct >= 0 and retained >= 0


def h(d,r,j,p):
    z,t=1-2*p,1-p
    k=d-r-2*j
    return (z if r else t)*z**j*t**k*(1+(2*j+r)*p/z+k*p/t)


def H(d,r,p):
    return max(h(d,r,j,p) for j in range((d-r)//2+1))


def test_matching_block_formula_and_monotonicity():
    ps=[F(x,1000) for x in (376,329,294,266,244,226,211,197,186,176,167,159,151,145,139,134,129,124,120,116,112,109,106,103,100,97,95,92,90,88,85)]
    for p in ps:
        for r in (0,1):
            for d in range(max(3,r),68):
                for j in range((d-r)//2+1):
                    k=d-r-2*j
                    own=(1-2*p) if r else (1-p)
                    no_pairs=(1-2*p)**j
                    no_single=(1-p)**k
                    exactly_one=(j*2*p*(1-2*p)**(j-1)*(1-p)**k if j else 0)
                    exactly_one += k*p*(1-p)**(k-1)*(1-2*p)**j if k else 0
                    direct=own*(no_pairs*no_single+exactly_one) + (p*no_pairs*no_single if r else 0)
                    assert direct == h(d,r,j,p)
                assert H(d+1,r,p) <= H(d,r,p)


def test_cut_aware_quartile_margins():
    ps=[F(x,1000) for x in (376,329,294,266,244,226,211,197,186,176,167,159,151,145,139,134,129,124,120,116,112,109,106,103,100,97,95,92,90,88)]
    tail=F(85,1000)
    def band(d):
        return -1 if d<=6 else min((d-7)//2,len(ps))
    def prob(i):
        return ps[i] if i<len(ps) else tail
    def delta(i):
        l=7+2*i; p=prob(i)
        return max(F(0),H(l,0,p)-H(l,1,p),H(l+1,0,p)-H(l+1,1,p))
    def weight(d):
        i=band(d)
        if i<0: return F(1,2)
        p=prob(i)
        if i==len(ps): return p+H(67,0,p)
        return p+H(d,1,p)+delta(i)/F(9+2*i)
    assert all(weight(d)>=weight(d+1) for d in range(3,67))
    for q in (4,*range(9,19)):
        base=sum((weight(d) for d in range(3,4*q-5)),F(0))
        assert base < q
        if q==9: assert q-base > F(103,1000)


def main():
    test_exactly_one_influence()
    test_bernoulli_sensitivity_identity()
    test_low_group_direct_identity_and_retained_slot()
    test_matching_block_formula_and_monotonicity()
    test_cut_aware_quartile_margins()
    print("PASS: exact influence, low-group, matching-block, monotonicity, and quartile-margin regressions")


if __name__ == '__main__':
    main()
