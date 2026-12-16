#!/usr/bin/env python3
"""Exact local certificate for the one-overlap pair-block repair.

The analytic proof maps every conflict to these literal tag-fiber graphs.
This checker proves the finite local repair and its optimal deletion count;
it does not claim to formalize the whole arbitrary-group lift.
"""
from itertools import product
import json

def legal(vertices,edges):
    return all(sum(v in e and e[0] in vertices and e[1] in vertices for e in edges)<=1 for v in vertices)

reports=[]
for m in range(1,5):
    tags=list(product((0,1),repeat=m))
    vertices={(side,k) for side in 'LR' for k in tags}
    edges=[]
    for k in tags:
        edges.append((('R',k),('L',k)))
        if k[0]==0:
            kp=(1,)+k[1:]
            edges.append((('R',k),('L',kp)))
    deleted={('R',k) for k in tags if k[0]==0}
    retained=vertices-deleted
    assert len(deleted)==2**(m-1)
    assert legal(retained,edges)
    components=[]
    for tail in product((0,1),repeat=m-1):
        ks=[(b,)+tail for b in (0,1)]
        comp={(side,k) for side in 'LR' for k in ks}
        ces=[e for e in edges if e[0] in comp]
        assert len(ces)==3
        local=list(comp)
        maxima=0
        for bits in product((0,1),repeat=4):
            chosen={v for v,b in zip(local,bits) if b}
            if legal(chosen,ces): maxima=max(maxima,len(chosen))
        assert maxima==3
        components.append(comp)
    assert set().union(*components)==vertices
    assert sum(map(len,components))==len(vertices)
    reports.append({'split_coordinates':m,'vertices':len(vertices),'edges':len(edges),'paths':len(components),'deleted':len(deleted),'max_retained_per_path':3})
print(json.dumps({'status':'PASS','local_masks_per_path':16,'reports':reports},indent=2))
