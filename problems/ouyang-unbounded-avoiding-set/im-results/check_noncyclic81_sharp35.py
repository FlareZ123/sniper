#!/usr/bin/env python3
"""Literal sharp surplus-one witnesses in all noncyclic groups of order81."""
from pathlib import Path
import json
GROUPS=((3,27),(9,9),(3,3,9),(3,3,3,3))
S=(0,1,3,9,27)
def first_nonzero_digit(n):
    while n:
        d=n%3
        if d:return d
        n//=3
    return 0
A=tuple(x for x in range(81) if first_nonzero_digit(x) in (0,2))
V=tuple(x for x in range(81) if first_nonzero_digit(x) in (0,1))
def sub(x,y,factors):
    out=0;base=1
    for d in factors:
        out+=((x%d-y%d)%d)*base
        x//=d;y//=d;base*=d
    return out

def check():
    assert len(A)==len(V)==41
    reports=[]
    for factors in GROUPS:
        edges=[(a,v,sub(a,v,factors)) for a in A for v in V if sub(a,v,factors) in S]
        assert len(edges)==41
        assert len({a for a,v,s in edges})==41
        assert len({v for a,v,s in edges})==41
        counts=[sum(s==t for a,v,s in edges) for t in S]
        assert counts==[1,27,9,3,1]
        reports.append({'factors':factors,'total_occupancy':82,'surplus':1,'representations':counts})
    report={'targets':S,'left':A,'right':V,'groups':reports}
    Path(__file__).with_name('noncyclic81_sharp35.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({'left_size':len(A),'right_size':len(V),'groups':reports},indent=2))
    return report
if __name__=='__main__':check()
