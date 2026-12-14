#!/usr/bin/env python3
"""Solver-free exclusion of the first order155 mass-five target class.

Each of the21 possible clean words forces many zero occupation flags. The
remaining listed disjoint matching-star constraints each force a further
zero. The total is at least155, contradicting positive surplus. The packing
certificate alone is checked; no optimization algorithm is used here.
"""
import hashlib,itertools,json
from pathlib import Path
R=Path(__file__).parent

def all_words():
    words=[]
    for m in range(3,7):
        for middle in itertools.product(((1,1),(1,2),(2,1),(2,2)),repeat=m-2):
            runs=((1,1),)+middle+((1,1),)
            if any(runs[i][1]+runs[i+1][0]<3 for i in range(m-1)):continue
            w=(3,)+tuple(c for b,a in runs for c in(2,)*b+(1,)*a)+(3,)
            if len(w)-1<=18:
                z=tuple(c for x in w[:-1]for c in(x,2,1))+(3,)
                words.append(''.join(map(str,z)))
    assert len(words)==len(set(words))==21
    return set(words)

def constraints(n,S):
    out=[]
    for x in range(n):
        for s,t in itertools.combinations(S,2):
            out.append((x,n+(x-s)%n,n+(x-t)%n))
            out.append((n+x,(x+s)%n,(x+t)%n))
    return out

def consequences(word,n,clauses):
    on=set();off=set()
    for i,c in enumerate(map(int,word)):
        (on if c&1 else off).add(i)
        (on if c&2 else off).add(n+i)
    for star in clauses:
        assert not all(v in on for v in star)
        if sum(v in on for v in star)==2:off.update(v for v in star if v not in on)
    assert not on&off
    residual={tuple(sorted(v for v in star if v not in on))for star in clauses if not any(v in off for v in star)}
    assert all(len(e)in(2,3)for e in residual)
    return on,off,residual

def verify(obj):
    n=obj['N'];S=obj['targets'];assert n==155 and S==[0,1,3,9,56,90]
    assert {x['word']for x in obj['cases']}==all_words() and len(obj['cases'])==21
    clauses=constraints(n,S);rows=[]
    for rec in obj['cases']:
        on,off,residual=consequences(rec['word'],n,clauses);used=set()
        for raw in rec['packing']:
            e=tuple(raw);assert e in residual and not used.intersection(e)
            assert not (on|off).intersection(e);used.update(e)
        assert len(off)==rec['forced_zero']
        forced=len(off)+len(rec['packing']);assert forced>=n
        rows.append({'length':len(rec['word'])-1,'forced_zero':len(off),
                     'disjoint_stars':len(rec['packing']),'total_zero_lower':forced,
                     'occupancy_upper':2*n-forced})
    return {'status':'PASS','clean_words':21,'matching_star_constraints':len(clauses),
            'cases':rows,'max_occupancy_upper':max(x['occupancy_upper']for x in rows),
            'conclusion':'No positive-surplus matching configuration for S={0,1,3,9,56,90} in C155'}

if __name__=='__main__':
    path=R/'class1_full_exclusion113_certificate.json';raw=path.read_bytes();out=verify(json.loads(raw))
    out['certificate_sha256']=hashlib.sha256(raw).hexdigest()
    (R/'class1_full_exclusion113_checks.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items()if k!='cases'},indent=2))
