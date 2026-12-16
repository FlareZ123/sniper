#!/usr/bin/env python3
"""Exact minimal bicyclic-core census of ten-label residual graph types."""
from itertools import combinations
from collections import defaultdict
import pathlib,json,sys
RES=[1,2,13,21,22,23,24,29,43,49,60,61,77,81,82,83,122,128,129,130,142,158,159,169,170,172,173,175,176,192,196,237,314,325,332]
def signature(E):
 N=defaultdict(set)
 for h,k in E:N[h].add(k);N[k].add(h)
 if len(E)!=len(N)+1 or sorted(map(len,N.values())).count(3)!=2 or any(len(s) not in (2,3) for s in N.values()):return None
 starts=[h for h in N if len(N[h])==3];seen={starts[0]};q=list(seen)
 for h in q:
  for k in N[h]-seen:seen.add(k);q.append(k)
 if len(seen)!=len(N):return None
 h,k=starts;paths=[];loop=[]
 used=set()
 for start in starts:
  for x in N[start]:
   if frozenset((start,x)) in used:continue
   u,v=start,x;length=1;used.add(frozenset((u,v)))
   while len(N[v])==2:
    w=next(iter(N[v]-{u}));u,v=v,w;length+=1;used.add(frozenset((u,v)))
   (loop if v==start else paths).append(length)
 assert len(used)==len(E)
 if len(paths)==3 and not loop:return ('theta',*sorted(paths))
 if len(paths)==1 and len(loop)==2:return ('barbell',paths[0],*sorted(loop))
 raise AssertionError((E,paths,loop))
def main():
 layer=pathlib.Path(sys.argv[1]).read_text().splitlines();chosen=list(map(int,sys.argv[2:])) or RES
 counts=defaultdict(set);examples={}
 for i in chosen:
  E=[tuple(map(int,e)) for e in layer[i].split()]
  for k in range(6,len(E)+1):
   for sub in combinations(E,k):
    s=signature(sub)
    if s:counts[s].add(i);examples[s]=sub
 for s,I in sorted(counts.items(),key=lambda x:(-len(x[1]),x[0])):
  print(s,len(I),' '.join(map(str,sorted(I))),'EXAMPLE',' '.join(''.join(map(str,e)) for e in examples[s]))
if __name__=='__main__':main()
