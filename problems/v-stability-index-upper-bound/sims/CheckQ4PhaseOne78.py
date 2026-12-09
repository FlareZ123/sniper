# Seek the saturated opposite-private-label endpoint obstruction at Q=P=4, phase 1.
# Only check r vectors satisfying endpoint hit, equal gains and exact staircase equality.
from math import gcd
from itertools import product
import sys
from collections import Counter
counts=Counter()

def test(g,alpha,beta,shared,verbose=False):
 d=4*g
 # shared normalized residues positive 0..g-1 plus disjoint extras g
 u=(alpha*g,0)+tuple(x+g*a for x,a,b in shared)
 v=(0,beta*g)+tuple(x+g*b for x,a,b in shared)
 n=len(u)
 if sum(u)!=d or sum(v)!=d or gcd(d,*u)!=1 or gcd(d,*v)!=1:return None
 counts["families"]+=1
 R=4*g+2;K=R+1
 for aa in range(1,g):
  counts["rectangles"]+=1
  bb=g-aa; S=4*aa+2;T=4*bb+2;s=S-3;t=T-3
  L=(s,T);W=(S,t); M=(s,t)
  r0=(S*u[0]-1)%d;r1=(T*v[1]-1)%d
  cap=lambda h,r:tuple((h[0]*x+h[1]*y-rj+d-1)//d for x,y,rj in zip(u,v,r))
  # shared rows: enforce cap equality, min, no repair from either side
  options=[]
  for i in range(2,n):
   x,y=u[i],v[i];opts=[]
   for r in range(d):
    c=lambda h:(h[0]*x+h[1]*y-r+d-1)//d
    l,w,m=c(L),c(W),c(M)
    if min(l,w)!=m:continue
    if c((s-1,T+1))!=l or c((S+1,t-1))!=w:continue
    if c((s-1,T-1))!=l or c((S-1,t-1))!=w:continue
    opts.append(r)
   options.append(opts)
  for rs in product(*options):
   counts["candidate_residues"]+=1
   r=(r0,r1)+rs
   cL=cap(L,r);cW=cap(W,r);cM=cap(M,r)
   G=lambda h,c:sum(h)-sum(c)
   gamma=G(L,cL)
   if gamma<0 or G(W,cW)!=gamma or G(M,cM)!=gamma:continue
   BL=list(cL);BL[1]-=1;BW=list(cW);BW[0]-=1;q=tuple(map(max,BL,BW))
   if sum(q)+gamma+1!=K:continue
   counts["gain_envelopes"]+=1
   # exact all counts in H; gain and hits
   wit=[[] for _ in range(n)];bad=False;maxgain=-1
   for a in range(g):
    for b in range(g-a):
     for e in range(4):
      for f in range(4):
       h=(4*a+e,4*b+f);c=cap(h,r);gain=G(h,c)
       fit=all(x<=y for x,y in zip(c,q))
       if fit:maxgain=max(maxgain,gain)
       if fit and gain>gamma:bad=True;break
       if gain!=gamma:continue
       for i in range(n):
        if (h[0]*u[i]+h[1]*v[i]-r[i]-1)%d==0 and all(x<=y+(j==i) for j,(x,y) in enumerate(zip(c,q))):wit[i].append(h)
      if bad:break
     if bad:break
    if bad:break
   if bad or maxgain!=gamma or any(not x for x in wit):continue
   counts["socle_envelopes"]+=1
   # A common pure factor means one may choose the witnesses separately.
   common=[i for i in range(n) if q[i]>0 and all(any(cap(h,r)[i]-(j==i)<q[i] for h in hs) for j,hs in enumerate(wit))]
   if not common:
    print('RESIDUAL',u,v,r,q,wit,flush=True);return (u,v,r,q,wit)
   counts["common_pure"]+=1
 return None

N=int(sys.argv[1]) if len(sys.argv)>1 else 7
# all n4 phase-one residual shapes with exactly two shared rows and sum of min weights=d
for g in range(2,N+1):
 for x in range(1,g):
  if gcd(x,g)>1:continue
  # min(Pu,Qv) normalized w, sum of common residues g
  y=g-x
  for alpha in range(1,4):
   for beta in range(1,4):
    for a1 in range(4-alpha):
     a2=3-alpha-a1
     for b1 in range(4-beta):
      b2=3-beta-b1
      if a1*b1 or a2*b2:continue
      res=test(g,alpha,beta,[(x,a1,b1),(y,a2,b2)])
      if res:sys.exit(1)
print('PASS: no residual through g',N,dict(counts))
assert counts['socle_envelopes']==counts['common_pure']
