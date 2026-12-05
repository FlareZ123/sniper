#!/usr/bin/env python3
"""Exact enumeration for the z=5, x=14, y=35, G6=7 top profile."""
from itertools import combinations
from collections import defaultdict, Counter
from math import comb
S6=range(6)
P6=list(combinations(S6,2)); T6=list(combinations(S6,3)); R6=list(combinations(S6,4))
PB={p:i for i,p in enumerate(P6)}
Pmask=[sum(1<<i for i in p) for p in P6]
Tmask=[sum(1<<i for i in t) for t in T6]
Rmask=[sum(1<<i for i in r) for r in R6]
Tp=[[i for i,p in enumerate(Pmask) if p&t==p] for t in Tmask]
Rp=[[i for i,t in enumerate(Tmask) if t&r==t] for r in Rmask]
base=(PB[(0,1)],PB[(2,3)],PB[(4,5)])

def graph_deg(edges):
 d=[0]*6
 for e in edges:
  a,b=P6[e];d[a]+=1;d[b]+=1
 return d

def family_map(n,deg):
 out=defaultdict(list)
 for inds in combinations(range(20),n):
  ds=[0]*6; ps=[0]*15
  for i in inds:
   for v in T6[i]:ds[v]+=1
   for p in Tp[i]:ps[p]+=1
  if ds==[deg]*6 and max(ps)<=2:
   out[tuple(ps)].append(sum(1<<i for i in inds))
 return out

def enum():
 Js=[e for e in combinations(range(15),6) if graph_deg(e)==[2]*6]
 Ls=[e for e in combinations(range(15),3) if graph_deg(e)==[1]*6]
 Fa,Fc=family_map(6,3),family_map(8,4)
 # R4: three distinct four-sets, exact triple coverage vector.
 Rlookup=defaultdict(list)
 for rs in combinations(range(15),3):
  cov=[0]*20
  for r in rs:
   for i in Rp[r]:cov[i]+=1
  Rlookup[tuple(cov)].append(rs)
 parts=[(i,j) for i in range(20) for j in range(i+1,20) if Tmask[i]^Tmask[j]==63]
 H=[sum(p in base for p in tp) for tp in Tp]
 counts=Counter();sol=[]
 for J in Js:
  for La in Ls:
   reqa=tuple(2-int(p in base)-int(p in J)-int(p in La) for p in range(15))
   if reqa not in Fa:continue
   for Lb in Ls:
    reqb=tuple(2-int(p in base)-int(p in J)-int(p in Lb) for p in range(15))
    if reqb not in Fa:continue
    reqc=tuple(2-int(p in La)-int(p in Lb) for p in range(15))
    if reqc not in Fc:continue
    counts['graph_triples']+=1
    for a in Fa[reqa]:
     for b in Fa[reqb]:
      for c in Fc[reqc]:
       counts['family_triples']+=1
       residual=[2-H[i]-((a>>i)&1)-((b>>i)&1)-((c>>i)&1) for i in range(20)]
       for i,j in parts:
        v=list(residual);v[i]+=2;v[j]+=2
        for rs in Rlookup.get(tuple(v),[]):
         counts['P4']+=1
         p4=[(1<<1)|(1<<2)|(Pmask[e]<<3) for e in J]
         p4 += [(1<<0)|(1<<1)|(Pmask[e]<<3) for e in La]
         p4 += [(1<<0)|(1<<2)|(Pmask[e]<<3) for e in Lb]
         p4 += [(1<<1)|(Tmask[t]<<3) for t in range(20) if a>>t&1]
         p4 += [(1<<2)|(Tmask[t]<<3) for t in range(20) if b>>t&1]
         p4 += [(1<<0)|(Tmask[t]<<3) for t in range(20) if c>>t&1]
         p4 += [Rmask[r]<<3 for r in rs]
         assert len(p4)==len(set(p4))==35
         sol.append(tuple(sorted(p4)))
 print('Js',len(Js),'Ls',len(Ls),'Ta keys',len(Fa),'Tc keys',len(Fc),counts,'unique',len(set(sol)))
 return sorted(set(sol))

