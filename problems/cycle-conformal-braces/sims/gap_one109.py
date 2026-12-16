"""Finite gap-one cut certificate for the Gorsky--Kuske stronger conjecture.
Run in the sims directory: python3 gap_one109.py (Python 3.10+).
Imports only cert from the exact relative-cyclability checker cut_profiles109.py.
No graph-order bound or sampled graphs. If no port is tight, the gap-two
cut proof in regular-brace-proof-agent109.md applies with the same shores.
"""
from itertools import product
from functools import lru_cache
from collections import Counter
from cut_profiles109 import cert

def opts(c):
 return [(p,q) for p in range(int(c>0),c+1) for q in range(c+1) if p+q>=c-1]

@lru_cache(None)
def pathneed(j,h,eps,eph,n,bonus=0):
 assert 0<=j<=h and len(eph)==2 and n>=0
 if j<=2:return 0
 ds=(h+1,)*j
 # eph gives available high endpoints; may compress any.
 for u in range(n+1):
  for mask in range(4):
   ep=tuple(sorted(eph[i] if (mask>>i)&1 else 0 for i in range(2)))
   L=j+u+sum(x>0 for x in ep)+bonus
   if cert(eps,L,ds,ep):return u
   if j>=4 and h>=j and all(x==0 or x>=j+2 for x in ep) and L+2*eps>=max(2*j-1,j+4):return u
 return n+1

# Strictly sufficient: select high endpoints in disjoint own-color pools, compress other shore.
def close_capacity(k,a,g,aa,bb):
 b=k-a;ap,aq=aa;bp,bq=bb
 da=ap+aq==a-1;db=bp+bq==b-1
 # abstract cert for one-shore cycles, shortcut, or private blocking.
 for p,c,t,d,eps,otherq,otherc in [(ap,a,k-g,da,1,0,0),(bp,b,g,db,1,0,0),(aq,a,g,da,0,bq,b),(bq,b,k-g,db,0,aq,a)]:
  high=p+int(d)
  if high>=t+1 and cert(eps,k,(p+1,)*(t+1),()):return 'cycle-exact'
  if high>=t and c>=t+1 and (eps or high>=t+1):
   if cert(eps,k-1,(p+1,)*t,(0,0)):return 'shortcut-exact'
   if t>=4 and p>=t and k-1+2*eps>=max(2*t-1,t+4):return 'shortcut-tight'
  if eps==0 and otherc>0 and otherq==0 and high>=t and cert(eps,k,(0,)+(p+1,)*t,()):return 'private-exact'
 for c,d,p,q,dc,dd,t,oppF,oppR in [(a,b,ap,bq,da,db,k-g,bp,aq),(b,a,bp,aq,db,da,g,ap,bq)]:
  n=k-t-2
  for e in range(3):
   if e==1 and not (dc or dd):continue
   if e==2 and not (dc and dd):continue
   if t<e:continue
   for j in range(max(0,t-e-q),min(p,t-e)+1):
    l=t-e-j
    if e and (j+e>c or l+e>d):continue
    if e==0:
     # Additional common endpoints from either color, retained on just one shore.
     for eps,h,otherh,othercount,owncount in [
          (1,p,oppF,max(0,oppF+int(dd)-l),p+int(dc)-j),
          (0,q,oppR,max(0,oppR+int(dc)-j),q+int(dd)-l)]:
      for x in range(min(2,owncount)+1):
       for y in range(min(2-x,othercount)+1):
        if eps==0 and oppR==0 and y:continue
        ep=(h+1,)*x+(otherh+1,)*y+(0,)*(2-x-y)
        if eps==1:
         uf=pathneed(j,p,1,ep,n);ur=pathneed(l,q,0,(0,0),n,c if oppR==0 and j==c else 0)
        else:
         uf=pathneed(j,p,1,(0,0),n);ur=pathneed(l,q,0,ep,n,c if oppR==0 and j==c else 0)
        if uf+ur<=n:return 'cross-endpoint'
    fx=p-j+int(dc);rx=q-l+int(dd)
    # Number of high special endpoints selected in own color, then high common endpoints.
    # If e=1 pivot needed in deficient color, it is high. If e=2 both have one pivot, high.
    # Other special endpoints can be picked high if spare, and remaining may be arbitrary.
    fs=min(e,fx);rs=min(e,rx)
    for fc in range(min(2-e,fx-fs)+1):
     for rc in range(min(2-e-fc,rx-rs)+1):
      fep=(p+1,)*(fs+fc)+(0,)*(2-fs-fc)
      rep=(q+1,)*(rs+rc)+(0,)*(2-rs-rc)
      uf=pathneed(j,p,1,fep,n);ur=pathneed(l,q,0,rep,n)
      if uf+ur<=n:return 'path-exact'+str(e)
 return None

