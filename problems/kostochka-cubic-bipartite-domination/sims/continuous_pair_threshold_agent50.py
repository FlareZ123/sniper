#!/usr/bin/env python3
"""Explore whether distance>=5 permits the stronger continuous CSS target."""
from itertools import product
from collections import Counter
import json
from distance_three_boundary_smt_agent50 import Solver,patterns,encode

def cross_shared(p):
    return any(any(x<2 for x in b) and any(x>=2 for x in b) for b in p)

def main():
    ps=[p for p in patterns((2,2,2,2)) if not cross_shared(p)]
    assert len(ps)==4
    solver=Solver()
    count=Counter()
    for pa,pb in product(ps,repeat=2):
        reason,smt=encode((),(),pa,pb,1)
        if smt is None:
            count[reason]+=1
            continue
        result=solver.solve(smt);count[result]+=1
        if result!='unsat':
            print(json.dumps({'pa':[sorted(x) for x in pa],
                              'pb':[sorted(x) for x in pb],
                              'result':result}),flush=True)
            if result=='sat':
                print(solver.solve(smt+'\n(get-model)'),flush=True)
    print(dict(count),flush=True)
    assert sum(count.values())==16 and set(count)<= {'unsat','state-upper-bound','fixed-c4','sat'}
if __name__=='__main__':main()
