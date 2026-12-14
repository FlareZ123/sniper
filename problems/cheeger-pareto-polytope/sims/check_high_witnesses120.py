#!/usr/bin/env python3
"""Exact standard-library replay of twelve rejected high-h candidates."""
import json
from itertools import combinations
from pathlib import Path


def build(ppairs, hpairs, balanced_h=True, q_matchings=False):
    P=[[f"P{i}:{v}" for v in range(8)] for i in range(4)]
    H=[f"H:{v}" for v in range(4)]
    edges=set()
    def add(u,v):
        edge=tuple(sorted((u,v)))
        assert u!=v and edge not in edges
        edges.add(edge)
    for cell in P:
        for u in cell[:3]:
            for v in cell[3:]:
                add(u,v)
    for u,v in combinations(H,2):
        add(u,v)
    for i,j in combinations(range(4),2):
        for p in (i,j):
            pairs=ppairs[f"{i}{j}:{p}"]
            assert sorted(v for pair in pairs for v in pair)==list(range(8))
            assert all(len(pair)==2 for pair in pairs)
            for t,pair in enumerate(pairs):
                for v in pair:
                    add(P[p][v],f"Q{i}{j}:{t}")
        rows=hpairs[f"{i}{j}"]
        assert all(len(row)==2 and len(set(row))==2 for row in rows)
        if balanced_h:
            assert sorted(v for row in rows for v in row)==[0,0,1,1,2,2,3,3]
        for t,row in enumerate(rows):
            for v in row:
                add(H[v],f"Q{i}{j}:{t}")
        if q_matchings:
            for t in (0,2):add(f"Q{i}{j}:{t}",f"Q{i}{j}:{t+1}")
    vertices={v for edge in edges for v in edge}
    assert len(vertices)==60 and len(edges)==210+12*q_matchings
    return vertices,edges


def check(record, ppairs, hpairs, balanced_h=True, q_matchings=False):
    vertices,edges=build(ppairs,hpairs,balanced_h,q_matchings)
    selected=set(record["selected"])
    assert 0<len(selected)==record["size"]<=30
    assert selected<=vertices
    cut=sum((u in selected)!=(v in selected) for u,v in edges)
    assert cut==record["cut"]
    assert cut-2*len(selected)==record["exact_slack"]<0
    return {"mode":record.get("mode","original"),"size":len(selected),"cut":cut}


def check_hub_record(record):
    # Independent literal adjacency reconstruction; this does not call the
    # compressed count/profile formulas that discovered these cuts.
    edges=set()
    def add(u,v):
        edge=tuple(sorted((u,v)))
        assert u!=v and edge not in edges
        edges.add(edge)
    for i in range(4):
        for u in range(2):
            for v in range(2,8):add(f"P{i}:{u}",f"P{i}:{v}")
        for v in (2,4,6):add(f"P{i}:{v}",f"P{i}:{v+1}")
        if record["P_hub_edges"]:add(f"P{i}:0",f"P{i}:1")
    for u,v in combinations(range(4),2):add(f"H:{u}",f"H:{v}")
    for i,j in combinations(range(4),2):
        for t in range(4):
            q=f"Q{i}{j}:{t}"
            for p in (i,j):
                for v in (0,1):add(q,f"P{p}:{v}")
            for v in (0,1):add(q,f"H:{v}")
        if record["Q_matchings"]:
            for t in (0,2):add(f"Q{i}{j}:{t}",f"Q{i}{j}:{t+1}")
    if record.get("residual_port_moves"):
        for i,j in [(0,1),(2,3)]:
            add(f"Q{i}{j}:0",f"Q{i}{j}:1")
            for p in (i,j):
                for t,hub,leaf in [(0,0,2),(1,1,3)]:
                    edges.remove(tuple(sorted((f"Q{i}{j}:{t}",f"P{p}:{hub}"))))
                    add(f"Q{i}{j}:{t}",f"P{p}:{leaf}")
    assert len(edges)==record["edges"]
    vertices={v for edge in edges for v in edge}
    assert len(vertices)==60
    witness=record["witness"];selected=set(witness["selected"])
    assert selected<=vertices and len(selected)==witness["size"]<=30
    cut=sum((u in selected)!=(v in selected) for u,v in edges)
    assert cut==witness["cut"]
    assert cut-2*len(selected)==witness["expansion_slack"]<0
    return {"mode":f"two_clone_{len(edges)}","size":len(selected),"cut":cut}


if __name__=="__main__":
    root=Path(__file__).parent
    original=json.loads((root/"high-candidate120-milp.json").read_text())[0]
    pairs=[(0,3),(1,4),(2,5),(6,7)]
    ppairs={f"{i}{j}:{p}":pairs for i,j in combinations(range(4),2) for p in (i,j)}
    hpairs={f"{i}{j}":[(t,(t+1)%4) for t in range(4)] for i,j in combinations(range(4),2)}
    checks=[check(original,ppairs,hpairs)]
    for record in json.loads((root/"high-variants120-milp.json").read_text()):
        assert record["objective"]=="expansion"
        checks.append(check(record,record["P_pairs"],record["H_pairs"]))
    typea={"mode":"typeA_singleton_ports","size":27,"cut":52,"exact_slack":-2,
           "selected":[f"H:{v}" for v in range(4)]+[f"P3:{v}" for v in range(8)]+
               [f"Q{i}3:{t}" for i in range(3) for t in range(4)]+
               ["P2:3","Q02:0","Q12:0"]}
    typea_h={f"{i}{j}":[(0,1)]*4 for i,j in combinations(range(4),2)}
    checks.append(check(typea,ppairs,typea_h,balanced_h=False))
    for record in json.loads((root/"two_clone_templates120.json").read_text()):
        if record["status"]=="FAIL":checks.append(check_hub_record(record))
    k35=json.loads((root/"high-k35-matched222-milp.json").read_text())
    k35["mode"]="typeA_K35_matched_222"
    checks.append(check(k35,ppairs,typea_h,balanced_h=False,q_matchings=True))
    residual=json.loads((root/"high-residual216-milp.json").read_text())
    checks.append(check_hub_record({"P_hub_edges":True,"Q_matchings":False,
        "residual_port_moves":True,"edges":216,"witness":{
            "selected":residual["selected"],"size":residual["size"],
            "cut":residual["cut"],"expansion_slack":residual["exact_slack"]}}))
    assert len(checks)==12
    print("PASS "+json.dumps(checks,sort_keys=True))
