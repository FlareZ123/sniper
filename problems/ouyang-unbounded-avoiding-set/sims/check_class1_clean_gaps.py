#!/usr/bin/env python3
"""Literal enumeration of the bounded base language and its21 substitutions."""
from collections import Counter
from itertools import product
import json
from pathlib import Path

p=json.loads(Path(__file__).with_name('class1_clean_gap_words.json').read_text())
assert p['N']==155 and p['targets']==[0,1,3,9,56,90]

def legal(w,F):
    n=len(w);left=[0]*n;right=[0]*n
    for j in range(n):
        for s in F:
            i=j+s
            if i<n and w[j]&2 and w[i]&1:
                left[i]+=1;right[j]+=1
    return max(left+right)<=1

base=[]
for length in range(1,19):
    for interior in product((1,2),repeat=length-1):
        w=(3,)+interior+(3,)
        if legal(w,(0,1,3)):base.append(w)
substituted=[]
for w in base:
    result=[]
    for v in w[:-1]:result.extend((v,2,1))
    result.append(3)
    assert legal(result,p['targets'])
    substituted.append(''.join(map(str,result)))
assert len(base)==len(substituted)==21
assert set(substituted)==set(p['clean_words']) and len(p['clean_words'])==21
counts=Counter(len(w)-1 for w in substituted)
assert dict(counts)=={int(k):v for k,v in p['gap_length_counts'].items()}
assert dict(counts)=={27:1,36:2,39:1,45:4,48:4,51:1,54:8}
print('PASS:21 exact clean words; gap lengths and multiplicities',dict(sorted(counts.items())))
