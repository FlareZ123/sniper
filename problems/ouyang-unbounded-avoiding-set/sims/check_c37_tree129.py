#!/usr/bin/env python3
"""Replay the C37 four-label certificate and the C148 affine reduction.

The decision-tree checker is the independently implemented generic Checker
in check_c35_tree129.py. This wrapper adds the precise new subgroup and orbit
manifest. --census optionally verifies exact coverage against a supplied
complete normalized-candidate census; the manifest alone does not establish
that an external census was exhaustive.
"""
from __future__ import annotations
import argparse, hashlib, json, math
from pathlib import Path
from check_c35_tree129 import Checker


def check_affine_manifest(path, census=None):
    p=Path(path); data=json.loads(p.read_text()); n=data['order']
    assert n==148 and data['reference']==[0,4,12,13,47,124]
    assert data['subgroup_targets']==[0,4,12,124]
    assert data['subgroup_divisor']==4 and len(data['rows'])==20
    assert [x//4 for x in data['subgroup_targets']]==[0,1,3,31]
    assert set(data['subgroup_targets'])<=set(data['reference'])
    seen=set()
    for row in data['rows']:
        S=row['labels']; u=row['unit']; t=row['translation']
        assert len(S)==len(set(S))==6 and all(0<=x<n for x in S)
        assert tuple(S) not in seen; seen.add(tuple(S))
        assert (2*S[0]+2*S[1]+S[2]-2*S[3]-2*S[4]-S[5])%n==0
        assert math.gcd(u,n)==1
        assert sorted((u*x+t)%n for x in S)==data['reference']
    out={'status':'PASS','order':n,'normalized_assignments':len(seen),
         'target_orbits':1,'subgroup_order':37,
         'manifest_sha256':hashlib.sha256(p.read_bytes()).hexdigest()}
    if census is not None:
        census_rows=[tuple(row['labels']) for row in
                     map(json.loads,Path(census).read_text().splitlines())
                     if row['n']==n]
        assert len(census_rows)==len(set(census_rows))==20
        assert set(census_rows)==seen
        out['exact_coverage_of_supplied_census']=True
    return out


if __name__=='__main__':
    base=Path(__file__).parent
    p=argparse.ArgumentParser()
    p.add_argument('--certificate',default=str(base/'c37_tree129.txt'))
    p.add_argument('--orbit',default=str(base/'c148_affine_orbit129.json'))
    p.add_argument('--census')
    args=p.parse_args()
    print(json.dumps(Checker(37,[0,1,3,31],1).verify(args.certificate),sort_keys=True),flush=True)
    print(json.dumps(check_affine_manifest(args.orbit,args.census),sort_keys=True),flush=True)
