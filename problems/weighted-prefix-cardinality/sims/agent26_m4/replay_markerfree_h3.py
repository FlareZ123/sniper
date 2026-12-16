"""Replay the complete marker-free H3 finite-degree certificate (assertions on)."""
import argparse
from markerfree import *
p=argparse.ArgumentParser()
p.add_argument('--S',type=int,choices=[3],default=3)
p.add_argument('--start',type=int,default=0)
p.add_argument('--end',type=int,default=4976)
a=p.parse_args()
lines=open(f'm0s{a.S}.txt').readlines()
assert len(lines)==4976
seen=set(); counts=Counter(); nodes=0
for k in range(a.start,a.end):
 v=list(map(int,lines[k].split()));i=v.index(0)
 base=tuple(map(decode,v[:i]));V=tuple(map(decode,v[i+1:]))
 assert base not in seen;seen.add(base)
 kind,z=solve_root(base,V,a.S,1,12000 if k==4952 else 800)
 assert kind in ('cutoff','direct','color','dual','collision','state'),(k,kind,z)
 counts[kind]+=1
 nodes+=z.get('stats',{}).get('nodes',0)
 if k%100==0:print(k,kind,dict(counts),nodes,flush=True)
print('PASS',len(seen),dict(counts),nodes)
