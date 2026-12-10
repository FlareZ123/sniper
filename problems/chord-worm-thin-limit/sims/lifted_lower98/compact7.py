#!/usr/bin/env python3
"""Compact forest replay of Agent 7's profile-enhanced horizontal certificate.
Literal JSONL dual streams are checked by profile_range7.py --verify.
This fixture regenerates numerical proposals but checks all inequalities exactly.
"""
from profile_range7 import *
import bz2

def compact(files,out,target):
 R={};hashes=[]
 for p in files:
  hashes.append(hashlib.sha256(Path(p).read_bytes()).hexdigest())
  for line in open(p):
   i,path,raw,w=json.loads(line);assert i not in R;R[i]=base64.b64decode(raw,validate=True)
 assert set(R)==set(range(len(R)))
 raw=b''.join(R[i]+b'\xff' for i in range(len(R)))
 assert raw.count(255)==len(R)
 d={'target':target,'use_c1':True,'guide_sha256':'e1d01d815442f1875fde28d88a1ea874fd0fa2900410b0e30035194eb8ffe2d2','guide_leaves':len(R),'nodes':len(raw)-len(R),'forest_sha256':hashlib.sha256(raw).hexdigest(),'literal_sha256':hashes,'forest':base64.b64encode(bz2.compress(raw)).decode()}
 Path(out).write_text(json.dumps(d,separators=(',',':'))+'\n')
 print({k:v for k,v in d.items() if k!='forest'})

def replay(file,guide,part,parts):
 d=json.loads(Path(file).read_text());m=Model(F(d['target']),use_c1=d['use_c1']);assert 0<=part<parts
 gd=json.loads(Path(guide).read_text());assert gd['sha256']==d['guide_sha256'] and m.D<=4*F(gd['target'])-1
 raw=bz2.decompress(base64.b64decode(d['forest'],validate=True));assert hashlib.sha256(raw).hexdigest()==d['forest_sha256'];R=raw.split(b'\xff');assert R.pop()==b'' and len(R)==d['guide_leaves'] and len(raw)-len(R)==d['nodes']
 counts=Counter();low=None;n=0;total=0
 for idx,path,A in guide_leaves(guide):
  assert idx<len(R);total+=1
  if idx%parts!=part:continue
  c,lb=verify_tree(m,A,R[idx]);counts.update(c);low=lb if low is None else min(low,lb) if lb is not None else low;n+=1
 assert total==len(R) and n==(len(R)+parts-1-part)//parts
 print('COMPACT PROFILE PASS',part,parts,n,dict(counts),'min',low,flush=True)

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('fixture');p.add_argument('--guide',default=str(Path(__file__).with_name('global3625_skeleton.json')));p.add_argument('--part',type=int,default=0);p.add_argument('--parts',type=int,default=1);p.add_argument('--compact',nargs='+');p.add_argument('--target',default='369/1000');a=p.parse_args()
 if a.compact:compact(a.compact,a.fixture,a.target)
 else:replay(a.fixture,a.guide,a.part,a.parts)
