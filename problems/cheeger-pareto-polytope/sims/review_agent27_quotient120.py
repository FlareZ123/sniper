#!/usr/bin/env python3
"""Independent sparse-form replay of Agent 27's homogeneous quotient proof.

No Agent 27 program is imported. The inherited faces are reconstructed by
Agent 120's independent decoder. All row-span reasoning uses exact integers.
"""
import json
from functools import reduce
from math import gcd
from pathlib import Path
import review_order30_agent120 as r


def canonical(row):
    divisor=reduce(gcd,row,0)
    if not divisor:
        return row
    lead=next(x for x in row if x)
    if lead<0:
        divisor=-divisor
    return [x//divisor for x in row]


def echelon(forms):
    pivots={}
    for form in forms:
        row=canonical([form.get(v,0) for v in r.COLUMNS])
        for column,pivot in sorted(pivots.items()):
            if row[column]:
                a,b=pivot[column],row[column]
                row=canonical([a*x-b*y for x,y in zip(row,pivot)])
        if any(row):
            pivots[next(i for i,x in enumerate(row) if x)]=row
    return pivots


def follows(pivots,form):
    row=[form.get(v,0) for v in r.COLUMNS]
    for column,pivot in sorted(pivots.items()):
        if row[column]:
            a,b=pivot[column],row[column]
            row=canonical([a*x-b*y for x,y in zip(row,pivot)])
    r.require(not any(row),"claimed homogeneous identity outside inherited row span")


def reassign(mask,images):
    return sum(1<<images[i] for i in range(4) if mask & (1<<i))


def verify(base):
    source=(base/"formal/CheegerFourSharpDirector.lean").read_bytes()
    prior=(base/"sims/cheeger-equality-duals-agent57.json").read_bytes()
    r.require(r.sha256(source).hexdigest()=="b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14","source pin")
    r.require(r.sha256(prior).hexdigest()=="78ee164982e32140cf67f5336e3bd0fcca299769d803525b94017df276148401","dual pin")
    faces,report=r.reconstruct(source,json.loads(prior))
    totals={"shape_and_support":0,"triple_identities":0,"triple_sizes":0,
            "link_pair_identities":0,"incidence_values":0,"hub_mass_and_size":0}
    bounds=[(("w",9,15),[1,3,4,5,9],[2,8,9,10,12],[2,3,6,8,10],[1,4,5,6,12]),
            (("w",10,15),[1,2,3,6,10],[4,8,9,10,12],[1,2,3,5,9],[4,5,6,8,12]),
            (("w",12,15),[2,4,5,6,12],[1,8,9,10,12],[1,3,5,8,9],[2,3,4,6,10])]
    for leaf,face in faces.items():
        basis=echelon(face)
        common=[]
        for a in r.CELLS:
            if a.bit_count()<=2:
                common.append(r.combine([(15,{("u",a):1}),(-(2 if a.bit_count()==1 else 1),r.N)]))
                common.append({("m",a):1})
        common.append(r.combine([(15,r.size_form(r.HIGH)),(-1,r.N)]))
        for v in r.CANON:
            if v[0]!="w":
                continue
            a,b=v[1:]
            allowed=(a.bit_count()==1 and b.bit_count()==2 and a&b==a or
                     a.bit_count()==2 and (b.bit_count()==3 and a&b==a or b==15) or
                     a.bit_count()==3 and b==15)
            if not allowed:
                common.append({v:1})
        for form in common:
            follows(basis,form);totals["shape_and_support"]+=1
        for t in (7,11,13,14):
            inside=[i for i in range(4) if t&(1<<i)]
            images=inside+[i for i in range(4) if i not in inside]
            a,b,c=([reassign(v,images) for v in values] for values in
                   ([1,2,3,5,6,7],[1,3,4,5,6,7],[1,8,9,10,12]))
            follows(basis,r.combine([(5,r.cut_form(a)),(5,r.cut_form(b)),(5,r.cut_form(c)),
                                     (10,{("m",t):1}),(-7,r.N)]))
            totals["triple_identities"]+=1
            for cells in (a,b):
                follows(basis,r.combine([(15,r.size_form(cells)),(-7,r.N),(-15,{("u",t):1})]))
                totals["triple_sizes"]+=1
            follows(basis,r.combine([(15,r.size_form(c)),(-7,r.N)]));totals["triple_sizes"]+=1
        triples={7,11,13,14}
        physical=face+[{v:1} for v in r.CANON if
                       v[0] in ("u","m") and v[1] in triples or
                       v[0]=="w" and (v[1] in triples or v[2] in triples)]
        basis=echelon(physical)
        for v,l1,l2,u1,u2 in bounds:
            for cells in (l1,l2,u1,u2):
                follows(basis,r.combine([(15,r.size_form(cells)),(-7,r.N)]))
            follows(basis,r.combine([(3,r.cut_form(l1)),(3,r.cut_form(l2)),(-2,r.N),(-12,{v:1})]))
            follows(basis,r.combine([(5,r.cut_form(u1)),(5,r.cut_form(u2)),(-6,r.N),(20,{v:1})]))
            totals["link_pair_identities"]+=2
        physical += [r.combine([(15,{v:1}),(-1,r.N)]) for v,*_ in bounds]
        basis=echelon(physical)
        for v in r.CANON:
            if v[0]!="w":
                continue
            a,b=v[1:]
            allowed=a.bit_count()==1 and b.bit_count()==2 and a&b==a or a.bit_count()==2 and b==15
            if allowed:
                follows(basis,r.combine([(15,{v:1}),(-1,r.N)]));totals["incidence_values"]+=1
        follows(basis,r.combine([(5,{("m",15):1}),(-2,r.N)]))
        follows(basis,r.combine([(15,{("u",15):1}),(-1,r.N)]))
        totals["hub_mass_and_size"]+=2
    r.require(totals=={"shape_and_support":368,"triple_identities":16,"triple_sizes":48,
                       "link_pair_identities":24,"incidence_values":72,"hub_mass_and_size":8},"coverage totals")
    report.update(totals)
    return report


if __name__=="__main__":
    base=Path(__file__).resolve().parents[1]
    report=verify(base)
    print("PASS",json.dumps(report,sort_keys=True))
    (base/"sims/review-agent27-quotient120.json").write_text(json.dumps(report,indent=2,sort_keys=True)+"\n")
