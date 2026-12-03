#!/usr/bin/env python3
"""Build a disjoint marked-prefix job matrix; optional cores and M bands."""
import json,itertools,sys
C=json.load(open('cores.json'))
ids=list(map(int,sys.argv[1].split(',')))
B=int(sys.argv[2])
assert 7<=B<=9 and set(ids)<=set((24,36,37,53,54,63))
out=[]
for k in ids:
 c=C[k];n=len(c['S']);seen=set()
 for m in range(n):
  if m in seen:continue
  seen.update(a[m] for a in c['aut'])
  stab=[a for a in c['aut'] if a[m]==m]
  cand=list(itertools.combinations([i for i in range(n) if i!=m],n-B-1))
  pref=max(cand,key=lambda p:(len({tuple(sorted(a[i] for i in p)) for a in stab}),-sum(p)))
  free=','.join(str(i) for i in range(n) if i not in (m,*pref))
  for L in range(6,13):out.append(dict(core=k,mark=m,length=L,free=free))
print(json.dumps({'include':out},separators=(',',':')))
