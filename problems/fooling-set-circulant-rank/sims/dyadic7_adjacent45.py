#!/usr/bin/env python3
"""Exact strict-subtarget census for X=128, P=27, q=127.

Reuses the frozen conductor-cover constraints and previously proved exclusion
lemmas, with the established b=6 CRT theorem available for projected ranks.
A surviving mask is not asserted feasible.
"""
from collections import Counter
import json
import sys
import dyadic_cover_next49 as cover
from dyadic_exact6_agent49 import exclude, canon

prior_lb = cover.exactlb
def improved_lb(b,p,a,q):
    if b == 6:
        return cover.target((64,p**a,q))
    return prior_lb(b,p,a,q)
cover.exactlb = improved_lb

def main(exe):
    b,p,a,q,T = 7,3,3,127,3554
    T,n,mins = cover.search(b,p,a,q,T,exe)
    print("B&B",n,"minimal masks",len(mins),flush=True)
    full = cover.expand(b,p,a,q,T,mins)
    print("Full strict masks",len(full),flush=True)
    reps = Counter(canon(S) for S in full)
    ct = Counter()
    residual = []
    for S,m in sorted(reps.items()):
        status = exclude(frozenset(S),b,p,a,q)
        ct[status] += m
        if status == "surviving":
            cost = sum(cover.phi(2,i)*cover.phi(p,j)*cover.phi(q,k) for i,j,k in S)
            residual.append({"cost":cost,"multiplicity":m,"support":S})
    assert sum(ct.values()) == len(full)
    print("COUNTS",dict(ct),flush=True)
    print("RESIDUAL",json.dumps(residual,separators=(",",":")),flush=True)
    with open("dyadic7-residual-agent45.json","w") as f:
        json.dump({"profile":[b,p,a,q],"target":T,"nodes":n,"minima":len(mins),"masks":len(full),"counts":dict(ct),"residual":residual},f,indent=2)
    if not residual:
        print("LOWER BOUND PASS (conditional on inherited analytic results)",flush=True)
    else:
        print("INCONCLUSIVE: residual masks need further mathematical exclusion",flush=True)

if __name__ == "__main__":
    main(sys.argv[1])
