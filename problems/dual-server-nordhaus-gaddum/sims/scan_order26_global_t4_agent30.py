#!/usr/bin/env python3
"""Exact canonical reduction for n26,b7,A10 global ordinary-domination four."""
import json
import residual_witness_agent23 as E
import stratified_frontier_agent1 as B
from colored_domination_frontier import global_degree_lower,global_reference


def verify():
    n,b,A,t=26,7,10,4
    rows=[];threshold=None
    for l in range(2,n-1):
        if B.paircase(n,0,0,l,A):threshold=l;break
        d0=global_degree_lower(n,b,A,l,t)
        for d in range(d0,n):
            if (B.dense(n,0,0,d,A) or B.low(n,0,0,d,l,A)
                or B.hybrid(n,0,d,l,A) or global_reference(n,b,l,d,A,t)):
                continue
            for q in range(1,l):
                if not E.spectrum(n,b,t,A,(d,l,q)):rows.append([d,l,q])
        E.clear()
    assert rows==[[5,2,1],[6,2,1]] and threshold==4
    return {'parameters':[n,b,A,t],'remaining_exact_spectra':rows,
            'pair_threshold':threshold,
            'closure':'order26-global-t4-agent30.md'}


if __name__=='__main__':print(json.dumps(verify(),indent=2))
