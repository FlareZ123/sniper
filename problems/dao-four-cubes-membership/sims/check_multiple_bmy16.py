#!/usr/bin/env python3
"""Scalar checks for the multiple-point extension; reuse the exact A50 engine."""
from itertools import product
import dao_arbitrary_contact50 as a50


def main():
    p = a50.penalty
    assert all(p(k) <= 264*(k-1)+120 for k in range(2,17))
    assert all(p(k)+p(l)+39*8 <= 69*8+264*(k+l-2)
               for k,l in product(range(2,17), repeat=2))
    assert 3*(8+1)-2*2*3 == 15
    assert 3*(26+1)-12 == 69
    assert 7+4-2 == 9
    assert 1587 > 6*96
    # A bad double-quadruple contact can be represented in the existing
    # conductor DP by the both-unit model; order 2 uses the good model.
    for k in (4,6,8):
        models = dict(a50.tangent_models(0,k//2,k))
        assert models[(0,0,k//2-1,k//2-1,1)] == 0
    triples, budgets = a50.coarse()
    assert len(triples) == 26 and len(budgets) == 13
    a50.fine(triples,budgets)
    print('PASS: 225 double-quadruple penalties, 3 bad local models, 26 coarse degree-15 triples, zero fine survivors')


if __name__ == '__main__':
    main()
