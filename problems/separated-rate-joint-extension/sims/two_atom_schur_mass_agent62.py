#!/usr/bin/env python3
"""Exact conditional-binomial checks for the two-atom Schur-mass theorem.

No numerical or finite-scan premise is used for the asymptotic theorem.
This diagnostic checks the exact ratio/sign/telescoping identities, including
integer modes, endpoint cases and both total-degree parities.
"""

import json
import sys
from math import comb
from pathlib import Path


def boundary_polynomial_check():
    """Check theta*(p+1)*z-(1-theta+theta*z) identically in p,theta,z."""
    def add(a,b):
        out=dict(a)
        for key,value in b.items():
            out[key]=out.get(key,0)+value
        return {key:value for key,value in out.items() if value}
    def sub(a,b):
        return add(a,{key:-value for key,value in b.items()})
    def mul(a,b):
        out={}
        for ka,va in a.items():
            for kb,vb in b.items():
                key=tuple(x+y for x,y in zip(ka,kb))
                out[key]=out.get(key,0)+va*vb
        return {key:value for key,value in out.items() if value}
    one={(0,0,0):1}
    p={(1,0,0):1}
    theta={(0,1,0):1}
    z={(0,0,1):1}
    lhs=sub(mul(mul(theta,add(p,one)),z),add(sub(one,theta),mul(theta,z)))
    rhs=sub(mul(mul(theta,p),z),sub(one,theta))
    assert lhs==rhs=={(1,1,1):1,(0,0,0):-1,(0,1,0):1}
    return {"verified":True,"variables":["p","theta","exp(-lambda)"],
            "normalized_bracket":"theta*p*exp(-lambda)-(1-theta)",
            "method":"formal integer polynomial identity"}


def check_row(numerator, denominator, total):
    assert 0 < 2 * numerator < denominator
    u, v, s = numerator, denominator, total
    # All binomial probabilities have the same denominator v**s.
    weights = [comb(s, q) * u**q * (v-u)**(s-q) for q in range(s+1)]
    assert sum(weights) == v**s
    top = s // 2
    mode = (u * (s+1)) // v
    direct = 0
    zero_ties = 0
    for q in range(1, top+1):
        p = s-q
        assert u * (p+1) * weights[q-1] == (v-u) * q * weights[q]
        difference = weights[q-1]-weights[q]
        contrast = v*q-u*(s+1)
        assert (difference > 0) == (contrast > 0)
        assert (difference == 0) == (contrast == 0)
        zero_ties += int(contrast == 0)
        direct += (s-2*q+1) * max(difference, 0)

    if mode >= top:
        telescoped = 0
    else:
        telescoped = ((s-2*mode-1)*weights[mode]
                      - 2*sum(weights[mode+1:top])
                      - (s-2*top+1)*weights[top])
    assert direct == telescoped >= 0
    return {"total": s, "mode": mode, "top": top,
            "mass_numerator": direct, "mass_denominator": v**s,
            "exact_zero_ties": zero_ties,
            "partition_checks": top}


def main():
    parameters = [(1,10),(1,4),(1,3),(3,8),(5,11),(19,40)]
    maximum_total = 160
    rows = 0
    partition_checks = 0
    ties = 0
    records = []
    retained_totals = {0,1,2,3,5,10,25,50,100,160}
    for u,v in parameters:
        retained = []
        for s in range(maximum_total+1):
            row = check_row(u,v,s)
            rows += 1
            partition_checks += row["partition_checks"]
            ties += row["exact_zero_ties"]
            if s in retained_totals:
                retained.append(row)
        records.append({"binomial_parameter": [u,v], "selected_rows": retained})
    result = {"status": "PASS", "scope": "exact conditional-binomial identities only",
              "parameters": len(parameters), "maximum_total": maximum_total,
              "binomial_rows": rows, "partition_checks": partition_checks,
              "exact_zero_ties": ties, "records": records,
              "asymptotic_claims": "proved analytically in the manuscript; not inferred here",
              "zero_atom_symbolic":boundary_polynomial_check()}
    out = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_suffix('.json')
    out.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({key:result[key] for key in (
        "status","parameters","binomial_rows","partition_checks","exact_zero_ties")}, indent=2))


if __name__ == '__main__':
    main()
