"""Complete remaining finite orders for original degree cap seven."""
from nb_side_hull34 import *
D=7;rm=7
bounds=[]
def check(lp,desc):
 v=certificate(lp,D,False,'wedge');assert v is not None and v<0,(desc,v);bounds.append(v);print('PASS',desc,'exact upper',float(v),flush=True)
for q in range(12,18):
 lp,ts=make(D,q,q,'all',2,rmax=rm,star='wedge');check(lp,(q,'all'))
for q in (9,10,11):
 for kind,pmin,req2 in [('two',2,True),('two',3,False),('three',3,False)]:
  if (q,kind,pmin) in [(9,'three',3),(10,'two',3)]:
   k=2 if kind=='two' else 3
   if k==3:
    lp,ts=make(D,q,q,'four',4,rmax=rm,star='wedge');charge(lp,ts,rm);check(lp,(q,'four'))
   for sides in sidepairs(q,k,pmin):
    lp,ts=make(D,q,q,kind,pmin,rmax=rm,star='wedge');charge(lp,ts,rm);mincut(lp,ts,q,k,sides,D)
    assert degree_profile_hull(lp,ts,q,k,sides,D,pmin=pmin)
    check(lp,(q,k,sides))
  else:
   lp,ts=make(D,q,q,kind,pmin,require2=req2,rmax=rm,star='wedge');check(lp,(q,kind,pmin))
print('PASS finite certificate count',len(bounds),'worst exact bound',float(max(bounds)),flush=True)