def pairs(c,p,q,has):
 if not has:return (None,)
 if p+q==c-1:return ((p+1,q+1),)
 return tuple((f,c+1-f) for f in range(2,c+1))

def close_pair(k,a,g,aa,bb,pa,pb):
 b=k-a;ap,aq=aa;bp,bq=bb
 da=ap+aq==a-1;db=bp+bq==b-1
 # Tight port that is private can be used as a blocker.
 for h,c,t,d,other in [(aq,a,g,da,pb),(bq,b,k-g,db,pa)]:
  if other and other[1]==1 and h+int(d)>=t and cert(0,k,(0,)+(h+1,)*t,()):return 'private'
 for c,d,p,q,dc,dd,pc,pd,t in [(a,b,ap,bq,da,db,pa,pb,k-g),(b,a,bp,aq,db,da,pb,pa,g)]:
  n=k-t-2
  # Common endpoint case. Reserve one or both known tight ports as common endpoints.
  for usec,used in product(range(2),repeat=2):
   if usec and pc is None or used and pd is None:continue
   if not (usec or used):continue
   nf=p+int(dc)-int(bool(usec and pc[0]>=p+1));nr=q+int(dd)-int(bool(used and pd[1]>=q+1))
   fixed=[x for x in (pc if usec else None,pd if used else None) if x]
   for j in range(max(0,t-min(q,nr)),min(p,nf,t)+1):
    l=t-j
    for hf in range(min(2-len(fixed),nf-j)+1):
     for hr in range(min(2-len(fixed)-hf,nr-l)+1):
      fe=tuple(x[0] for x in fixed)+(p+1,)*hf+(0,)*(2-len(fixed)-hf)
      re=tuple(x[1] for x in fixed)+(q+1,)*hr+(0,)*(2-len(fixed)-hr)
      if pathneed(j,p,1,fe,n)+pathneed(l,q,0,re,n)<=n:return 'common'
  for e in (1,2):
   for usec,used in product(range(2),repeat=2):
    if usec and pc is None or used and pd is None:continue
    if e==1 and not(usec or used) or e==2 and not(usec and used):continue
    nf=p+int(dc)-int(bool(usec and pc[0]>=p+1));nr=q+int(dd)-int(bool(used and pd[1]>=q+1))
    for j in range(max(0,t-e-min(q,nr)),min(p,nf,t-e)+1):
     l=t-e-j
     if j+e>c or l+e>d:continue
     sf=min(e-usec,nf-j);sr=min(e-used,nr-l)
     for hf in range(min(2-e,nf-j-sf)+1):
      for hr in range(min(2-e-hf,nr-l-sr)+1):
       fe=((pc[0],) if usec else ())+(p+1,)*(sf+hf)+(0,)*(2-usec-sf-hf)
       re=((pd[1],) if used else ())+(q+1,)*(sr+hr)+(0,)*(2-used-sr-hr)
       if pathneed(j,p,1,fe,n)+pathneed(l,q,0,re,n)<=n:return 'edge'+str(e)
 return None


def solve(k):
 counts=Counter();pairs_count=0;pair_methods=Counter();no_tight=0
 for a in range(k//2+1):
  b=k-a
  for g in range(k//2,(k+1)//2+1):
   for aa,bb in product(opts(a),opts(b)):
    verdict=close_capacity(k,a,g,aa,bb)
    if verdict:
     counts[verdict]+=1
     continue
    counts['refine']+=1
    da=sum(aa)==a-1;db=sum(bb)==b-1
    if not da and not db:no_tight+=1
    # At least one tight port exists; otherwise the prior gap-two cut proof applies.
    # If deficient, choose its guaranteed tight pivot; otherwise choose any tight port.
    for ta,tb in [(True,False),(False,True),(True,True)]:
     if (not a and ta) or (not b and tb) or (da and not ta) or (db and not tb):continue
     for pa,pb in product(pairs(a,*aa,ta),pairs(b,*bb,tb)):
      result=close_pair(k,a,g,aa,bb,pa,pb)
      assert result,('unclosed',k,a,g,aa,bb,pa,pb)
      pairs_count+=1;pair_methods[result]+=1
 result=(sum(counts.values()),counts['refine'],no_tight,pairs_count)
 print(k,result,dict(counts),dict(pair_methods),flush=True)
 return result

EXPECTED={4:(75,0,0,0),5:(248,0,0,0),6:(303,0,0,0),
          7:(872,1,1,9),8:(878,1,1,11),9:(2340,2,2,36),
          10:(2075,0,0,0),11:(5266,3,3,85),12:(4276,1,1,35),
          13:(10488,4,4,160),14:(7986,3,3,143),15:(19100,0,0,0)}
if __name__=='__main__':
 for k in range(4,16):
  got=solve(k)
  if k in EXPECTED:assert got==EXPECTED[k],(k,got,EXPECTED[k])
 print('All finite gap-one cuts k=4..15 excluded.')
