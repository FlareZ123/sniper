"""Exact small parameter rows for the SRG exception; no graph claim."""

import json
from math import isqrt


def rows():
    result = []
    for s in (10, 22, 34):
        for r in range(1, 334, 2):
            a = r+s+1
            p = 2*a+r
            if p > 1000 or a % 2 or p % 6 != 1 or 4*r <= s*s:
                continue
            rem = s*(s-1)-2*r
            if rem < 0 or rem % s:
                continue
            lam = rem//s
            discr = (lam-2)**2+4*(s-2)
            q = isqrt(discr)
            result.append(dict(s=s,r=r,a=a,lam=lam,p=p,Q=discr,
                               discriminant_square=(q*q == discr)))
    result.sort(key=lambda row:(row['s'],row['r']))
    expected = [(10,35,46,2,127,32), (10,45,56,0,157,36),
                (22,143,166,8,475,116), (22,165,188,6,541,96),
                (22,187,210,4,607,84), (22,209,232,2,673,80),
                (22,231,254,0,739,84)]
    assert [tuple(row[k] for k in ('s','r','a','lam','p','Q'))
            for row in result] == expected
    assert [row['p'] for row in result if row['discriminant_square']] == [157]
    return result


if __name__ == '__main__':
    print(json.dumps(rows(), indent=2))
