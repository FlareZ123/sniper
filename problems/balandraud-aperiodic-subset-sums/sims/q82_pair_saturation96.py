#!/usr/bin/env python3
"""Exact bounded carry check of the 240 saturated nine-pair Q=C8xC2 cases.

This is not a census of general colored configurations. The reduction of all
nine-pair configurations to these 240 cases is a separate group-algebra lemma.
No case normalization other than independent signs and pair permutation is used.
"""
from __future__ import annotations

import argparse
import collections
import itertools
import json
from pathlib import Path


ODD=((1,0),(3,0),(1,1),(3,1))
EVEN=((0,1),(2,1),(4,1))


def profiles():
    for counts in itertools.product(range(9),repeat=4):
        if sum(counts)!=8 or (counts[2]+counts[3])%2!=1:continue
        for even in EVEN:
            yield counts,even,tuple(q for q,n in zip(ODD,counts) for _ in range(n))+(even,)


def equation(qs,signs):
    x=sum(q[0]*s for q,s in zip(qs,signs))
    y=sum(q[1]*s for q,s in zip(qs,signs))
    if x%8 or y%2:return None
    lhs=sum(1<<i for i,s in enumerate(signs) if s)
    rhs=((x//8)&1)|(((y//2)&1)<<1)
    return lhs,rhs


def check(qs):
    basis={};rows=[];examined=0
    for size in range(1,9):
        for support in itertools.combinations(range(9),size):
            for remaining in itertools.product((-1,1),repeat=size-1):
                signs=[0]*9
                for i,s in zip(support,(1,)+remaining):signs[i]=s
                eq=equation(qs,signs)
                if eq is None:continue
                examined+=1
                lhs,rhs=eq;comb=0
                while lhs:
                    lead=lhs.bit_length()-1
                    if lead not in basis:
                        index=len(rows);rows.append(tuple(signs))
                        basis[lead]=(lhs,rhs,comb^(1<<index))
                        break
                    a,b,c=basis[lead]
                    lhs^=a;rhs^=b;comb^=c
                else:
                    if rhs:
                        cert=[tuple(signs)]+[row for i,row in enumerate(rows) if comb>>i&1]
                        a=b=0
                        for row in cert:
                            x,y=equation(qs,row);a^=x;b^=y
                            assert 0<sum(s!=0 for s in row)<=8
                        assert a==0 and b!=0
                        return {"feasible":False,"pair_budget":size,"equations_examined":examined,"certificate":cert}
    answer=[0]*9
    for lead,(lhs,rhs,_) in sorted(basis.items()):
        for i in range(lead):
            if lhs>>i&1:rhs^=answer[i]
        answer[lead]=rhs
    return {"feasible":True,"equations_examined":examined,"lift_bits":answer}


if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--output",type=Path);a=p.parse_args()
    results=[];hist=collections.Counter();equations=0
    for counts,even,qs in profiles():
        result=check(qs);equations+=result["equations_examined"]
        results.append({"odd_multiplicities":counts,"even_color":even,"colors":qs,**result})
        if result["feasible"]:print(json.dumps(results[-1]),flush=True)
        else:hist[result["pair_budget"]]+=1
    assert len(results)==240
    out={"status":"ALL_INFEASIBLE" if all(not r["feasible"] for r in results) else "FEASIBLE","quotient_moduli":[8,2],"parent_moduli":[16,4],"scope":"240 saturated all-pair profiles only; no general class census","profiles":240,"pair_budget_histogram":dict(sorted(hist.items())),"equations_examined":equations,"results":results}
    if a.output:a.output.write_text(json.dumps(out,indent=2)+"\n")
    print(json.dumps({k:v for k,v in out.items() if k!="results"},sort_keys=True))
