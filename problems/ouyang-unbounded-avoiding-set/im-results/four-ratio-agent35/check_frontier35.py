#!/usr/bin/env python3
"""Check complete bounded receipts and exact analytic frontier; not a DFS replay.

Use --rebuild-coverage to independently regenerate all central affine orbits.
The original aggregate already performed that census, as did the local check.
"""
import argparse
from collections import Counter
from fractions import Fraction
import json

from four_ratio_common35 import HERE,CAP,PINS,inputs,parse_case,coverage,sha


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rebuild-coverage',action='store_true')
    args=parser.parse_args()
    manifest=inputs();specs=manifest['cases']
    front=json.loads((HERE/'frontier35.json').read_text())
    agg=json.loads((HERE/'aggregate.json').read_text())
    certs=json.loads((HERE/'analytic-exclusions35.json').read_text())
    assert sha(HERE/'aggregate.json')==front['aggregate_sha256']
    assert agg['pins']==front['source_pins']==PINS
    assert agg['head']==front['head']=='2890ad7f5875e22fa4cd5e4d1680ddd39b3b5333'
    assert str(agg['run'])==str(front['run'])=='49347386365'
    assert {s['shard'] for s in agg['shards']}==set(range(64))
    rows={r['id']:r for r in agg['cases']}
    assert len(rows)==len(agg['cases'])==1229 and set(rows)==set(range(1229))
    for i,row in rows.items():
        parsed=parse_case(row['line'],specs[i])
        for key,value in parsed.items():assert row[key]==value
        assert row['result'] in ('UNSAT','UNKNOWN')
    unknown={i for i,r in rows.items() if r['result']=='UNKNOWN'}
    assert len(unknown)==85 and sum(r['result']=='UNSAT' for r in rows.values())==1144
    assert agg['errors']==[{'non_unsat':{str(i):'UNKNOWN' for i in unknown}}]
    expected_orders=[dict(order=r['order'],surplus=r['delta'],central_sets=r['central_sets'],
                         order3_excluded=len(r['order3_orbits']),middle_excluded=len(r['middle_orbits']),hard_cases=r['hard_orbits'])
                     for r in manifest['orders']]
    assert agg['orders']==expected_orders
    if args.rebuild_coverage:assert coverage(manifest)==expected_orders
    excluded=set()
    for cert in certs:
        i=cert['id'];assert i in unknown and i not in excluded
        case=specs[i];n,d,s=case['order'],case['surplus'],case['targets']
        assert cert['order']==n and cert['surplus']==d and cert['targets']==s
        assert cert['overlap_source_blob']=='76ca08d7ebe9a2146ae3996b5110811f426aa26c'
        lower={t:d+1 for t in s}
        for relation in cert['overlap_relations']:
            a,b,c,e=(relation[t] for t in ('a','b','c','d'))
            assert len({a,b,c,e})==4 and {a,b,c,e}==set(s)
            assert (3*a+b-2*c-2*e)%n==0
            lower[a]=max(lower[a],2*d)
        assert lower=={int(t):v for t,v in cert['representation_lower_bounds'].items()}
        assert sum(lower.values())==cert['required_edges']>cert['available_edges']==(n+d)//2
        excluded.add(i)
    assert excluded=={883,1216}==set(front['analytic_case_ids'])
    remaining=unknown-excluded
    assert len(remaining)==83 and Counter(specs[i]['order'] for i in remaining)=={66:35,71:48}
    assert front['remaining']==[specs[i] for i in sorted(remaining)]
    for i in remaining:
        n,d=specs[i]['order'],specs[i]['surplus']
        assert (n,d) in ((66,6),(71,7)) and 13*n//129==d==n*n//729+1
    assert front['rho4_options']==[[5041,7],[726,1],[729,1]]
    assert Fraction(5041,5103)==Fraction(5041,7)/729
    assert Fraction(484,79)<8 and Fraction(5041,667)<8 and Fraction(129,13)>9
    assert front['counts']['nodes']==sum(r['nodes'] for r in rows.values())==4211303515
    print(json.dumps(dict(status='FRONTIER_PASS',total=1229,unsat=1144,capped=85,
                          analytic=2,remaining=83,remaining66=35,remaining71=48,
                          rebuilt_coverage=args.rebuild_coverage),sort_keys=True))


if __name__=='__main__':main()
