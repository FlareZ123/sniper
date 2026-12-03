#!/usr/bin/env python3
from profiles import *
from itertools import permutations,product
class CNF:
 def __init__(self):self.n=210;self.clauses=[]
 def var(self):self.n+=1;return self.n
 def add(self,*lits):
  lits=list(dict.fromkeys(lits))
  if any(-x in lits for x in lits):return
  self.clauses.append(lits)
 def total(self,x,cap=None,back=True):
  if not x:return []
  cap=len(x) if cap is None else min(len(x),cap)
  if cap<=0:return []
  if len(x)==1:return x[:cap]
  a=self.total(x[:len(x)//2],cap,back);b=self.total(x[len(x)//2:],cap,back)
  c=[self.var() for _ in range(min(cap,len(a)+len(b)))]
  for i,v in enumerate(a):self.add(-v,c[i])
  for j,w in enumerate(b):self.add(-w,c[j])
  for i,v in enumerate(a):
   for j,w in enumerate(b):self.add(-v,-w,c[min(i+j+1,cap-1)])
  if back:
   for i in range(len(a)+1):
    for j in range(len(b)+1):
     if i+j>=len(c):continue
     self.add(*([a[i]] if i<len(a) else []),*([b[j]] if j<len(b) else []),-c[i+j])
  return c
 def eqcount(self,c,k,sel=None):
  guard=[] if sel is None else [-sel]
  if k>len(c):self.add(*guard);return
  if k:self.add(*guard,c[k-1])
  if k<len(c):self.add(*guard,-c[k])
 def atmost(self,x,k):
  if k<0:self.add();return
  if len(x)<=k:return
  if not k:
   for v in x:self.add(-v)
   return
  c=self.total(x,k+1,False);self.add(-c[k])
 def lexmax(self,p):
  eq=None
  for i,t in enumerate(T):
   j=TI[tuple(sorted(p[v] for v in t))]
   if i==j:continue
   x,y=i+1,j+1
   self.add(*([] if eq is None else [-eq]),x,-y)
   e=self.var();self.add(-e,-x,y);self.add(-e,x,-y)
   if eq is None:self.add(x,y,e);self.add(-x,-y,e)
   else:self.add(-e,eq);self.add(-eq,x,y,e);self.add(-eq,-x,-y,e)
   eq=e
 def write(self,path):
  with open(path,'w') as f:
   print('p cnf',self.n,len(self.clauses),file=f)
   for c in self.clauses:print(*c,0,file=f)

def make(mask,maxm=55,sym='twins',extra=True,minm=53,stage=1):
 pf=profiles(mask,maxm,minm,stage)
 if not pf:return None
 l=mask.bit_count();typ=[(mask&f).bit_count() for f in TF];no=[i for i in range(84) if not typ[i]];yes=[i for i in range(84) if typ[i]]
 c=CNF();h=lambda i:i+1;q=lambda j:j+85
 for j,f in enumerate(UF):
  for i in f:c.add(-q(j),h(i))
  c.add(q(j),*(-h(i) for i in f))
 for i in yes:c.add(-h(i),*(q(j) for j,f in enumerate(UF) if i in f))
 Hthrough=[]
 for j,p in enumerate(P):
  if not(mask>>j&1):
   lits=[h(i) for i in no if TF[i]>>j&1];c.add(*lits);Hthrough.append(lits)
 # Profile-dependent exact cardinalities. Count outputs are equivalences.
 cn=c.total([h(i) for i in no],max(x[3] for x in pf)+1)
 cy=c.total([h(i) for i in yes],max(x[4] for x in pf)+1)
 cz=c.total([q(j) for j in range(126)],max(x[5] for x in pf)+1)
 if stage>=4:
  # Unconditional bounds shared by all numerical profiles.
  for count,idx in [(cn,3),(cy,4),(cz,5)]:
   lo=min(x[idx] for x in pf);hi=max(x[idx] for x in pf)
   if lo:c.add(count[lo-1])
   if hi<len(count):c.add(-count[hi])
  # Exact objective relation u-z=84+l-m when m is fixed.
  if minm==maxm:
   obj=c.total([h(i) for i in yes]+[-q(j) for j in range(126)],210+l-maxm+1)
   c.eqcount(obj,210+l-maxm)
 # Defective quadruples: exactly 2 or 3 A-faces.
 defects=[-h(i) for i in range(84) if typ[i]==1]+[h(i) for i in range(84) if typ[i]==3];fixed=typ.count(2)
 if extra:
  for f in UF:
   d=c.var();defects.append(d)
   for pat in product([0,1],repeat=4):
    c.add(*(-h(i) if bit else h(i) for i,bit in zip(f,pat)),d if sum(pat) in (1,2) else -d)
 dcap=max(x[6]-fixed for x in pf);cd=c.total(defects,dcap+1,False)
 if stage>=4 and dcap<len(cd):c.add(-cd[dcap])
 # Global lower-shadow excess = sum of all B-degree unary counts above one.
 fcap=max(4*x[2]+x[1]-120 for x in pf)
 ef=[];efv=[];efo=[]
 if extra:
  for lits in Hthrough:
   count=c.total(lits,None,False);efv.extend(count[1:])
  for i in range(84):
   lits=[q(j) for j,f in enumerate(UF) if i in f]
   if typ[i]==0:lits.append(h(i))
   count=c.total(lits,None,False);efo.extend(count[1:])
  ef=efv+efo
 cf=c.total(ef,fcap+1,False) if ef else []
 if stage>=3:
  fvcap=max(3*x[3]+l-36 for x in pf);focap=max(4*x[5]-x[4] for x in pf)
  cfv=c.total(efv,fvcap+1,False) if efv else []
  cfo=c.total(efo,focap+1,False) if efo else []
  # Each N-face of an outer selected quad is repeated by the v-extension.
  wn=[q(j) for j,f in enumerate(UF) for i in f if typ[i]==0]
  cwn=c.total(wn,focap+1,False)
  if stage>=4:
   for count,cap in [(cf,fcap),(cfv,fvcap),(cfo,focap),(cwn,focap)]:
    if cap<len(count):c.add(-count[cap])
 # On Y faces, q-degrees above one consume outside excess as well.
 # The weighted N sum and Y overlap are already included in cfo,
 # but the direct bound propagates through q before h is assigned.
 cx=[];non=[];cbx=[];cyx=[];deg=[]
 for x in range(9):
  covered=sum(not(mask>>i&1) for i,p in enumerate(P) if x in p);non.append(covered)
  cv=c.total([h(i) for i,t in enumerate(T) if x in t],36-l-covered+1)
  if len(cv)>36-l-covered:c.add(-cv[36-l-covered])
  cx.append(cv);deg.append(8-covered)
  # Counts of B blocks through x and Y triples containing x.
  if stage>=3:
   cbx.append(c.total([q(j) for j,u in enumerate(U) if x in u]+[h(i) for i in no if x in T[i]],max(z[3] for z in pf)))
   cyx.append(c.total([h(i) for i in yes if x in T[i]]))
 sel=[]
 for m,a,b,bv,u,z,D in pf:
  s=c.var();sel.append(s);c.eqcount(cn,bv,s);c.eqcount(cy,u,s);c.eqcount(cz,z,s)
  if D-fixed<len(cd):c.add(-s,-cd[D-fixed])
  F=4*b+a-120
  if F<len(cf):c.add(-s,-cf[F])
  if stage>=3:
   fv=3*bv+l-36;fo=F-fv
   if fv<len(cfv):c.add(-s,-cfv[fv])
   if fo<len(cfo):c.add(-s,-cfo[fo])
   if fo<len(cwn):c.add(-s,-cwn[fo])
   # Local E_v=6l+a+bv-84 and E_vx=6d(vx)+l-H_Y(x).
   ev=6*l+a+bv-84
   for x in range(9):
    ly=6*deg[x]+l-ev;uy=6*deg[x]+l-comb(deg[x],2)
    if ly>0:
     if ly>len(cyx[x]):c.add(-s)
     else:c.add(-s,cyx[x][ly-1])
    if uy<len(cyx[x]):c.add(-s,-cyx[x][uy])
    # Among vertices of minimum A-degree, v minimizes F_v, equivalently b_v.
    equal=36-l-non[x]
    guard=[-s] if equal==0 else [-s,-cx[x][equal-1]]
    if bv>0:
     if bv>len(cbx[x]):c.add(*guard)
     else:c.add(*guard,cbx[x][bv-1])
  for x in range(9):
   # Since the other 9 vertices have A-degree >=l, A-degree at x <=3a-9l.
   low=36-non[x]-(3*a-9*l)
   if low>0:
    if low>len(cx[x]):c.add(-s)
    else:c.add(-s,cx[x][low-1])
 c.add(*sel)
 if sym=='all':
  deg=[sum(bool(mask>>j&1) for j,p in enumerate(P) if x in p) for x in range(9)]
  # only permutations respecting degrees; product of within-degree permutations
  cells=[[x for x in range(9) if deg[x]==d] for d in sorted(set(deg))]
  for cellperms in product(*(permutations(cell) for cell in cells)):
   p=list(range(9))
   for cell,cp in zip(cells,cellperms):
    for x,y in zip(cell,cp):p[x]=y
   if p==list(range(9)):continue
   if any(bool(mask>>j&1)!=bool(mask>>PI[tuple(sorted((p[x],p[y])))]&1) for j,(x,y) in enumerate(P)):continue
   c.lexmax(p)
 elif sym=='twins':
  for x,y in P:
   if any(bool(mask>>PI[tuple(sorted((x,z)))]&1)!=bool(mask>>PI[tuple(sorted((y,z)))]&1) for z in range(9) if z not in (x,y)):continue
   p=list(range(9));p[x],p[y]=p[y],p[x];c.lexmax(p)
 return c
