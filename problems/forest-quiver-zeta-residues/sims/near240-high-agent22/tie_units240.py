#!/usr/bin/env python3
"""Necessary binary-unit congruence on diagonal minimum ties."""
from highlong240 import *

def precision(vs,P,Q,tag):
 v=[x[0] for x in vs];a,b,c,d=v[4:];ly0,ly1=P;lz0,lz1=Q
 if tag=='BC':
  # ly-lz=c-b; m=b-lz=c-ly.
  # gaps to A,D and lower bound F0+XMIN evaluated over whole box.
  g=min(a-b+lz0,d-b-ly1)
  for i,(j,k) in enumerate(product((0,1),repeat=2)):
   g=min(g,v[i]-b-j*ly1+(1-k)*lz0+XMIN)
  return min(g,vs[5][2],vs[6][2],848),vs[5][1],vs[6][1],-1,c-b
 if tag=='AD':
  # ly+lz=d-a; m=a.
  g=min(b-lz1-a,c-ly1-a)
  for i,(j,k) in enumerate(product((0,1),repeat=2)):g=min(g,v[i]-j*ly1-k*lz1-a+XMIN)
  return min(g,vs[4][2],vs[7][2],848),vs[4][1],vs[7][1],1,d-a
 raise ValueError(tag)
