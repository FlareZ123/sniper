#!/usr/bin/env python3
"""Independent literal verification of all seven finite clean-word bases."""
import hashlib
import json
from pathlib import Path

path=Path(__file__).with_name('chain_saturation113_base.json')
p=json.loads(path.read_text())
expected={(1,2):3,(2,2):4,(2,4):9,(2,5):11,(2,6):18,(2,7):32,(2,8):30}

def matching(word,offsets):
    left=[i for i,v in enumerate(word) if v in (1,3)]
    right=[i for i,v in enumerate(word) if v in (2,3)]
    edges=[(a,d) for a in left for d in right if a-d in offsets]
    return len({a for a,d in edges})==len(edges)==len({d for a,d in edges})

reports=[]
for case in p['cases']:
    r,u=case['r'],case['extra'];key=(r,u)
    assert key in expected
    offsets={0}|{3**i for i in range(r)}|{u}
    assert sorted(offsets)==case['offsets'] and case['width']==max(offsets)
    states={tuple(s) for s in case['states']}
    assert len(states)==len(case['states'])==expected[key] and (3,) in states
    transitions=0
    for state in states:
        assert 1<=len(state)<=case['width'] and matching(state,offsets)
        assert not matching(state+(3,),offsets),(key,state)
        for letter in (1,2):
            longer=state+(letter,)
            if matching(longer,offsets):
                assert longer[-case['width']:] in states,(key,state,letter)
                transitions+=1
    reports.append({'r':r,'extra':u,'states':len(states),'binary_transitions':transitions})
assert {(x['r'],x['extra']) for x in reports}==set(expected)
assert sum(x['states'] for x in reports)==107
assert sum(x['binary_transitions'] for x in reports)==121
report={'status':'PASS','cases':reports,'states':107,'binary_transitions':121,
        'legal_terminal_extensions':0,'packet_sha256':hashlib.sha256(path.read_bytes()).hexdigest()}
out=Path(__file__).with_name('chain_saturation_independent_report.json')
out.write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report,indent=2))
