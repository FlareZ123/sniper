#!/usr/bin/env python3
"""Independent literal audit of the full class1 residual-star packing."""
import hashlib
from itertools import combinations
import json
from pathlib import Path

here=Path(__file__).parent
path=here/'class1_full_exclusion113_certificate.json'
data=json.loads(path.read_text());n=data['N'];S=data['targets']
assert n==155 and S==[0,1,3,9,56,90]
words=json.loads((here/'class1_clean_gap_words.json').read_text())['clean_words']
assert len(words)==len(set(words))==21
assert len(data['cases'])==21 and {c['word'] for c in data['cases']}==set(words)
clauses=set()
for left in range(n):
    neighbors=[n+(left-s)%n for s in S]
    for a,b in combinations(neighbors,2):clauses.add(frozenset((left,a,b)))
for right in range(n):
    neighbors=[(right+s)%n for s in S]
    for a,b in combinations(neighbors,2):clauses.add(frozenset((n+right,a,b)))
assert len(clauses)==4650 and all(len(c)==3 for c in clauses)
reports=[]
for case in data['cases']:
    present=set();absent=set()
    for i,c in enumerate(map(int,case['word'])):
        (present if c&1 else absent).add(i)
        (present if c&2 else absent).add(n+i)
    for clause in clauses:
        occupied=clause&present
        assert len(occupied)<3
        if len(occupied)==2:absent.update(clause-present)
    assert not present&absent
    assert len(absent)==case['forced_zero']
    residuals={clause-present for clause in clauses if not clause&absent}
    assert all(len(c) in (2,3) for c in residuals)
    used=set()
    for listed in case['packing']:
        residual=frozenset(listed)
        assert len(residual)==len(listed) and residual in residuals
        assert not residual&(present|absent|used)
        assert all(type(v) is int and 0<=v<2*n for v in residual)
        used.update(residual)
    bound=len(absent)+len(case['packing'])
    assert bound>=155
    reports.append({'length':len(case['word'])-1,'forced_absent':len(absent),
                    'disjoint_residual_stars':len(case['packing']),
                    'total_absent_lower_bound':bound})
report={'status':'PASS','literal_star_clauses':len(clauses),'clean_words':len(reports),
        'minimum_forced_absence':min(r['total_absent_lower_bound']for r in reports),
        'conclusion':'Class1 has no positive-surplus configuration in C155',
        'packet_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'cases':reports}
(here/'class1_full_exclusion_independent_report.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report,indent=2))
