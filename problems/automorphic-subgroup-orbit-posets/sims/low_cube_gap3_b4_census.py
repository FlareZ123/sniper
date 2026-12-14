#!/usr/bin/env python3
"""Universal dual capacities for G=R7^r+R4^s, using the same 55 pairs."""
import collections
import json
from pathlib import Path
from low_cube_gap4_dictionary import quotient_type
from universal_padic15 import Series

HERE=Path(__file__).resolve().parent


def run():
    t=Series.variable(8)
    ps=json.loads((HERE/'low_cube_gap4_pairs15.json').read_text())
    counts=collections.Counter();ranks=collections.defaultdict(collections.Counter);records=[]
    for obj in ps:
        torsion_exps=[min(e,3) for e in obj['exps']];gens=[]
        for row in obj['monomial_generators']:
            g=[]
            for degree,e in zip(row,obj['exps']):
                shift=max(e-3,0)
                if degree is None:g.append(0)
                else:
                    assert degree>=shift
                    g.append(t**(degree-shift))
            gens.append(g)
        qt,cert=quotient_type(torsion_exps,gens,L=8)
        capacity=(len(obj['orders']),len(qt))
        rank=7*capacity[0]+4*capacity[1]-sum(obj['exps'])
        assert rank>=0
        counts[capacity]+=1;ranks[capacity][rank]+=1
        records.append(dict(name=obj['name'],dual_capacity=capacity,
                            torsion_quotient_type=qt,pivots=cert['valuations'],minimal_rank=rank))
    out=dict(records=records,capacity_counts={str(k):v for k,v in sorted(counts.items())},
             rank_counts={str(k):dict(sorted(v.items())) for k,v in sorted(ranks.items())},
             universal_unit_pivot_systems=len(records))
    (HERE/'low_cube_gap3_b4_census.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='records'},indent=2))


if __name__=='__main__':run()
