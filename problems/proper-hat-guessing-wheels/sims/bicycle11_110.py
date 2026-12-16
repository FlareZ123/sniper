#!/usr/bin/env python3
"""Enumerate all minimal connected bicyclic subgraphs of each 11-edge type.
A minimal connected bicycle has min degree 2, and degree excess sum 2.
It is either a theta, a barbell, or a figure-eight.
"""
from collections import defaultdict
from itertools import combinations
import pathlib,json,sys
from bicyclic110 import signature

def sig(E):
 N=defaultdict(set)
 for h,k in E:N[h].add(k);N[k].add(h)
 if len(E)!=len(N)+1 or any(len(s)<2 or len(s)>4 for s in N.values()):return None
 hubs=[h for h in N if len(N[h])==4]
 if not hubs:return signature(E)
 assert len(hubs)==1
 h=hubs[0];used=set();lengths=[]
 for x in N[h]:
  if x in used:continue
  u,v=h,x;length=1
  while v!=h:
   w=next(iter(N[v]-{u}));u,v=v,w;length+=1
  used.update((x,u));lengths.append(length)
 if sum(lengths)!=len(E):return None
 return ('figure8',*sorted(lengths))

def main():
 layer=pathlib.Path(sys.argv[1]).read_text().splitlines();counts=defaultdict(set);examples={}
 for i,line in enumerate(layer):
  E=[tuple(map(int,e)) for e in line.split()]
  for k in range(6,len(E)+1):
   for sub in combinations(E,k):
    s=sig(sub)
    if s:counts[s].add(i);examples[s]=sub
 allcovered=set().union(*counts.values());assert allcovered==set(range(len(layer)))
 out=[]
 for s,I in sorted(counts.items(),key=lambda x:(-len(x[1]),x[0])):
  E=' '.join(''.join(map(str,e)) for e in examples[s]);print(s,len(I),'EXAMPLE',E);out.append(dict(signature=s,covers=sorted(I),edges=E))
 pathlib.Path('bicycle11_cases.json').write_text(json.dumps(out,indent=2)+'\n')
if __name__=='__main__':main()
