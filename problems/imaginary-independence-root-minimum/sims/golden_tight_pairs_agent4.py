#!/usr/bin/env python3
"""Replay tightened two-defect certificates, using the existing exact kernel."""
import base64,json,zlib
from pathlib import Path
from fractions import Fraction as F
import golden_two_defect_agent4 as D

here=Path(__file__).parent
P=json.loads((here/'golden_separated_defect_cert_agent4.json').read_text())['tight']
D.NORMALS=tuple(map(tuple,P['normals']))
D.CONSTANTS=tuple(P['constants'])
axis=dict(zip(D.NORMALS,D.CONSTANTS))
D.root_box=lambda n:(F(-axis[-1,0]*n,10000),F(axis[1,0]*n,10000),F(-axis[0,-1]*n,10000),F(axis[0,1]*n,10000))

def bound(k,a,b,threshold,maxdepth=15):
 fac=D.facets(k)
 lo=max(c/y for x,y,c in fac if x==0 and y<0)
 hi=min(c/y for x,y,c in fac if x==0 and y>0)
 lower=[(F(c,x),F(-y,x)) for x,y,c in fac if x<0]
 upper=[(F(c,x),F(-y,x)) for x,y,c in fac if x>0]
 def rec(l,h,k):
  xl=max(c+s*(l if s>=0 else h) for c,s in lower)
  xh=min(c+s*(h if s>=0 else l) for c,s in upper)
  if xl>xh:return 1
  g=D.mul(D.mul(D.BETA,D.exp_range(-xh,-xl)),D.trig(a,b,l,h))[0]
  if g>threshold:return 1
  assert k>0 and l<h
  m=(l+h)/2
  return rec(l,m,k-1)+rec(m,h,k-1)
 return rec(lo,hi,maxdepth)

data=json.loads(zlib.decompress(base64.b64decode((here/'golden_tight_pairs_cert_agent4.b64').read_text())))
assert [c['params'] for c in data['independent']]==[[8,8,0],[9,7,0],[10,6,0]]
for case in data['independent']:D.Problem(*case['params']).verify(case['tree'])
assert len(data['adjacent'])==1 and data['adjacent'][0][:2]==[11,10]
i,j,a,b,q=data['adjacent'][0]
assert a or b
T=q*(D.SCALE//10**6)
print('EXACT PASS adjacent',(i,j),bound(i-1,a,b,T),bound(j-1,a,b,-a*D.SCALE-T))
