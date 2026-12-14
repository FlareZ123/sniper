"""Finite cut-signature / colored-tree packing upper bounds."""
from functools import lru_cache
from itertools import product

@lru_cache(None)
def patterns(r0):
 # A,B in static S; C,D in static T; selected cut A+C | B+D.
 # tuple edges AB, AC, AD, BC, BD, CD.
 out=[]
 for ac in range(r0+1):
  for ad in range(r0-ac+1):
   for bc in range(r0-ac-ad+1):
    bd=r0-ac-ad-bc; diag=ad+bc
    for ab in range(7-diag):
     for cd in range(7-diag-ab):
      k=ab+cd+diag
      if k<2:continue
      deg=(ab+ac+ad,ab+bc+bd,ac+bc+cd,ad+bd+cd)
      # Three distinct 2+2 partitions of regions.
      third=ab+ac+bd+cd
      out.append((k,(ab,ac,ad,bc,bd,cd),deg,third))
 return tuple(sorted(out))

@lru_cache(None)
def signature_table(q,h,r0,s,kfixed):
 assert s and r0<=6
 t=q-s; out={}
 maxk=kfixed if kfixed is not None else (5-h)*q
 def req(j):
  if j==0 or j==q:return 0
  return h if min(j,q-j)==1 else r0
 pats=patterns(r0)
 for a in range(s+1):
  for b in range(t+1):
   if a+b==0 or a+b==q:continue
   sizes=(a,s-a,b,t-b); A,B,C,D=sizes
   caps=(A*B,A*C,A*D,B*C,B*D,C*D)
   # Every region's cut and its min-degree requirement.
   lower=tuple(max(req(j),j*(h+1-j)) for j in sizes)
   stub=tuple(j*(6-j) for j in sizes)
   mn=7
   for K,e,deg,third in pats:
    if K<req(a+b) or K<max((a+b)*(h+1-a-b),(q-a-b)*(h+1-q+a+b)):continue
    if K>=mn:break
    if third<req(a+t-b):continue
    # The static shores are connected whenever r0<2h.
    if r0<2*h and ((A and B and not e[0]) or (C and D and not e[5])):continue
    if any(x>y for x,y in zip(e,caps)):continue
    if any(x<y for x,y in zip(deg,lower)):continue
    if sum(max(0,x-y) for x,y in zip(stub,deg))>maxk:continue
    # All region unions must obey the same degree budget; disjoint shore pairs.
    if max(0,(a+b)*(6-a-b)-K)+max(0,(q-a-b)*(6-q+a+b)-K)>maxk:continue
    if max(0,(a+t-b)*(6-a-t+b)-third)+max(0,(q-a-t+b)*(6-q+a+t-b)-third)>maxk:continue
    mn=K;break
   out[a,b]=mn
 return out

def treepack(s,t,score):
 """Maximum additive descendant score over all rooted two-colored trees."""
 forest={(0,0):0};tree={}
 for n in range(1,s+t+1):
  for a in range(max(0,n-t),min(s,n)+1):
   b=n-a
   tree[a,b]=max(forest.get((a-1,b),-10**9),forest.get((a,b-1),-10**9))
   forest[a,b]=max(tree[c,d]+score.get((c,d),0)+forest[a-c,b-d]
    for c in range(a+1) for d in range(b+1) if c+d)
 return tree[s,t]

@lru_cache(None)
def packing(q,h,r0,s,kfixed,weights,nontrivial=False):
 # weights is tuple length 5 for thresholds 2..6 (nonnegative integers)
 sig=signature_table(q,h,r0,s,kfixed)
 score={(a,b):sum(weights[r-2] for r in range(K,7)) if not nontrivial or 2<=a+b<=q-2 else 0
        for (a,b),K in sig.items()}
 return treepack(s,q-s,score)

if __name__=='__main__':
 import time
 for q,h,r,s,k in [(12,4,4,5,1),(15,4,4,5,1),(20,3,3,6,1),(25,3,3,5,2)]:
  st=time.time();table=signature_table(q,h,r,s,k)
  print(q,h,r,s,k,'time',round(time.time()-st,3),flush=True)
  for rr in range(h,7):
   w=tuple(int(i==rr) for i in range(2,7))
   print(rr,packing(q,h,r,s,k,w),packing(q,h,r,s,k,w,True),flush=True)
