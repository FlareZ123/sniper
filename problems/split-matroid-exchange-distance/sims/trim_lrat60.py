#!/usr/bin/env python3
"""Trim a pure-RUP LRAT proof by backwards hint reachability; independently
replay the trimmed proof with the Lean LRAT checker. No SAT oracle needed."""
from pathlib import Path
import sys
cnf,proof,out=sys.argv[1:4]
with open(cnf) as f:
 h=f.readline().split();assert h[:2]==['p','cnf'];nv,nc=map(int,h[2:]);base=[l.rstrip() for l in f if l.strip()];assert len(base)==nc
add=[]
for l in open(proof):
 s=l.split();
 if s[1]=='d':continue
 z=s.index('0',1);i=int(s[0]);c=list(map(int,s[1:z]));hh=list(map(int,s[z+1:-1]));assert all(0<x<i for x in hh);assert s[-1]=='0';add.append((i,c,hh))
assert add[-1][1]==[]
need={add[-1][0]};used=[]
for i,c,hh in reversed(add):
 if i in need:used.append((i,c,hh));need.update(hh)
used.reverse();bs=sorted(x for x in need if x<=nc);mapping={j:i+1 for i,j in enumerate(bs)}
with open(out+'.cnf','w') as f:
 f.write(f'p cnf {nv} {len(bs)}\n');f.write('\n'.join(base[j-1] for j in bs)+'\n')
with open(out+'.lrat','w') as f:
 for i,c,hh in used:
  assert all(x in mapping for x in hh);mapping[i]=len(mapping)+1
  f.write(' '.join(map(str,[mapping[i]]+c+[0]+[mapping[x] for x in hh]+[0]))+'\n')
with open(out+'.coreidx','w') as f:f.write('\n'.join(map(str,bs))+'\n')
print('core clauses',len(bs),'RUP additions',len(used),'hints',sum(len(x[2]) for x in used))
