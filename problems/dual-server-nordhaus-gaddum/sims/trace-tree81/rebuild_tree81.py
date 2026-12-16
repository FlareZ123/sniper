#!/usr/bin/env python3
"""Independently regenerate every CEGAR clause from the recorded colorings.
The base is produced by trace_tree81.py. This program never reads solver models.
"""
import sys,itertools
from pathlib import Path

def rebuild(d,base,witness,out):
 c,N=9-d,17-d
 E={p:i+1 for i,p in enumerate(itertools.combinations(range(N),2))};off=len(E)
 def e(u,v):return E[tuple(sorted((u,v)))]
 def t(u,a):return off+u*d+a+1
 header,*clauses=Path(base).read_text().splitlines();p,kind,ns,ms=header.split();n,m=int(ns),int(ms);assert p=='p' and kind=='cnf' and len(clauses)==m
 cache={};seen=set();F=(1<<N)-1;T=(1<<d)-1
 def miss(v,C,A):
  nonlocal n
  key=(v,C,A)
  if key in cache:return cache[key]
  n+=1;cache[key]=n
  edges=[e(v,w) for w in range(N) if C>>w&1]+[t(v,a) for a in range(d) if A>>a&1]
  clauses.extend(f'{-n} {-x} 0' for x in edges)
  clauses.append(' '.join(map(str,[n,*edges,0])))
  return n
 for line in Path(witness).read_text().splitlines():
  S,R,A=map(int,line.split());assert 0<=S<=F and S.bit_count()==c and R&S==R and 0<A<1<<(d-1) and (S,R,A) not in seen;seen.add((S,R,A))
  cl=[]
  for v in range(N):
   if not S>>v&1:cl.extend([miss(v,R,A),miss(v,S^R,T^A)])
  clauses.append(' '.join(map(str,cl+[0])))
 Path(out).write_text(f'p cnf {n} {len(clauses)}\n'+'\n'.join(clauses)+'\n')
 print('witnesses',len(seen),'vars',n,'clauses',len(clauses))
if __name__=='__main__':rebuild(int(sys.argv[1]),*sys.argv[2:])
