#!/usr/bin/env python3
"""Reproduce the arbitrary-degree (2,4) and (3,3) exclusions.
Requires Python 3 and SymPy 1.14.0; does not need Z3 to verify cores.
"""
from pathlib import Path
import argparse,json
from collections import Counter
from fractional_pair_algebra_agent7 import geom,classify
from fractional_pair_geometry_agent7 import make
from linear_core_agent7 import verify
import sympy as sp


def main():
    p=argparse.ArgumentParser();p.add_argument('--pair',choices=['24','33','all'],default='all');args=p.parse_args()
    records=json.loads(Path(__file__).with_name('fractional_pair_cores_agent7.json').read_text())
    cert={(r['n'],r['m'],r['pattern'],r['h'],tuple(r['v'])):r['core'] for r in records}
    assert len(cert)==len(records)==32
    print('SymPy',sp.__version__,flush=True)
    for n,m,expected_patterns,expected_candidates in [(2,4,14,24),(3,3,31,8)]:
        if args.pair not in ('all',f'{n}{m}'):continue
        A,B,eqs,masks=geom(n,m);assert len(masks)==expected_patterns
        seen=set();totals=Counter()
        for idx in range(len(masks)):
            candidates,counts,nleaves=classify(n,m,idx);totals.update(counts)
            nchecked=0
            for h,v in candidates:
                key=(n,m,idx,h,v);assert key in cert,('missing core',key)
                s,meta,_=make(n,m,idx,h,v);assertions=[line for line in s.splitlines() if line.startswith('(assert ')]
                ids=cert[key];assert ids and len(ids)==len(set(ids)) and all(isinstance(i,int) and 0<=i<len(assertions) for i in ids)
                ok,stats=verify([assertions[i] for i in ids],n+m-1)
                assert ok,('core is satisfiable',key,ids)
                seen.add(key);nchecked+=1
            print(f'PATTERN {n}x{m} {idx:2d} leaves={nleaves} candidates={len(candidates)} exact_cores={nchecked}',flush=True)
        assert len(seen)==expected_candidates
        assert seen=={k for k in cert if k[:2]==(n,m)}
        print(f'PASS {n}x{m}: {len(masks)} collision patterns; {len(seen)} exact algebraic tuples; all cores independently UNSAT; leaf counts {dict(totals)}',flush=True)
if __name__=='__main__':main()
