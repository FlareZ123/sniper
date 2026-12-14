#!/usr/bin/env python3
"""Literal independent checks of Director's stated cyclic witnesses."""
import json,pathlib
cases=[
 (9,[0,1,3],[0,3,4,6,7],[1,2,4,7,8]),
 (27,[0,1,3,9],[0,3,6,7,9,10,12,15,16,18,19,21,24,25],
  [1,4,5,7,8,10,13,14,16,19,22,23,25,26]),
]
results=[]
for n,S,A,B in cases:
    edges=[(a,b,(a+b)%n) for a in A for b in B if (a+b)%n in S]
    assert len(A)==len(set(A)) and len(B)==len(set(B)) and len(S)==len(set(S))
    assert all(0<=x<n for x in A+B+S)
    assert all(sum(a==x for a,b,s in edges)<=1 for x in A)
    assert all(sum(b==x for a,b,s in edges)<=1 for x in B)
    result=dict(order=n,targets=S,left=A,right=B,total_occupancy=len(A)+len(B),
                surplus=len(A)+len(B)-n,
                representations=[sum(s==x for a,b,s in edges) for x in S])
    results.append(result)
    print(result)
pathlib.Path(__file__).with_suffix('.json').write_text(json.dumps(results,indent=2)+'\n')
