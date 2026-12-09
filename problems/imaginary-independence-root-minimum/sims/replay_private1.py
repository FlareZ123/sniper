#!/usr/bin/env python3
"""Complete order-26 one-private replay; generator proposes only exact positive rays."""
from pathlib import Path
import sys,json,importlib.util
spec=importlib.util.spec_from_file_location('p1',str(Path(__file__).with_name('golden-private-one-agent19.py')));P=importlib.util.module_from_spec(spec);spec.loader.exec_module(P)
n=18;mode=sys.argv[1];shard=int(sys.argv[2]) if len(sys.argv)>2 else 0;shards=int(sys.argv[3]) if len(sys.argv)>3 else 1
assert mode in ('check','generate')
strong={(0,a) for a in range(7,15)}|{(1,a) for a in (8,9,11,12,13,14)}
cases=[(d,A) for d in range(n-8) for A in range(min(n-2,n-1-d)+1)];assert len(cases)==134 and len(strong)==14
for i,(d,A) in enumerate(cases):
 if i%shards!=shard:continue
 m=int((d,A) in strong);f=Path(f'p1cert_{n}_{d}_{A}_{m}.json')
 if mode=='generate' and not f.exists():
  status,c=P.run(n,d,A,m,limit=300);assert status=='EXCLUDED';f.write_text(json.dumps(c))
 c=json.loads(f.read_text());assert (c['n'],c['d'],c['A'],c['mode'])==(n,d,A,m)
 M,_,_=P.build(n,d,A,m);y=[0]*len(M.rows)
 for j,v in c['y']:
  assert 0<=j<len(y) and y[j]==0 and isinstance(v,int) and v<0;y[j]=v
 g=M.exact(y);assert c['scale']>0 and g==c['gap'] and g>0
 print('PASS',n,d,A,m,g,c['scale'],len(c['y']),flush=True)
print('SHARD COMPLETE',shard,shards,flush=True)
