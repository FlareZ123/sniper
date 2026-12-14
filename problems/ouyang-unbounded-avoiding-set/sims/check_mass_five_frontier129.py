#!/usr/bin/env python3
"""Check every residual target in the complete bounded mass-five census.

Zero-result census rows are reproduced by the separately supplied exhaustive
C++ enumerators. This checker independently verifies the residual lists,
the all-group type bookkeeping, order-three obstructions, and affine cover.
It does not replace the exhaustive enumeration or the C35 occupancy checker.
"""
import itertools
import json
from pathlib import Path
from run_abelian_census129 import analytic_reason, types

BASE=Path(__file__).resolve().parent

def rows(path):
    return [json.loads(line) for line in path.read_text().splitlines() if line.strip()]

def coordinates(x,mods):
    out=[]
    for m in mods:out.append(x%m);x//=m
    assert x==0
    return tuple(out)

def value(v,labels,mods):
    return tuple(sum(c*s[j] for c,s in zip(v,labels))%m for j,m in enumerate(mods))

def packing_vectors():
    out=[(0,)*6]
    for mass in (1,2):
        for pos in itertools.combinations(range(6),mass):
            for neg in itertools.combinations([i for i in range(6) if i not in pos],mass):
                out.append(tuple((i in pos)-(i in neg) for i in range(6)))
    assert len(out)==len(set(out))==121
    return out

PACKING=packing_vectors()
WEIGHT5=(2,2,1,-2,-2,-1)

def check_target(row,mods):
    n=1
    for m in mods:n*=m
    nums=row['labels'];assert len(nums)==len(set(nums))==6
    assert all(0<=x<n for x in nums)
    labels=[coordinates(x,mods) for x in nums]
    assert value(WEIGHT5,labels,mods)==(0,)*len(mods)
    assert len({value(v,labels,mods) for v in PACKING})==121
    return labels

def main():
    manifest=json.loads((BASE/'abelian_census129'/'manifest.json').read_text())
    expected={(n,tuple(mods)) for n in range(121,155) for mods in types(n)}
    assert len(manifest)==len(expected)==74
    seen=set();residual_count=0;opposite153=0;enumerated=0;assignments=0
    for row in manifest:
        n=row['n'];mods=tuple(row['mods']);key=(n,mods)
        assert key in expected and key not in seen;seen.add(key)
        reason=analytic_reason(n,mods);assert row['analytic_reason']==reason
        if reason is not None:continue
        enumerated+=1;assignments+=row['assignments']
        if row['passing']==0:continue
        assert (n==144 and mods in ((12,12),(4,36))) or (n==153 and mods==(3,51))
        data=rows(BASE/'abelian_census129'/row['candidate_file'])
        assert len(data)==row['passing']
        assert len({tuple(r['labels']) for r in data})==len(data)
        for r in data:
            assert tuple(r['mods'])==mods
            labels=check_target(r,mods)
            order3=[]
            for i,j in itertools.combinations(range(6),2):
                d=tuple((labels[i][k]-labels[j][k])%m for k,m in enumerate(mods))
                if all(3*d[k]%m==0 for k,m in enumerate(mods)):
                    assert any(d);order3.append((i,j))
            assert order3
            if n==153:
                assert any(i<3<=j for i,j in order3)
                opposite153+=1
        if n==144:residual_count+=len(data)
    assert seen==expected and enumerated==20
    assert assignments==261178480 and residual_count==2784 and opposite153==36

    cyclic=json.loads((BASE/'cyclic_census129.json').read_text())
    assert [r['n'] for r in cyclic]==list(range(121,155))
    targets=rows(BASE/'cyclic_targets_frontier129.jsonl')
    assert len(targets)==334
    assert len({(r['n'],tuple(r['labels'])) for r in targets})==334
    for row in cyclic:
        data=[r for r in targets if r['n']==row['n']]
        assert len(data)==row['passing']
        assert row['passing']=={140:20,145:14,146:2,147:4,148:20,149:8,152:80,153:34,154:152}.get(row['n'],0)
        for r in data:check_target(r,(r['n'],))
    for n in (140,145,148,149):
        orbit=json.loads((BASE/f'c{n}_affine_orbit129.json').read_text())
        assert {tuple(r['labels']) for r in targets if r['n']==n}=={tuple(r['labels']) for r in orbit['rows']}
    orbit152=json.loads((BASE/'c152_affine_orbits129.json').read_text())
    manifest152={tuple(r['labels']) for o in orbit152['orbits'] for r in o['rows']}
    assert len(manifest152)==80
    assert manifest152=={tuple(r['labels']) for r in targets if r['n']==152}
    from check_affine_census129 import check as check_affine_census
    newer_affine={}
    for n,count,orbits in [(153,34,2),(154,152,5)]:
        report=check_affine_census(BASE/f'c{n}_affine_orbits129.json',BASE/'cyclic_targets_frontier129.jsonl')
        assert report['normalized_assignments']==count and report['target_orbits']==orbits
        newer_affine[str(n)]=report
    # The order-146 target is excluded analytically. Check exact affine
    # coverage directly, without trusting a separate manifest.
    from math import gcd
    reference146={0,2,18,41,87,111};maps146=[]
    for row in targets:
        n=row['n'];s=row['labels']
        if n==146:
            found=None
            for u in range(1,n):
                if gcd(u,n)!=1:continue
                for z in reference146:
                    t=(z-u*s[0])%n
                    if {(u*x+t)%n for x in s}==reference146:
                        found=[u,t];break
                if found is not None:break
            assert found is not None;maps146.append({'labels':s,'unit_translation':found})
        if n==147:
            assert any(3*(s[i]-s[j])%n==0 for i,j in itertools.combinations(range(6),2))
    assert len(maps146)==2
    print(json.dumps({'status':'PASS','all_abelian_types_121_through_154':74,
                     'noncyclic_types_enumerated':enumerated,'normalized_assignments':assignments,
                     'order144_residuals_all_have_order3_pair':residual_count,
                     'cyclic_affine_manifest_coverage':{'140':20,'145':14,'148':20,'149':8,'152':80,'153':34,'154':152},
                     'cyclic_146_affine_maps':maps146,
                     'cyclic_147_order3_obstructions':4,'order153_noncyclic_opposite_order3_obstructions':opposite153,
                     'newer_affine_checks':newer_affine,'cyclic_residual_target_count':334,'first_unexcluded_order':155},sort_keys=True))

if __name__=='__main__':main()
