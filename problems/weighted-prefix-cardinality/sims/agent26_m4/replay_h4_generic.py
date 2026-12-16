"""Replay selected generic H4 finite certificates (assertions on)."""
import argparse
from higher_tail import *
p=argparse.ArgumentParser()
p.add_argument('--m',type=int,default=0)
p.add_argument('--S',type=int,choices=[1,2],default=2)
p.add_argument('--start',type=int,default=0)
p.add_argument('--end',type=int,default=4500)
a=p.parse_args()
assert a.m==0
lines=open('m0j4s2.txt').readlines()
assert len(lines)==4500
seen=set(); counts=Counter();nodes=0
for k in range(a.start,a.end):
 v=list(map(int,lines[k].split()));i=v.index(0)
 base=tuple(map(decode,v[:i]));V=tuple(map(decode,v[i+1:]))
 assert base not in seen;seen.add(base)
 if a.S==1:
  assert g(4,1)-sum(cost(*info(w)[:2],4,1) for w in base)>=2
  kind,z='direct',{}
 else:
  kind,z=generic_root(base,V,a.m,4,a.S,2,1,1200)
  assert kind in ('cutoff','direct','color','dual','collision','state'),(k,kind,z)
 counts[kind]+=1
 nodes+=z.get('stats',{}).get('nodes',0)
 if k%100==0:print(k,kind,dict(counts),nodes,flush=True)
print('PASS',len(seen),dict(counts),nodes)
