"""Independent exact finite certificate using a closed binomial length formula.

No author code or scalar length recurrence is used to generate A or S.
The accompanying proof supplies the infinite induction and all m >= 50.
"""
from fractions import Fraction as F
from math import comb
import json


def image_length(m, n):
    # A(z) = 1/(1-z) + z/((1-z)(1-z-z^m)).
    # Sum over the number b of m-tiles and then use the hockey-stick identity.
    return 1 + sum(comb(n-(m-1)*b, b+1)
                   for b in range((n-1)//m+1))


def direct_sum(m, n):
    return sum(image_length(m, n-j*(m-1))
               for j in range(1, n//(m-1)+1))


def finite_prefix(m, end):
    a = [image_length(m, n) for n in range(end+1)]
    s = [direct_sum(m, n) for n in range(end+1)]
    # These are independent consistency checks, not the generating algorithm.
    assert a[:m] == list(range(1, min(m, end+1)+1))
    for n in range(m, end+1):
        assert a[n] == a[n-1] + a[n-m]
        assert s[n] == s[n-1] + s[n-m] + 1 + (n % (m-1) == 0)
    return a, s


def main():
    report = {"generator": "closed binomial formula", "small_prefixes": [],
              "finite_closures": [], "optional_large_order_scan": False}
    for m, end, lower, maximum, witness in [
        (4, 49, F(138027756, 100000000), F(6375766, 10390321), 49),
        (5, 19, F(13247, 10000), F(117, 245), 18),
    ]:
        a, s = finite_prefix(m, end)
        ratios = [F(y, x) for x, y in zip(a, s)]
        assert max(ratios) == ratios[witness] == maximum
        assert lower**(m-1)*(lower-1) < 1
        assert maximum < (lower-1)/(2-lower)
        report["small_prefixes"].append(dict(m=m, end=end, maximum=str(maximum),
                                             witness=witness, root_lower=str(lower)))
    assert 4*F(24,25)**50 < 1 and 2*F(9,10)**20 < F(1,3)
    table = {6: (F(1851,4639),36,45), 7: (F(32,93),26,28),
             8: (F(59,194),30,32), 9: (F(37,134),22,26),
             10: (F(46,181),25,28)}
    checked_indices = 0
    for m in range(6,50):
        if m in table:
            c, witness, start = table[m]
        else:
            k = 1
            while k*(k+1) < 2*m:
                k += 1
            assert k*(k-1) < 2*m <= k*(k+1)
            c = F(k, m+k*(k-1)//2)
            witness = m+k-2
            start = 30 if m == 11 else 31 if m == 12 else 2*(m-1)
        end = start+m-1
        a, s = finite_prefix(m,end)
        slack = [c.numerator*x-c.denominator*y for x,y in zip(a,s)]
        assert min(slack) >= 0 and slack[witness] == 0
        assert min(slack[start:end+1]) >= 2*c.denominator
        checked_indices += end+1
        report["finite_closures"].append(dict(m=m, maximum=str(c), witness=witness,
            start=start, end=end, minimum_block_slack=str(F(min(slack[start:]),c.denominator))))
    # Independent analytic grouping of all five small nonsparse comparisons.
    assert F(5,7)**3+F(5,7)**6 > F(2,5)
    assert F(3,4)**4+F(3,4)**9 > F(1,3)
    assert all(table[m][0] < F(2,5) for m in (6,7))
    assert all(table[m][0] < F(1,3) for m in (8,9,10))
    report.update(finite_orders=44, checked_indices=checked_indices, status="PASS")
    print(json.dumps(report,indent=2))


if __name__ == "__main__":
    main()
