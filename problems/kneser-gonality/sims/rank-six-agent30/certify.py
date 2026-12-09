"""Self-contained finite rank-six replay: structural, 44 local, 9 global tests."""
from strength import *
from math import ceil
import sys

def structural():
 x=ceil(Q(3003*5005,49*2002));assert x==154
 for expected in [52,46]:
  x=ceil(Q(3003)/(84-sparse(15,6,x-1)));assert x<=expected;x=expected
 assert x==46
 cap=0
 for m in range(1,46):
  for a in range(m):
   r=m-a-1;e=min(m*a//2,m*m//4,a+min(a,28)*r+r*r//4)
   if a>=r-1:e=min(e,a*(m-a))
   if 84*m-2*e<3003:cap=max(cap,a)
 assert cap<=35
 print('PASS structural cutoff 45 and maximum degree 35',flush=True)

def local():
 for m in range(2,46):
  L,S=base(m);L.add([(S['E'],2)],sparse(15,6,m));L.c[S['NP']]=1;L.c[S['E']]=-Q(1,5)
  if m<=43:
   res,val=L.solve();assert val is not None and val>Q(3,2),(m,val)
   print('PASS local',m,'margin >=',Q(int((val-Q(3,2))*10**10),10**10),flush=True)
  else:
   res,val=L.solve(True);assert val is not None and val>0,(m,val)
   print('PASS impossible order',m,'margin >=',Q(int(val*10**10),10**10),flush=True)

def global_check():
 intervals=[(22,50),(51,100),(101,124),(125,250),(251,400),(401,600),(601,800),(801,1000),(1001,1201)]
 assert intervals[0][0]==22 and intervals[-1][1]==1201 and all(b+1==c for (a,b),(c,d) in zip(intervals,intervals[1:]))
 if len(sys.argv)==3:intervals=[tuple(map(int,sys.argv[1:3]))]
 for lo,hi in intervals:
  L,S,H,R,RS=build(lo,hi);res,val=L.solve(True);assert res.success and val is not None and val>0,(lo,hi,val)
  print('PASS global',lo,hi,'margin >=',Q(int(val*10**10),10**10),flush=True)
if __name__=='__main__':
 if '--global-only' not in sys.argv and len(sys.argv)!=3:structural();local()
 if '--local-only' not in sys.argv:global_check()
