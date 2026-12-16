#!/usr/bin/env python3
"""Literal, bounded exact replay of the mixed-rank relation-budget examples."""
from __future__ import annotations

import itertools
import json


def check(rank):
    # Coordinates are residues modulo 8,4,...,4. The three occurrences of g
    # retain separate actual labels. Markers are handled by the written proof.
    mods=(8,)+(4,)*rank
    g=(1,)+(0,)*rank
    hs=[(0,)+tuple(int(i==j) for j in range(rank)) for i in range(rank)]
    ds=[g,g,g]+hs+[(2,)+(1,)*rank]
    minimum=None
    count=0
    lengths=set()
    visited=0
    for signs in itertools.product((-1,0,1),repeat=len(ds)):
        visited+=1
        value=tuple(sum(s*d[j] for s,d in zip(signs,ds))%m for j,m in enumerate(mods))
        if not any(value) or any((2*x)%m for x,m in zip(value,mods)):
            continue
        length=2*sum(s!=0 for s in signs)
        count+=1
        lengths.add(length)
        minimum=length if minimum is None else min(minimum,length)
    expected=2*rank+6
    assert minimum==expected and lengths=={expected}
    assert count==12*(2**rank)-6
    witness=[1,1,0]+[-1]*rank+[1]
    value=tuple(sum(s*d[j] for s,d in zip(witness,ds))%m for j,m in enumerate(mods))
    assert value==(4,)+(0,)*rank
    return {"rank":rank,"parent_moduli":mods,"quotient_moduli":(4,)+(2,)*rank,"nu":rank+3,"deletion_excess":len(ds),"signed_difference_selections":visited,"nonzero_involution_relations":count,"minimum_actual_labels":minimum,"all_nonzero_relation_lengths":sorted(lengths),"holds_R":expected-1,"witness_difference_signs":witness}


if __name__=="__main__":
    rows=[check(r) for r in range(1,6)]
    print(json.dumps({"status":"PASS","scope":"complete literal finite checks r=1..5; all-r theorem analytic","rows":rows},indent=2,sort_keys=True))
