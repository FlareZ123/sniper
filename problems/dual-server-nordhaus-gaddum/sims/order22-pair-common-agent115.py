#!/usr/bin/env python3
"""Exact remaining scalar/profile checks for the order-22 pair-common theorem."""
from pathlib import Path
import sys
from fractions import Fraction as F
sys.path.insert(0,str(Path(__file__).parent/'order21-six-agent115'))
from profiles import profiles,bound,threshold,dense
from repaircuts115 import no1,no2
n,A=22,10
assert all(dense(n,d,A)[0]<A+1 for d in range(9,n))
# At d=5 six deficiencies without a saving force 5 triples on the large side.
for x2 in range(7):
 for x3 in range(7-x2):
  y2=6-x2-x3
  R=[(4,0)]*x2+[(3,0)]*x3
  B=[(4,0)]*y2
  if no1(16,R,B,2):assert x3>=5
# At d=6 any five deficiencies permit a saving.
for x in range(6):
 assert not no1(15,[(4,0)]*x,[(4,0)]*(5-x),2)
# In equality all six deficiencies have pair traces, hence closed size >=5.
# If fewer than two are on one side, there are two savings.
for x in [0,1,5,6]:
 assert not no2(15,[(5,0)]*x,[(5,0)]*(6-x),2)
# Degree-eight exact mixture from the order21 general complement-moment bound.
aa=[[1,0,3,0,5,1,1,2],[1,0,3,0,4,2,1,4],[0,1,3,1,3,1,1,3],[0,2,2,2,2,1,1,3],[0,1,3,3,1,1,1,3]]
ww=[15489,4826,46060,25020,8604]
ps=list(profiles(n,A,8,0,0,threshold(n,8,A),'B'))
v=bound((8,13),ps,aa,ww,[7688],[0],99999,n,A,8,'B')
assert len(ps)==139 and v==F(6787381,622216)<11
print('PASS: low-degree repair tests, dense degree >=9, degree-eight',len(ps),'profiles, exact bound',v)
