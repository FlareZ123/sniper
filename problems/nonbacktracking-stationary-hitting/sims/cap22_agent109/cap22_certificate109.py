"""Complete order-22 low-cut certificate; run with Python >=3.10, stdlib only."""
from fractions import Fraction as F
from itertools import product
from time import monotonic
from collections import Counter
from cap22_profiles109 import profiles,target3,bound_pair,check_uncrossing
from local_bound109 import articulation
from cut2_analytic109 import pair,special
from forced_profile109 import quot

def main():
 t=monotonic();print('CROSSING_EXCEPTIONS',check_uncrossing(),flush=True)
 q=[quot(i,j) for i,j in product((0,1),repeat=2)]
 assert min(z[0] for z in q)==F(11,28)
 assert tuple(min(z[1][j] for z in q) for j in range(4))==(F(22,67),F(312,737),F(312,737),F(39,67))
 print('FORCED_QUOTIENTS',q,flush=True)
 count=Counter();margins={}
 def record(cat,margin):
  assert margin>0,(cat,margin)
  margins[cat]=min(margins.get(cat,margin),margin)
 for K,k,nr in product((4,6),(2,4,6),range(9,14)):
  a=min(nr,22-nr);T=target3(k);row=Counter()
  for A,B in product(profiles(nr,k,K,a),profiles(22-nr,0,K,a)):
   z=bound_pair(A,B,k,K,T)
   if z is None:continue
   row['pairs']+=1
   if z<T:record('direct46',(T-z)/3);continue
   x=articulation(A,B)
   if x:
    row['articulation46']+=1
    opts=[x] if isinstance(x,tuple) else x
    z=max(3*(X.bound()+Y.bound()) for X,Y in opts)
    record('articulation46',(T-z)/3);continue
   row['refined_pairs']+=1
   zs=[]
   for A1,B1 in ((X,B) for X in A.refinements()) if max(A.dc)>=max(B.dc) else ((A,X) for X in B.refinements()):
    z=bound_pair(A1,B1,k,K,T)
    if z is None:continue
    row['refinements']+=1;zs.append(z)
    record('refined46',(T-z)/3)
   assert zs,(K,k,nr,A.data(),B.data())
  count.update(row);print('CUT',K,k,nr,dict(row),flush=True)
 for k,nr in product((2,4,6),range(9,14)):
  a=min(nr,22-nr);T=target3(k)/3;row=Counter()
  for A,B in product(profiles(nr,k,2,a),profiles(22-nr,0,2,a)):
   if len(A.ports)==len(B.ports)==1:continue
   row['pairs2']+=1;x=special(A,B)
   if x:
    cat,z=x;row[cat]+=1
    if cat=='root-articulation':assert z==T
    else:record(cat,T-z)
   else:
    z=pair(A,B);row['direct2']+=1;record('direct2',T-z)
  count.update(row);print('CUT',2,k,nr,dict(row),flush=True)
 print('COUNTS',dict(count),flush=True)
 print('MARGINS',[(cat,str(x),float(x)) for cat,x in margins.items()],flush=True)
 assert count['pairs']==6865 and count['refinements']==495 and count['pairs2']==126,count
 print('PASS; elapsed seconds',monotonic()-t,flush=True)
if __name__=='__main__':main()
