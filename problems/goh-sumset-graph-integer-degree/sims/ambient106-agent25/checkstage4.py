#!/usr/bin/env python3
"""Check exact stage4 coverage, optionally rerun all deterministic shards."""
from pathlib import Path
from math import comb
import hashlib,sys,subprocess
root=Path(__file__).parent
p=53
source=Path(sys.argv[1]); data=source.read_bytes()
assert hashlib.sha256(data).hexdigest()=='dc6dc4deeaaa1c79cadef479eed5b1200c4dbe981b22c6f41ec9168f8f24d226'
R=[tuple(map(int,l.split())) for l in data.splitlines()]
def eligible(r):
 b,c,s,d,*_=r;m=r[12]+r[13];K=s-p-b;u=2*p-s;h=p-b-c+m
 return m>=2 and K in (4,5) and b-K>h and u-K>h and b+u-2*K>2*h+2 and r[10]==r[11]==r[14]==0
expected={}
for K,b in sorted({(r[2]-p-r[0],r[0]) for r in R if eligible(r)}):
 n=sum(eligible(r) and r[0]==b and r[2]-p-b==K for r in R);shards=1 if K==4 else 8
 masks=sum(comb(b-1,i-1)*comb(p-b-1,i-1)//i for i in range(1,K+1))
 for shard in range(shards):expected[K,b,shard,shards,K]=(n,masks)
seen={}
for l in (root/'stage4-runs.log').read_text().splitlines():
 x=l.split();assert len(x)==15 and x[0]=='DONE';v=list(map(int,x[1:]));key=tuple(v[:5]);assert key in expected and key not in seen;assert tuple(v[5:7])==expected[key] and v[-4:]==[0,0,0,0];seen[key]=v
assert set(seen)==set(expected)
if '--rerun' in sys.argv:
 exe=root/'mixedruns25';subprocess.run(['g++','-O3','-std=c++17',str(root/'mixedruns25.cpp'),'-o',str(exe)],check=True)
 for key,v in seen.items():
  K,b,shard,shards,runlim=key
  out=subprocess.run([str(exe),str(K),str(b),str(source),str(shard),str(shards),str(runlim)],capture_output=True,text=True,check=True).stdout.strip()
  assert out=='DONE '+' '.join(map(str,v)),(key,out,v)
E={r for r in R if eligible(r)};assert len(E)==2179
out=''.join(' '.join(map(str,r))+'\n' for r in R if r not in E).encode();assert hashlib.sha256(out).hexdigest()=='82c744e61eb98e185898f5d599ad054f2856b90364450b850c043ac4a7cbcdba'
(root/'stage4-inj.rows').write_bytes(out)
print('covered',len(E),'profiles; residual',len(R)-len(E),'shards',len(seen),'signs',sum(v[7] for v in seen.values()),'F',sum(v[8] for v in seen.values()),'U',sum(v[9] for v in seen.values()))
