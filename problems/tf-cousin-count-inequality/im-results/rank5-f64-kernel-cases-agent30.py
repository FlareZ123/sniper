#!/usr/bin/env python3
"""Generate all binary quotient codes for the maximal rank-two kernel fiber.
Usage: python3 rank5-f64-kernel-cases-agent30.py > /tmp/cases.txt
Then compile and run rank5-f64-kernel-check-agent30.cpp on /tmp/cases.txt.
All seven symbols, subspaces and row constraints are defined in the proof.
"""
import argparse
parser=argparse.ArgumentParser()
parser.add_argument("--deficiency",type=int,choices=(1,2),default=1)
args=parser.parse_args()
edges=[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
proj=[0]+[(15^(1<<i)^(1<<j)) if (i<2)!=(j<2) else 0 for i,j in edges]

def lin(xs,x):
    z=0
    for i,a in enumerate(xs):
        if x>>i&1:z^=a
    return z

ker=[x for x in range(128) if lin(proj,x)==0]
assert len(ker)==16

def subspaces(vs):
    S={frozenset([0])}
    for _ in range(4):
        T=set(S)
        for h in S:
            for v in vs:
                if v not in h:T.add(h|frozenset(x^v for x in h))
        S=T
    return S

def rank(xs):
    span={0}
    for x in xs:span|={a^x for a in span}
    return len(span).bit_length()-1

def quotient(R):
    lookup={x:0 for x in R}; d=0
    for v in range(1,128):
        if v not in lookup:
            lookup.update({x^v:y^(1<<d) for x,y in list(lookup.items())});d+=1
    assert len(lookup)==128
    return d,[lookup[1<<i] for i in range(7)]

cases=[]
spaces=subspaces(ker)
assert len(spaces)==67 # total subspaces of a binary 4-space
for R in sorted(spaces,key=lambda r:(len(r),sorted(r))):
    if len(R)<4:continue
    a,vs=quotient(R)
    if any(rank([vs[0]]+[vs[e+1] for e,(i,j) in enumerate(edges) if t in (i,j)]) not in range(a-args.deficiency,a) for t in range(4)):continue
    sq=[]
    for v in range(16):
        x,y,p,z=[v>>i&1 for i in range(4)]
        t=[x,x^p,y,y^p]
        w=vs[0] if z else 0
        for i,(j,k) in enumerate(edges):
            if t[j] and t[k]:w^=vs[i+1]
        sq.append(w)
    cases.append((a,sq))
expected={1:{3:1,4:10,5:8},2:{3:1,4:15,5:33}}[args.deficiency]
assert {i:sum(a==i for a,_ in cases) for i in range(3,6)}==expected
print(len(cases))
for a,sq in cases: print(a,*sq)
