#!/usr/bin/env python3
"""Thirty-state closure proof excluding clean common-point gaps for0138."""
import json
from pathlib import Path

p=json.loads(Path(__file__).with_name('affine_0138_clean_gap.json').read_text())
F=p['offsets'];width=p['window']
assert F==[0,1,3,8] and width==8
assert p['start']==[3] and p['interior_symbols']==[1,2]
states={tuple(s) for s in p['reachable']}
assert len(states)==len(p['reachable'])==30 and (3,) in states

def legal(word):
    n=len(word);left_degree=[0]*n;right_degree=[0]*n
    for right in range(n):
        for offset in F:
            left=right+offset
            if left<n and word[right]&2 and word[left]&1:
                left_degree[left]+=1;right_degree[right]+=1
    return max(left_degree+right_degree)<=1

transitions=0
for state in states:
    assert 1<=len(state)<=width and legal(state)
    assert not legal(state+(3,)),('legal terminal',state)
    for letter in (1,2):
        longer=state+(letter,)
        if legal(longer):
            assert longer[-width:] in states,('not closed',state,letter)
            transitions+=1
print('PASS:30 states;',transitions,
      'closed interior transitions; no legal terminal3; every common-point gap contains a hole')
