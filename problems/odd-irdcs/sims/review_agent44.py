"""Independent exact CRT and coverage checks of the pinned odd-IRDCS witness."""
from fractions import Fraction
from math import gcd
from collections import Counter
import json

ROWS = [
    (3,1),(9,8),(27,20),(81,11),(45,14),(63,32),(107,3),(111,2),
    (89,30),(97,86),(109,83),(21,21),(95,90),(39,18),(93,24),(113,87),
    (105,93),(51,48),(101,75),(99,81),(33,12),(69,33),(57,51),(91,23),
    (115,5),(83,39),(123,41),(87,72),(79,77),(85,38),(127,68),(73,56),
    (129,9),(137,54),(131,36),(103,50),(117,15),(125,6),(77,60),(75,66),
    (121,65),(133,29),(119,27),(71,69),
]
N = 200


def main():
    assert len(ROWS) == 44
    assert len({m for m,r in ROWS}) == 44
    assert all(m > 1 and m % 2 == 1 and 1 <= r <= m and r+m <= N for m,r in ROWS)
    cardinalities = [(N-r)//m+1 for m,r in ROWS]
    assert min(cardinalities) >= 2 and sum(cardinalities) == N
    incompatible, beyond_interval = 0, 0
    least_crt_intersection = None
    for i, (m,r) in enumerate(ROWS):
        for n,s in ROWS[i+1:]:
            g = gcd(m,n)
            if (s-r) % g:
                incompatible += 1
                continue
            modulus = n//g
            k = ((s-r)//g * pow(m//g, -1, modulus)) % modulus
            period = m*n//g
            residue = (r+m*k) % period
            first_positive = residue or period
            assert first_positive > N, (m,r,n,s,first_positive)
            least_crt_intersection = first_positive if least_crt_intersection is None else min(least_crt_intersection,first_positive)
            beyond_interval += 1
    # A separate direct definition uses divisibility, not CRT or class ranges.
    assigned = []
    for x in range(1,N+1):
        hits = [m for m,r in ROWS if (x-r) % m == 0]
        assert len(hits) == 1, (x,hits)
        assigned.extend(hits)
    assert min(m for m,r in ROWS) == 3
    heft = sum((Fraction(1,m) for m,r in ROWS),Fraction())
    assert heft > 1
    print(json.dumps({
        "status":"PASS", "length":N, "classes":len(ROWS),
        "minimum_modulus":min(m for m,r in ROWS),
        "class_size_distribution":dict(sorted(Counter(cardinalities).items())),
        "total_class_size":sum(cardinalities),
        "pair_checks":incompatible+beyond_interval,
        "CRT_incompatible_pairs":incompatible,
        "CRT_first_intersection_beyond_200":beyond_interval,
        "least_positive_CRT_intersection":least_crt_intersection,
        "heft_numerator":heft.numerator,"heft_denominator":heft.denominator,
        "heft_minus_one_numerator":(heft-1).numerator,
        "heft_decimal":str(float(heft)),
        "position_100_modulus":assigned[99],"position_101_modulus":assigned[100],
        "complete_coverage_vector":assigned,
    },indent=2))


if __name__ == "__main__":
    main()
