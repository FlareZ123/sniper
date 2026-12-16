import json,sys
from fractions import Fraction as F
from itertools import combinations
from collections import Counter,defaultdict
r=7;rows=[json.loads(line) for line in open(sys.argv[1])];mp=json.load(open(sys.argv[2]));es=list(combinations(range(r),2));out=defaultdict(list);counts=Counter()
for l in open(sys.argv[3]):
 i,m=map(int,l.split());edges=[e for j,e in enumerate(es) if m>>j&1]
 for ix in mp[i]:
  box=tuple(tuple(map(F,a)) for a in rows[ix]['box']);lo,hi=zip(*box);cl=3+sum(1/a for a in hi);cu=3+sum(1/a for a in lo);wl=sum(lo)+r*r;wu=sum(hi)+r*r
  hl=sum(lo[a]+lo[b] for a,b in edges)+r;hu=sum(hi[a]+hi[b] for a,b in edges)+r;el=sum(lo[a]*lo[b] for a,b in edges);eu=sum(hi[a]*hi[b] for a,b in edges)
  if hu<r*cl or hl*(cl-1)>r*cl*(r+2) or 2*r*cu*cu*eu<hl*(cl*wl+hl) or 2*r*cl*cl*el>hu*(cu*wu+hu):counts['exact_interval_exclude']+=1;continue
  counts['point' if lo==hi else 'nonpoint']+=1;out[box].append(m)
print(counts,'boxes',len(out))
for box,ms in out.items():
 print('weights',tuple(str(a) if a==b else f'{float(a):.10f}..{float(b):.10f}' for a,b in box),'masks',len(set(ms)))
with open(sys.argv[4],'w') as f:
 for box,ms in out.items():f.write(json.dumps({'box':[[str(a),str(b)]for a,b in box],'masks':sorted(set(ms))})+'\n')
