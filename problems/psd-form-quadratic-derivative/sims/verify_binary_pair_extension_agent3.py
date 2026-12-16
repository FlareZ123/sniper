#!/usr/bin/env python3
"""Exact all-angle matrix Bernstein certificates for higher binary outputs.

Uses the same proof mechanism as verify_binary_pair_agent3.py, now allowing
all multiplier harmonics j>=2, not just even ones. Standard library only.
"""
from fractions import Fraction as F
from verify_binary_pair_agent3 import chebs, rho, to_bern, subdivide, pd_toeplitz

# Literal rational data are in the adjacent JSON: key "r,k", value
# [common positive denominator, numerators g_2,...,g_(k-r), numerators w].
import json
from pathlib import Path
DATA=json.loads(Path(__file__).with_name('binary-pair-extension-agent3.json').read_text())

def power_coefficients(r,k,g,w):
 d=k+2;s=k-r
 g={0:F(1),**{i+2:F(v) for i,v in enumerate(g)}}
 assert len(g)==s
 T=chebs(d); coeff=[];it=iter(w)
 for j in range(k+1):
  c=[F(0)]*(d+1)
  for l in range(-r,r+1):
   if abs(l)==1 or abs(j-l)==1:continue
   n=abs(2*l-j);a=rho(r,l)*g.get(abs(j-l),F(0))/rho(k,j)
   if a:
    assert n<=d
    for p,v in enumerate(T[n]):c[p]+=a*v
  for n in sorted(set([abs(j-2),j+2])):
   a=F(next(it)); assert (n-j)%2==0
   for p,v in enumerate(T[n]):c[p]+=a*v
  assert all(not a or (p-j)%2==0 for p,a in enumerate(c))
  coeff.append(c)
 assert next(it,None) is None
 return coeff

def certify(r,k,g,w,depth_limit=20):
 B=to_bern(power_coefficients(r,k,g,w));stack=[(0,B)];leaves=checks=mx=bad=0
 while stack:
  depth,B=stack.pop();mx=max(mx,depth)
  for c in B:
   checks+=1
   if not pd_toeplitz(c):break
  else:
   leaves+=1;continue
  bad+=1
  assert depth<depth_limit,(r,k,depth)
  L,R=subdivide(B);stack.extend([(depth+1,R),(depth+1,L)])
 return leaves,checks,mx,bad

if __name__=='__main__':
 for key,(den,gn,wn) in DATA.items():
  r,k=map(int,key.split(','))
  assert den>0
  g=[F(x,den) for x in gn];w=[F(x,den) for x in wn]
  print('r=%d, k=%d: %s'%(r,k,certify(r,k,g,w)),flush=True)
