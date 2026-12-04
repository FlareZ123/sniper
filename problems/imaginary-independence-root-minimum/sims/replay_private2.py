#!/usr/bin/env python3
"""Regenerate or validate all exact four-colour certificate profiles."""
from pathlib import Path
import sys,json
import private2 as P
n=int(sys.argv[1]);mode=sys.argv[2];shard=int(sys.argv[3]) if len(sys.argv)>3 else 0;shards=int(sys.argv[4]) if len(sys.argv)>4 else 1
assert mode in ('check','generate')
for i,T in enumerate(P.cases(n)):
 if i%shards!=shard:continue
 f=Path('p2cert_'+str(n)+'_'+'_'.join(map(str,T))+'.json')
 if mode=='generate' and not f.exists():
  status,c=P.run(n,T,limit=300);assert status=='EXCLUDED';f.write_text(json.dumps(c))
 c=json.loads(f.read_text());assert c['n']==n and tuple(c['T'])==T and c['mode']==0
 M,_=P.build(n,T);y=[0]*len(M.rows)
 for j,v in c['y']:
  assert 0<=j<len(y) and y[j]==0 and isinstance(v,int) and v<0;y[j]=v
 g=M.exact(y);assert c['scale']>0 and g==c['gap'] and g>0
 print('PASS',n,*T,g,c['scale'],len(c['y']),flush=True)
print('SHARD COMPLETE',shard,shards,flush=True)
