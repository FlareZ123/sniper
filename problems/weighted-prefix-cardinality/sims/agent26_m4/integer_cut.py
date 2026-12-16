"""Binary Chvatal-Gomory cuts from signed integer rows, and exact dual loss rows."""
from profile_literal_replay import *
import math

def add_candidate(Q,out,row,b,x):
 row=tuple(sorted((int(i),int(c)) for i,c in row if c));b=int(b)
 if b>=Q.get(row,b+1):return
 v=sum(c*float(x[i]) for i,c in row)-b;scale=max(1,abs(b),max((abs(c) for i,c in row),default=1))
 if v>1e-7*scale:out.append((v/scale,row,b))

def round_cuts(Q,x,lam=None,limit=40,scan=80):
 out=[];rank=[]
 for k,(row,b) in enumerate(Q.items()):
  if not row:continue
  # Only rows with nontrivial integer coefficient scales are useful here.
  m=max(abs(c) for i,c in row)
  if m<=1:continue
  gap=b-sum(c*float(x[i]) for i,c in row)
  if gap>m*.45+1e-6:continue
  rank.append((gap/max(1,m),-max(0,lam[k]) if lam else 0,row,b))
 for _,__,row,b in sorted(rank)[:scan]:
  g=math.gcd(*(abs(c) for i,c in row));rr=[(i,c//g) for i,c in row];bb=b//g
  if g>1:add_candidate(Q,out,rr,bb,x)
  m=max(abs(c) for i,c in rr)
  if m<=1:continue
  div=set(range(2,min(m,12)+1));div.update(abs(c) for i,c in rr if abs(c)>1)
  if len(div)>35:div=set(sorted(div)[:12]+sorted(div)[-18:])
  d=2
  while d<=m:div.add(d);d*=2
  for d in div:
   qr=[(i,c//d,c%d) for i,c in rr];B,R=divmod(bb,d);v0=sum(q*float(x[i]) for i,q,r in qr)
   if v0>B+1e-7:add_candidate(Q,out,[(i,q) for i,q,r in qr],B,x)
   # Complement a subset of binary variables; evaluate exact RHS rounding.
   vals=sorted([(i,r,float(x[i])) for i,q,r in qr if r],key=lambda t:(-(t[1]/d)/max(1e-9,1-t[2]),-t[2]))
   accum=0;z=0.;best=0.;bestk=0;bestb=B
   for k,(i,r,xx) in enumerate(vals,1):
    accum+=r;z+=xx;rhs=B+(R-accum)//d+k;v=v0+z-rhs
    if v>best+1e-7:best=v;bestk=k;bestb=rhs
   if bestk:
    S={i for i,r,xx in vals[:bestk]};add_candidate(Q,out,[(i,q+(i in S)) for i,q,r in qr],bestb,x)
 for v,row,b in sorted(out,reverse=True)[:limit]:addrow(Q,row,b)
 return len(out)

def dual_target_cuts(Q,x,cert,need,limit=40):
 rows,c,lam,U,red=cert;slack=U-D*need
 if slack<0:return
 out=[]
 # For a candidate with score >= need, all dual slack terms sum to <=slack.
 # Individual integer row slacks and exact reduced-cost losses give necessary
 # lower bounds and knapsack cover cuts.
 for (r,b),l in zip(rows,lam):
  if l<=0:continue
  bound=slack//l
  if b-sum(min(0,a) for _,a in r)<=bound:continue
  add_candidate(Q,out,[(i,-a) for i,a in r],bound-b,x)
 # Reduced-cost loss cover with signed deviations; sum of losses <= slack.
 loss=[(i,abs(r),r>0,1-float(x[i]) if r>0 else float(x[i])) for i,r in enumerate(red) if r]
 for mode in range(3):
  order=sorted(loss,key=lambda t:-(t[1]/max(1e-9,1-t[3])) if mode==0 else (-t[3] if mode==1 else -t[1]))
  # Start at distinct high-loss terms to find diverse valid covers.
  for start in range(min(10,len(order))):
   S=[];W=0
   for i,w,comp,v in order[start:]:
    S.append((i,w,comp,v));W+=w
    if W>slack:break
   if W<=slack:continue
   for t in sorted(S,key=lambda t:t[3]):
    if W-t[1]>slack:S.remove(t);W-=t[1]
   b=len(S)-1-sum(comp for i,w,comp,v in S)
   add_candidate(Q,out,[(i,-1 if comp else 1) for i,w,comp,v in S],b,x)
 for v,row,b in sorted(out,reverse=True)[:limit]:addrow(Q,row,b)
