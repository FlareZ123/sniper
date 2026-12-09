#!/usr/bin/env python3
from pathlib import Path
from math import comb
T=[list(map(int,l.split())) for l in Path('templates.txt').read_text().splitlines()];tot=[0]*11;bands=0
assert len(T)==10
for id,n,u,tau,k,*edges in T:
 assert k==6
 p=Path('logs')
 assert (p/f'{id}.exit').read_text().strip()==f'{id} 0' and not (p/f'{id}.err').read_text()
 lines=(p/f'{id}.out').read_text().splitlines();a=[0]*11
 assert len(lines)==56-u-12+1
 for L,line in zip(range(12,56-u),lines[:-1]):
  tag,i,l,*q=line.split();q=list(map(int,q));assert (tag,int(i),int(l))==('band',id,L)
  assert q[0]==comb(L-7,5) and q[1]==q[2]+q[3]+q[4] and q[2]==q[3]+q[4]+1
  a=[x+y if j<10 else max(x,y) for j,(x,y) in enumerate(zip(a,q))];bands+=1
 tag,i,*q=lines[-1].split();assert (tag,int(i),list(map(int,q)))==('DONE',id,a);assert a[0]==comb(49-u,6)
 tot=[x+y if j<10 else max(x,y) for j,(x,y) in enumerate(zip(tot,a))]
print('TOTAL bands',bands,'metrics',*tot)