#!/usr/bin/env python3
"""Exact middle-layer completion of fixed P4; no numerical solver."""
from itertools import combinations
from collections import Counter
F=[sum(1<<j for j in c) for c in combinations(range(9),4)]
T=[sum(1<<j for j in c) for c in combinations(range(9),3)]
UofT=[[i for i,u in enumerate(F) if t&u==t] for t in T]
TofU=[[i for i,t in enumerate(T) if t&u==t] for u in F]
P=[sum(1<<j for j in c) for c in combinations(range(9),2)]
TofP=[[i for i,t in enumerate(T) if t&p==p] for p in P]

def find(p4,x,missing=0):
 cov=[sum((u&v)==0 for v in p4) for u in F]
 base=sum(max(0,a-2) for a in cov)
 budget=6*x+5*len(p4)-252-base
 if budget<0:return None,1
 req=[max(0,2-a) for a in cov]
 # Include pair coverage constraints when a singleton pattern is fixed.
 pr=[(p&missing).bit_count() for p in P]
 constraints=[(tuple(TofU[i]),req[i]) for i in range(126) if req[i]]
 constraints += [(tuple(TofP[i]),pr[i]) for i in range(36) if pr[i]]
 sets=[sum(1<<t for t in c) for c,_ in constraints]
 need=[n for _,n in constraints]
 allmask=(1<<84)-1
 nodes=0
 def go(on,off,req,budget):
  nonlocal nodes
  nodes+=1
  while True:
   if budget<0 or on.bit_count()>x:return None
   free=allmask^(on|off)
   if free.bit_count()+on.bit_count()<x:return None
   if on.bit_count()==x:
    return on if all((on&m).bit_count()>=n for m,n in zip(sets,need)) else None
   # Selecting a triple can only spend more excess as demands disappear.
   bad=0
   for j in range(84):
    if free>>j&1 and sum(req[i]==0 for i in UofT[j])>budget:bad|=1<<j
   if bad:off|=bad;free^=bad
   best=None;force=0
   for m,n in zip(sets,need):
    d=n-(on&m).bit_count()
    if d<=0:continue
    avail=m&free;a=avail.bit_count()
    if a<d:return None
    if a==d:force|=avail
    elif best is None or (a-d,a)<best[:2]:best=(a-d,a,avail)
   if not force:break
   while force:
    bit=force&-force;force^=bit;on|=bit;j=bit.bit_length()-1
    for i in UofT[j]:
     if req[i]:req[i]-=1
     else:budget-=1
  if best is None:
   # All constraints satisfied. Any completion has same total excess; choose
   # arbitrary remaining triples (adding cannot hurt any lower constraint).
   for _ in range(x-on.bit_count()):
    if not free:return None
    bit=free&-free;on|=bit;free^=bit
   return on
  avail=best[2]
  # First selected candidate in fixed order gives a complete partition.
  while avail:
   bit=avail&-avail;avail^=bit;j=bit.bit_length()-1
   rr=req.copy();b=budget
   for i in UofT[j]:
    if rr[i]:rr[i]-=1
    else:b-=1
   got=go(on|bit,off,rr,b)
   if got is not None:return got
   off|=bit
  return None
 out=go(0,0,req,budget)
 if out is not None:
  assert out.bit_count()==x and all((out&m).bit_count()>=n for m,n in zip(sets,need))
  return tuple(T[i] for i in range(84) if out>>i&1),nodes
 return None,nodes


if __name__=='__main__':
 p4s=enum();counts=Counter()
 assert len(p4s)==648
 for p4 in p4s:
  f3,nodes=find(p4,14);counts['nodes']+=nodes
  assert f3 is None, (p4,f3)
  counts['middle_failure']+=1
 assert counts['middle_failure']==648
 print(counts)
 print('PASS: every G6=7 profile has no middle-layer completion')
