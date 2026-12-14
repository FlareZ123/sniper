#!/usr/bin/env python3
"""Exact all-cut check: K2,6+3K2 P-cells, independent Q, common active H pair.

Each P has two independent hubs joined to all six leaves. The leaves form
three independent edges. Every Q vertex is joined to the two hubs of each
incident P and to H0,H1. H=K4, x(H0)=x(H1)=24.

This program uses integer arithmetic only. Its compression enumerates every
possible hub/leaf cardinality and takes the exact minimum internal leaf cut.
Q choices are independent and are minimized exactly by their integer marginal
costs, with the admissible cardinality constraint enforced.
"""
import json
from itertools import combinations, combinations_with_replacement
from pathlib import Path


def graph(hub_edges=False, q_matchings=False):
    P=[[f"P{i}:{v}" for v in range(8)] for i in range(4)]
    H=[f"H:{v}" for v in range(4)]
    edges=set()
    def add(u,v):
        edge=tuple(sorted((u,v)))
        assert u!=v and edge not in edges
        edges.add(edge)
    for cell in P:
        for u in cell[:2]:
            for v in cell[2:]:
                add(u,v)
        for v in [2,4,6]:
            add(cell[v],cell[v+1])
        if hub_edges:
            add(cell[0],cell[1])
    for u,v in combinations(H,2):
        add(u,v)
    for i,j in combinations(range(4),2):
        for t in range(4):
            q=f"Q{i}{j}:{t}"
            for p in (i,j):
                for v in P[p][:2]:
                    add(v,q)
            for v in H[:2]:
                add(v,q)
        if q_matchings:
            for t in (0,2):
                add(f"Q{i}{j}:{t}",f"Q{i}{j}:{t+1}")
    assert len(edges)==210+4*hub_edges+12*q_matchings
    assert len({v for e in edges for v in e})==60
    return edges


def counterexample(states,active,inactive,taken,hub_edges=False,q_matchings=False):
    selected={f"H:{v}" for v in list(range(active))+list(range(2,2+inactive))}
    for i,(a,leaves) in enumerate(states):
        selected.update(f"P{i}:{v}" for v in range(a))
        selected.update(f"P{i}:{v}" for v in range(2,2+leaves))
    for (i,j),amount in taken.items():
        selected.update(f"Q{i}{j}:{v}" for v in range(amount))
    edges=graph(hub_edges,q_matchings)
    cut=sum((u in selected)!=(v in selected) for u,v in edges)
    return {"selected":sorted(selected),"size":len(selected),"cut":cut,
            "mass":24*active,"expansion_slack":cut-2*len(selected),
            "mass_slack":cut-24*active}


def check(hub_edges=False,q_matchings=False):
    states=[(a,b) for a in range(3) for b in range(7)]
    pairlist=list(combinations(range(4),2))
    minima=[1000,1000]
    profiles=quadruples=skipped=0
    for quad in combinations_with_replacement(states,4):
        quadruples+=1
        total=sum(a+b for a,b in quad)
        # A matching on six vertices has minimum cut b mod2 among b-subsets,
        # attained by selecting whole consecutive pairs and at most one vertex.
        pcut=sum(6*a+2*b-2*a*b+b%2+hub_edges*a*(2-a) for a,b in quad)
        for active in range(3):
            for inactive in range(3):
                z=active+inactive; capacity=30-total-z
                if capacity<0:
                    skipped+=1;continue
                profiles+=1
                basecut=pcut+z*(4-z)+12*sum(a for a,b in quad)+24*active
                choices=sorted(((quad[i][0]+quad[j][0]+active,(i,j))
                                for i,j in pairlist),reverse=True)
                for objective in range(2):
                    slack=basecut-(2*(total+z) if objective==0 else 24*active)
                    taken={};used=0
                    for m,pair in choices:
                        coefficient=(4 if objective==0 else 6)-2*m
                        if coefficient>=0:break
                        amount=min(4,capacity-used)
                        used+=amount;taken[pair]=amount
                        slack+=amount*coefficient
                    # The Q matching contributes at least q mod2 in a cell.
                    # Greedy fills whole four-vertex cells and at most one
                    # partial cell, attaining total matching cut used mod2.
                    # All negative coefficients are even and at most -2, so
                    # discarding one selected vertex to remove odd parity
                    # cannot improve the objective.
                    if q_matchings:
                        slack+=used%2
                    minima[objective]=min(minima[objective],slack)
                    if slack<0:
                        witness=counterexample(quad,active,inactive,taken,hub_edges,q_matchings)
                        assert witness["expansion_slack" if objective==0 else "mass_slack"]==slack
                        assert witness["size"]<=30
                        return {"status":"FAIL","objective":objective,"witness":witness,
                                "states":quad,"active":active,"inactive":inactive}
    return {"status":"PASS","P_states":len(states),"unordered_P_quadruples":quadruples,
            "admissible_profiles":profiles,"skipped_profiles":skipped,
            "minimum_expansion_slack":minima[0],"minimum_mass_slack":minima[1]}


if __name__=="__main__":
    results=[]
    for hubs,matching in [(False,False),(False,True),(True,True)]:
        edges=graph(hubs,matching)
        result=check(hubs,matching)
        result.update(edges=len(edges),P_hub_edges=hubs,Q_matchings=matching)
        results.append(result)
        print(json.dumps(result,sort_keys=True),flush=True)
    assert [r["status"] for r in results]==["FAIL","FAIL","PASS"]
    Path(__file__).with_name("two_clone_templates120.json").write_text(json.dumps(results,indent=2)+"\n")
