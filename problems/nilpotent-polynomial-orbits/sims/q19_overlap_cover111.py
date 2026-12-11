#!/usr/bin/env python3
"""Exact overlapping height cover using the same 54 modular spaces and Gram bounds."""
import ast
from math import comb
from pathlib import Path
import sys
root=Path(__file__).resolve().parent
tree=ast.parse((root/'q19_interpolation_plans_agent22.py').read_text())
table=next(n.value.value for n in tree.body if isinstance(n,ast.Assign) and any(isinstance(v,ast.Name) and v.id=='TABLE' for v in n.targets))
P=[tuple(map(int,l.split())) for l in table.strip().splitlines()]
G=[tuple(map(int,l.split())) for l in (root/'q19_gram_height111.out').read_text().splitlines()]
assert len(P)==len(G)==54 and 3**53>2**84
plans=[];last=24
for (b,g,D,W,h,m,u,v),(bb,gg,S,n0,n1,n2,n3) in zip(P,G):
 assert (b,g)==(bb,gg) and b==last and b<g and D==W//g
 last=g
 I=[(W-g*j)//48 for j in range(D+1)]
 N=sum(c+1 for c in I);lg=(N-1).bit_length()
 L=h+m+v+max(h,u,v)+m+u+v
 E=n0+n1+n2+n3+2*lg+17+D+L
 assert 2544*E//(84*(48*h+(b+96)*m+b*u+(b+48)*v-W))+1==S
 J=19**comb(m+1,3)*18**(comb(u+1,3)+comb(v+1,3))
 plans.append((I,48*h+96*m+48*v,m+u+v,E-(J.bit_length()-1)))
assert last==208

def cover(S,f):
 b=24*f;end=208*f;path=[]
 while b<end:
  choices=[]
  for i,(I,T,M,E) in enumerate(plans):
   H=T*f+b*M-(2544*f*E//(84*S)+1)
   if H<48*f*I[0]:continue
   g=min((H-48*f*c)//j for j,c in enumerate(I) if j)
   if g>b:choices.append((g,i))
  if not choices:return None
  g,i=max(choices);g=min(g,end)
  path.append((b,g,i));b=g
  if len(path)>100000:return None
 return path

f=1048576;S=140211
path=cover(S,f);assert path and len(path)==80
# Check the actual chosen intervals directly, without relying on search.
b0=24*f
for b,g,i in path:
 assert b==b0 and b<g<=208*f
 I,T,M,E=plans[i]
 Wnew=max(48*f*c+g*j for j,c in enumerate(I))
 gap=T*f+b*M-Wnew
 assert gap>0 and 84*S*gap>2544*f*E
 b0=g
assert b0==208*f
print('uniform cutoff',S,'intervals',len(path),'denominator',48*f)
# Optional: intersect exact prior residual; input may contain RESIDUAL prefix.
if len(sys.argv)>1:
 counts={1:0,-1:0};old={1:0,-1:0};seen=set()
 for line in Path(sys.argv[1]).read_text().splitlines():
  a=line.split()
  if len(a)==3 and a[0]=='RESIDUAL':a=a[1:]
  if len(a)!=2:continue
  s,g=map(int,a)
  assert 1<=s<227133 and g in counts and (s,g) not in seen
  seen.add((s,g));old[g]+=1
  if s<S:counts[g]+=1
 assert old=={1:8968,-1:21529}
 assert counts=={1:5403,-1:13434}
 print('residual positive=5403 negative=13434 total=18837')
