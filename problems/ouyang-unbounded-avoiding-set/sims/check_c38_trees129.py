#!/usr/bin/env python3
"""Independent exact C38 certificate replays and C152 subgroup-orbit maps."""
from __future__ import annotations
import argparse, hashlib, json, math
from pathlib import Path
from check_c35_tree129 import Checker

TARGETS=[[0,1,3,10],[0,1,4,12],[0,1,3,12]]
REFERENCES=[[0,1,4,47,116,144],[0,1,4,67,84,124],[0,1,9,13,38,117]]
SIZES=[40,24,16]


def check_affine_manifest(path,census=None):
    p=Path(path); data=json.loads(p.read_text()); n=data['order']
    assert n==152 and data['normalized_assignments']==80
    assert len(data['orbits'])==3
    seen=set()
    for i,orbit in enumerate(data['orbits']):
        assert orbit['index']==i and orbit['reference']==REFERENCES[i]
        assert orbit['canonical_subgroup_targets']==TARGETS[i]
        assert orbit['subgroup_divisor']==4 and orbit['subgroup_order']==38
        T=orbit['subgroup_targets'];z=orbit['subgroup_offset']
        assert len(T)==len(set(T))==4 and set(T)<=set(REFERENCES[i])
        assert all((x-z)%4==0 for x in T)
        reduced=[((x-z)//4)%38 for x in T]
        assert reduced==orbit['subgroup_reduced']
        su=orbit['subgroup_unit'];st=orbit['subgroup_translation']
        assert math.gcd(su,38)==1
        assert sorted((su*x+st)%38 for x in reduced)==TARGETS[i]
        assert len(orbit['rows'])==SIZES[i]
        for row in orbit['rows']:
            S=row['labels'];u=row['unit'];t=row['translation']
            assert len(S)==len(set(S))==6 and all(0<=x<n for x in S)
            assert tuple(S) not in seen;seen.add(tuple(S))
            assert (2*S[0]+2*S[1]+S[2]-2*S[3]-2*S[4]-S[5])%n==0
            assert math.gcd(u,n)==1
            assert sorted((u*x+t)%n for x in S)==REFERENCES[i]
    assert len(seen)==80
    out={'status':'PASS','order':n,'normalized_assignments':80,'target_orbits':3,
         'assignments_per_orbit':SIZES,'subgroup_order':38,
         'manifest_sha256':hashlib.sha256(p.read_bytes()).hexdigest()}
    if census is not None:
        rows=[tuple(row['labels']) for row in map(json.loads,Path(census).read_text().splitlines()) if row['n']==n]
        assert len(rows)==len(set(rows))==80 and set(rows)==seen
        out['exact_coverage_of_supplied_census']=True
    return out


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--directory',default=str(Path(__file__).parent));p.add_argument('--census');args=p.parse_args()
    base=Path(args.directory)
    for i,S in enumerate(TARGETS):
        print(json.dumps({'index':i,**Checker(38,S,1).verify(base/f'c38_{i}_tree129.txt')},sort_keys=True),flush=True)
    print(json.dumps(check_affine_manifest(base/'c152_affine_orbits129.json',args.census),sort_keys=True),flush=True)
