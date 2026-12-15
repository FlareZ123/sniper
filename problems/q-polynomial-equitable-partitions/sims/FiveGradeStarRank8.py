#!/usr/bin/env python3
"""Exact 5-supported null-vector exclusion, odd squarefree d=5.

The mathematical bridge and choice-of-representatives lemma are in
im-results/five-grade-residue-rank-agent8.md. Grades are numbered 1..5.
Only necessary unordered-pair constraints are imposed. No numerical-prime
cutoff, representative grade-occurrence assumption, or orientation quotient.
"""
from itertools import product
from collections import Counter
import json

LABELS=tuple(range(1,6))
PAIRS=tuple((a,b) for a in LABELS for b in LABELS if a<=b)

def role_ok(block,sigma,absent):
    if not absent:
        return True
    c=lambda i: i in block
    return c(sigma) in (c(2),c(3)) and (c(1)==c(2) or c(3)==c(sigma))

def families():
    # 2-block graph is K1,3 plus an isolated label. All three edges occur.
    for center,isolated in product(LABELS,repeat=2):
        if center==isolated:
            continue
        blocks=tuple(frozenset((center,leaf)) for leaf in LABELS
                     if leaf not in (center,isolated))
        for sigma in (1,2):
            for roles in product((False,True),repeat=3):
                if all(roles):
                    continue # all-absent case already excluded
                if all(role_ok(b,sigma,a) for b,a in zip(blocks,roles)):
                    yield center,isolated,sigma,blocks,roles

def feasible(blocks,roles,required):
    n=len(blocks)
    N=1<<n
    absent=sum(1<<p for p,a in enumerate(roles) if a)
    sig=lambda p,pair: sum(i in blocks[p] for i in pair)
    axes=[(2,3) if a else (1,2) for a in roles]
    steps=[1 if not a and ((1 in b)!=(2 in b)) else 2
           for b,a in zip(blocks,roles)]
    # Fixed axis pairs, all other pairs including scalars. A first
    # pair meeting an absent axis must be exactly (1,2).
    domains=[None]+[PAIRS for _ in range(1,N)]
    for p,pair in enumerate(axes):
        domains[1<<p]=(pair,)
    for m in range(1,N):
        if m&absent:
            domains[m]=tuple(pair for pair in domains[m]
                             if pair[0]!=1 or pair==(1,2))
    order=sorted(range(1,N),key=lambda m:(m.bit_count(),m))
    assignment=[None]*N
    visits=0
    def dfs(k):
        nonlocal visits
        visits+=1
        if k==len(order):
            # Each actual p-unit trace slab is nonconstant mod p.
            # Radiality of the trace in a type transfers this test.
            for p in range(n):
                if all(sig(p,assignment[m])==sig(p,axes[p])
                       for m in order if m&(1<<p)):
                    return False
            if required is not None and not any(
                m&(1<<required) and assignment[m]==(1,2) for m in order
            ):
                return False
            return True
        m=order[k]
        for pair in domains[m]:
            ok=True
            for p in range(n):
                if not(m&(1<<p)):
                    continue
                prev=m^(1<<p)
                if not prev:
                    continue # do not impose grade-step at zero frequency
                other=assignment[prev]
                if sig(p,pair)!=sig(p,other) or max(
                    abs(pair[j]-other[j]) for j in (0,1)
                )>steps[p]:
                    ok=False
                    break
            if ok:
                assignment[m]=pair
                if dfs(k+1):
                    return True
        assignment[m]=None
        return False
    return dfs(0),visits

def main():
    totals=Counter()
    residual=[]
    for center,isolated,sigma,blocks,roles in families():
        totals[f"sigma{sigma}_families"]+=1
        # Representatives may be chosen separately for each absent type.
        # We deliberately do NOT demand simultaneous first witnesses.
        required=[p for p,a in enumerate(roles) if a] or [None]
        answers=[]
        for p in required:
            possible,visits=feasible(blocks,roles,p)
            totals["cube_calls"]+=1
            totals["visits"]+=visits
            answers.append(possible)
        if all(answers):
            residual.append((center,isolated,sigma,roles))
    totals["surviving_families"]=len(residual)
    print(json.dumps(dict(sorted(totals.items())),sort_keys=True))
    assert totals["sigma1_families"]==88
    assert totals["sigma2_families"]==88
    assert not residual,residual

if __name__=="__main__":
    main()
