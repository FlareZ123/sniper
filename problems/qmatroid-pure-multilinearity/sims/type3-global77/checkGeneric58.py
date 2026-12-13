#!/usr/bin/env python3
"""Exact row coverage and totals for the generalized packing search."""
import hashlib,json,sys
from pathlib import Path
from collections import Counter
TARGETS={
 '0D5':(91409,(57654,30826,2929),'815a1a1d6f23dabd3cc82c053e07dfc817cbc0241dbaeaed39292263f3ddb06b'),
 '2D5K2':(371524,(0,0,371524),'515372ad37e447ccc4d118b8a0bd1877bab964cbf26f54e897d1e12a8f2cf1a5'),
 '4D5K2':(93847,(0,0,93847),'9aa6b5a11b55bcb54538a68b39bcca7d7eb05004ac2faa613411fce7c4faf08c'),
 '5K2':(758774,(0,0,758774),'bcf4a87758210a3e86b665ff7e70501993712c257b08e22057727655b5f7c0e0'),
}
FIELDS=('candidates','joint','pack','leaves','nodes','coset_adds','merges')
def job(target,g,groups,inp,files):
 n,kinds,digest=TARGETS[target];assert 0<=g<groups
 raw=Path(inp).read_bytes();assert hashlib.sha256(raw).hexdigest()==digest
 ks=[int(l.split()[0]) for l in raw.splitlines()];assert len(ks)==n and tuple(ks.count(k) for k in range(3))==kinds
 seen=bytearray(n);tot=[0]*7;counts=[0]*3;survivors=[];hashes={}
 for f in files:
  h=hashlib.sha256();nr=0
  with open(f,'rb') as src:
   for l in src:
    h.update(l);a=list(map(int,l.split()));assert len(a)==9 and all(x>=0 for x in a)
    i,k=a[:2];assert i<n and i%groups==g and not seen[i] and ks[i]==k
    seen[i]=1;counts[k]+=1;nr+=1;tot=[x+y for x,y in zip(tot,a[2:])]
    if a[5]:survivors.append(i)
  hashes[str(f)]=[nr,h.hexdigest()]
 assert all(seen[i] for i in range(g,n,groups));assert sum(counts)==len(range(g,n,groups))
 return dict(target=target,group=g,groups=groups,input_sha=digest,processed=sum(counts),strata=counts,totals=dict(zip(FIELDS,tot)),survivors=survivors,output_hashes=hashes)
def aggregate(target,groups,root):
 n,kinds,digest=TARGETS[target];seen=set();counts=[0]*3;tot=Counter();survivors=[];nr=0
 for f in Path(root).rglob('summary.json'):
  x=json.loads(f.read_text());
  if x['target']!=target:continue
  g=x['group'];assert g not in seen and 0<=g<groups and x['groups']==groups and x['input_sha']==digest
  seen.add(g);assert x['processed']==len(range(g,n,groups)) and sum(x['strata'])==x['processed'];nr+=x['processed'];counts=[a+b for a,b in zip(counts,x['strata'])];tot.update(x['totals']);survivors+=x['survivors']
 assert seen==set(range(groups)) and nr==n and tuple(counts)==kinds
 return dict(target=target,groups=groups,input_sha=digest,processed=nr,strata=counts,totals=dict(tot),survivors=sorted(survivors))
if __name__=='__main__':
 mode,t,*args=sys.argv[1:]
 if mode=='job':
  g,groups,inp,*files=args;x=job(t,int(g),int(groups),inp,files)
 else:
  assert mode=='aggregate';groups,root=args;x=aggregate(t,int(groups),root)
 print(json.dumps(x,sort_keys=True));assert not x['survivors'] and not x['totals']['leaves']
