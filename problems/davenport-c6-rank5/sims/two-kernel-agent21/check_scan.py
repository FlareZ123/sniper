import sys
from collections import Counter
from math import comb
lo,hi=map(int,sys.argv[1:3])
counts=Counter();seen=[]
for line in sys.stdin:
    row=line.split()
    assert row[0]=='ORBIT',line
    ident=int(row[1]);seen.append(ident)
    vals={k:int(v) for k,v in zip(row[2:-2:2],row[3:-2:2])}
    assert vals['arc']==vals['nodes']==vals['atom']==0,line
    assert vals['pm']==comb(vals['projH']+6,7)
    assert vals['fm']<=comb(vals['H']+6,7)
    assert vals['pp']<=vals['pm']
    for k in ('pm','pp','pplane','pouter','fm','const','fplane','fouter','arc','nodes','atom'):
        counts[k]+=vals[k]
assert seen==list(range(lo,hi+1)),seen
print('EXCLUDED',len(seen),'orbits:',lo,hi)
print(dict(counts))
