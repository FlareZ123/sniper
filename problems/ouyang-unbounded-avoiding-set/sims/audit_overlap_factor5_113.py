#!/usr/bin/env python3
"""Independent integer replay of the ten-site factor-five certificate.

No solver, source-generator import, inherited torsion potential, or prefiltered
word list is used. Enumerates all pairs of occupied left/right site masks and
checks the literal source graph degrees and the claimed telescoping bound.
"""
import argparse
import hashlib
import json
import time
from pathlib import Path

EXPECTED_SITES = ((-1,-1),(-1,0),(0,-1),(0,0),(0,1),
                  (1,-1),(1,0),(1,1),(2,0),(2,1))
TARGETS = ((0,0),(1,0),(0,1),(2,2))
SHIFTS = ((1,0),(0,1),(1,1))


def audit(path):
    raw=path.read_bytes();p=json.loads(raw);sites=tuple(map(tuple,p['P']))
    assert sites==EXPECTED_SITES
    assert p['factor']==5 and type(p['scale']) is int and p['scale']>0
    allowance=p.get('allowance',0)
    assert type(allowance) is int and allowance>=0
    potentials=p['x'];assert all(type(x) is int for x in potentials)
    index={point:i for i,point in enumerate(sites)};center=index[(0,0)]
    # Construct every oriented literal edge from coordinates.
    edges=[(i,j)for i,a in enumerate(sites)for j,b in enumerate(sites)
           if (a[0]-b[0],a[1]-b[1]) in TARGETS]
    assert len(edges)==25
    left_neighbors=[sum(1<<j for a,j in edges if a==i)for i in range(10)]
    right_neighbors=[sum(1<<i for i,b in edges if b==j)for j in range(10)]
    faces=[]
    for k,v in enumerate(SHIFTS):
        domain=sorted(a for a in sites if (a[0]+v[0],a[1]+v[1]) in index)
        left=[index[a]for a in domain]
        right=[index[(a[0]+v[0],a[1]+v[1])]for a in domain]
        assert p['over'][k]==[list(v),left,right]
        mapping={int(word):j for word,j in p['maps'][k].items()}
        assert all(0<=word<4**len(domain) and type(j) is int and
                   0<=j<len(potentials) for word,j in mapping.items())
        faces.append((left,right,mapping))
    assert len(p['over'])==len(p['maps'])==3
    # Precompute each binary mask's contribution to its face's base4 code.
    # The right-occupation contribution is twice the same binary code.
    packed=[]
    for left,right,mapping in faces:
        arrays=[]
        for selected in (left,right):
            arrays.append([sum(((mask>>j)&1)<<(2*i)for i,j in enumerate(selected))
                           for mask in range(1<<10)])
        packed.append((arrays[0],arrays[1],mapping))
    legal_count=0;zero_slack=0;minimum=None;maximum=None;by_center=[0]*4
    for left_mask in range(1<<10):
        # A right vertex with two occupied left neighbors cannot be occupied.
        allowed_right=sum(1<<j for j in range(10)
                          if (left_mask&right_neighbors[j]).bit_count()<=1)
        right_mask=allowed_right
        while True:
            if all(not ((left_mask>>i)&1) or
                   (right_mask&left_neighbors[i]).bit_count()<=1 for i in range(10)):
                # Both literal degrees are now <=1. This enumeration is
                # equivalent to visiting all 4^10 occupation words once.
                ca=(left_mask>>center)&1;cd=(right_mask>>center)&1
                q=ca+cd-1;c=ca*cd
                divergence=0
                for lp,rp,mapping in packed:
                    code_left=lp[left_mask]+2*lp[right_mask]
                    code_right=rp[left_mask]+2*rp[right_mask]
                    assert code_left in mapping and code_right in mapping
                    divergence+=potentials[mapping[code_left]]-potentials[mapping[code_right]]
                slack=p['scale']*(c-5*q)+allowance-divergence
                assert slack>=0,(left_mask,right_mask,slack)
                minimum=slack if minimum is None else min(minimum,slack)
                maximum=slack if maximum is None else max(maximum,slack)
                zero_slack+=slack==0;legal_count+=1;by_center[ca+2*cd]+=1
            if right_mask==0:break
            right_mask=(right_mask-1)&allowed_right
    assert legal_count==109536
    return {'status':'PASS','packet_sha256':hashlib.sha256(raw).hexdigest(),
            'source_sites':10,'literal_edges':len(edges),
            'legal_words':legal_count,'legal_words_by_center_symbol':by_center,
            'factor':5,'scale':p['scale'],'additive_local_allowance':allowance,
            'global_conclusion':f"r_anchor >= 5*surplus - ({allowance}/{p['scale']})*group_order",
            'exact_factor5_order_cutoff':None if allowance==0 else (p['scale']-1)//allowance,
            'minimum_integer_slack':minimum,
            'maximum_integer_slack':maximum,'zero_slack_words':zero_slack,
            'face_sizes':[len(face[0])for face in faces],
            'potential_entries':len(potentials),
            'minimum_potential':min(potentials),'maximum_potential':max(potentials)}


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('packet',type=Path)
    ap.add_argument('--report',type=Path);args=ap.parse_args();tick=time.time()
    report=audit(args.packet);report['seconds']=time.time()-tick
    if args.report:args.report.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
