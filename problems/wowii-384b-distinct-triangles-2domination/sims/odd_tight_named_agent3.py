"""Exact local relaxation for the two-tight balanced unmarked core.
Every branch fixes the neighborhoods of the triangle-2 and triangle-3 tight
vertices. Distinguished vertices are individual slots; remaining ordinary
vertices are represented by two types. All certificates are integer-only.
"""
from itertools import product, combinations, permutations
from math import comb,lcm
from functools import lru_cache
import json,gzip,sys
C=lambda a,b:comb(a,b) if 0<=b<=a else 0

# Vertex: (side, class, index), side 0=A,1=B,2=marked. Class 0=tight2,
# 1=tight3, 2=heavy,3=ordinary,4=fixed. In fixed path, index 1 is centre.
def branches(h,m,typ,prof):
 q=(h+1)//2-m;a,b,s,t=prof
 assert a+b==2 and (m,typ) in ((1,'loop'),(2,'path'))
 for side3 in (0,1) if a==b else (0 if a==2 else 1,):
  side2=0 if a==2 else 1 if b==2 else 1-side3
  tight2=(side2,0,0);tight3=(side3,1,0)
  H=[(d,2,i) for d,n in enumerate((s,t)) for i in range(n)]
  ordinary=[[(d,3,i) for i in range(q-(a,b)[d]-(s,t)[d])] for d in (0,1)]
  F=[(2,4,i) for i in range(1 if typ=='loop' else 3)]
  fixed=[tight2,tight3]+H+F
  def choices(v,used):
   d=v[0];o=1-d
   def avail(side,nn):
    old=[u for u in ordinary[side] if u in used]
    new=[u for u in ordinary[side] if u not in used][:nn]
    return [u for u in H if u[0]==side]+old+new
   for u in avail(d,1):
    for xy in combinations(avail(o,2),2):
     # Only an initial prefix of as-yet unnamed ordinary vertices.
     new=sorted(x for x in xy if x[1]==3 and x not in used)
     if new!=[x for x in ordinary[o] if x not in used][:len(new)]:continue
     yield (u,*xy)
  seen=set()
  for n3 in choices(tight3,set()):
   for n2 in choices(tight2,set(n3)):
    if any(not any(v in ns and tt[0]!=v[0] for tt,ns in ((tight2,n2),(tight3,n3))) for v in H):continue
    for missing in range(3):
     for chord in (0,1) if typ=='path' else (0,):
      S=sorted(set(fixed+list(n3)+list(n2)))
      # An anonymous type is the aggregate of unused ordinary vertices.
      N=S+[(0,3,-1),(1,3,-1)];n=len(N);idx={v:i for i,v in enumerate(N)}
      mult=[1]*len(S)+[sum(v not in S for v in ordinary[d]) for d in (0,1)]
      E=[[-1]*n for _ in N];ok=True
      def put(x,y,b):
       nonlocal ok
       i,j=idx[x],idx[y]
       if i==j:raise ValueError((x,y))
       if E[i][j] not in (-1,b):ok=False
       E[i][j]=E[j][i]=b
      for v,ns in ((tight2,n2),(tight3,n3)):
       for u in N:
        if u!=v:put(v,u,int(u in ns))
      for j,(u,v) in enumerate(combinations(n3,2)):put(u,v,1)
      for j,(u,v) in enumerate(combinations(n2,2)):put(u,v,int(j!=missing))
      if typ=='path':
       put(F[0],F[1],1);put(F[1],F[2],1);put(F[0],F[2],chord)
      # Any forced own-side/marked neighbor exhausts ordinary's budget.
      for i,v in enumerate(S):
       if v[1]!=3:continue
       own=[j for j,u in enumerate(N) if j!=i and u[0] in (v[0],2)]
       have=[j for j in own if E[i][j]==1]
       if len(have)>1:ok=False;break
       if have:
        for j in own:
         if j!=have[0]:put(v,N[j],0)
      if not ok:continue
      # Canonicalize distinguished vertices within their equal-type blocks.
      groups=[]
      for v in S:
       tag=v[:2] if v[0]!=2 else v # keep F fixed
       if not groups or groups[-1][0]!=tag:groups.append((tag,[]))
       groups[-1][1].append(idx[v])
      best=None;perm0=None
      for gs in product(*(permutations(g) for _,g in groups)):
       perm=tuple(x for g in gs for x in g)+(n-2,n-1)
       key=tuple(E[perm[i]][perm[j]] for i in range(n) for j in range(i+1,n))
       if best is None or key<best:best=key;perm0=perm
      key=(tuple(v[:2] if v[0]!=2 else v for v in S),tuple(mult[-2:]),best)
      if key in seen:continue
      seen.add(key)
      E=tuple(tuple(E[i][j] for j in perm0) for i in perm0)
      N=tuple(N[i] for i in perm0);mult=tuple(mult[i] for i in perm0)
      yield N,mult,E

# True for a same-side or marked edge (not a cross-W edge).
def budget_edge(v,u):return v[0]<2 and (u[0]==v[0] or u[0]==2)

def local_options(h,m,typ,branch):
 N,M,E=branch;n=len(N);out=[]
 for k,(v,mul) in enumerate(zip(N,M)):
  if not mul:out.append([]);continue
  ranges=[]
  for j,u in enumerate(N):
   z=M[j]-int(j==k)
   if z<0:raise ValueError((k,j,M))
   if z==0:ranges.append((0,));continue
   if E[k][j]==0:ranges.append((0,))
   elif E[k][j]==1:ranges.append((z,))
   else:ranges.append(range(z+1))
  tabs=[]
  for nn in product(*ranges):
   d=sum(nn)
   if v[0]<2:
    i=sum(nn[j] for j,u in enumerate(N) if u[0]==v[0]);c=sum(nn[j] for j,u in enumerate(N) if u[0]==1-v[0]);e=d-i-c
    if d<3 or c<=i or c+e<2:continue
    kind=0 if c+e==2 else 2 if i+e>=2 else 3
    if kind!=(0 if v[1] in (0,1) else v[1]):continue
   else:
    if d<2:continue
   # Count all possible triangle-edges between neighbours except budget edges
   # incident with an ordinary vertex. Forced such edges are counted exactly;
   # remaining ordinary budgets are accounted for separately by side.
   cap=0
   for j,u in enumerate(N):
    if not nn[j]:continue
    for l in range(j,n):
     if not nn[l] or E[j][l]==0:continue
     w=N[l];count=C(nn[j],2) if j==l else nn[j]*nn[l]
     if not count:continue
     ob=(u[1]==3 and budget_edge(u,w)) or (w[1]==3 and budget_edge(w,u))
     if not ob or E[j][l]==1:cap+=count
   for side in (0,1):
    eligible=0;ineligible=0
    for j,u in enumerate(N):
     if u[:2]!=(side,3) or not nn[j]:continue
     # Adjacent centre uses its budget if it is in same side or marked.
     if budget_edge(u,v):continue
     if any(E[j][l]==1 and budget_edge(u,w) for l,w in enumerate(N)):continue
     # Available budget: can connect to a heavy of its side or a marked vertex.
     can=any(nn[l] and E[j][l]!=0 and ((w[0]==side and w[1]==2) or w[0]==2) for l,w in enumerate(N))
     if can:eligible+=nn[j]
     else:ineligible+=nn[j]
    cap+=eligible+ineligible//2
   if v[0]==2:cap+=2 if typ=='path' and v[2]==1 else 1
   cap=min(cap,C(d,2)+(2 if v[0]==2 and typ=='path' and v[2]==1 else int(v[0]==2)),h+1)
   if v[1] in (0,1):
    label=v[1]+2
    if cap<label:continue
    cap=label
   elif cap<4:continue
   tabs.append((nn,cap))
  out.append(tabs)
 return out

# Two kinds of sampling family: ('U',x,y,z) uniform side samples, or
# ('S',mask,x,y,z) selected distinguished W vertices plus uniform anonymous
# samples. z=1 additionally selects the shared path triple.
def samples(h,m,typ,branch,extreme=1):
 N,M,E=branch;n=len(N);q=(h+1)//2-m;na,nb=M[-2:]
 named=[j for j in range(n-2) if N[j][0]<2];namedmask=sum(1<<j for j in named)
 for z in range(1+int(typ=='path')):
  for x in range(q+1):
   for y in range(q+1):
    if x+y+z>q:yield ('U',x,y,z)
  for mask0 in range(1<<len(named)):
   mask=sum(1<<j for l,j in enumerate(named) if mask0>>l&1);nsel=mask0.bit_count()
   for x in range(na+1):
    for y in range(nb+1):
     size=nsel+x+y+z
     if not q<size<=q+2:continue
     # extreme=1: full (or almost full) ordinary side, nearly empty other
     if extreme==1 and not ((x>=na-1 and y<=1) or (y>=nb-1 and x<=1)):continue
     if extreme==0 and not ((x==na and y==0) or (y==nb and x==0)):continue
     yield ('S',mask,x,y,z)

def denominator(h,m,branch,sample):
 q=(h+1)//2-m;N,M,E=branch
 if sample[0]=='U':_,x,y,z=sample;return C(q,x)*C(q,y)*(x+y+z-q)
 _,mask,x,y,z=sample;return C(M[-2],x)*C(M[-1],y)*(mask.bit_count()+x+y+z-q)

def failure(h,m,typ,branch,k,nn,sample):
 N,M,E=branch;v=N[k];q=(h+1)//2-m
 if sample[0]=='U':
  _,x,y,z=sample
  A=q;B=q;aa=sum(nn[j] for j,u in enumerate(N) if u[0]==0);bb=sum(nn[j] for j,u in enumerate(N) if u[0]==1)
  if v[0]==0:A-=1;x-=1
  if v[0]==1:B-=1;y-=1
  fixed=sum(nn[j] for j,u in enumerate(N) if u[0]==2)*(1-z)
 else:
  _,mask,x,y,z=sample;A,B=M[-2:];aa,bb=nn[-2:]
  if k==len(N)-2:A-=1;x-=1
  elif k==len(N)-1:B-=1;y-=1
  elif v[0]<2 and not mask>>k&1:return 0
  fixed=sum(nn[j] for j,u in enumerate(N[:-2]) if (u[0]<2 and not mask>>j&1) or (u[0]==2 and not z))
 if v[0]==2:
  if typ!='path' or not z or v[2]==1:return 0
  demand=1
 else:demand=2
 if fixed>=demand:return 0
 B0=C(A-aa,x-aa)*C(B-bb,y-bb)
 if demand-fixed==2:B0+=aa*C(A-aa,x-aa+1)*C(B-bb,y-bb)+bb*C(A-aa,x-aa)*C(B-bb,y-bb+1)
 return B0

def balance_pairs(branch):
 N,M,E=branch
 return [(i,j) for i in range(len(N)) for j in range(i+1,len(N)) if M[i] and M[j] and E[i][j]<0]

def deltas(k,nn,pairs):return [nn[j] if k==i else -nn[i] if k==j else 0 for i,j in pairs]

def hungarian_min(a):
 n=len(a);u=[0]*(n+1);v=[0]*(n+1);p=[0]*(n+1);way=[0]*(n+1)
 for i in range(1,n+1):
  p[0]=i;j0=0;minv=[None]*(n+1);used=[False]*(n+1)
  while True:
   used[j0]=True;i0=p[j0];delta=None;j1=0
   for j in range(1,n+1):
    if used[j]:continue
    cur=a[i0-1][j-1]-u[i0]-v[j]
    if minv[j] is None or cur<minv[j]:minv[j]=cur;way[j]=j0
    if delta is None or minv[j]<delta:delta=minv[j];j1=j
   for j in range(n+1):
    if used[j]:u[p[j]]+=delta;v[j]-=delta
    elif minv[j] is not None:minv[j]-=delta
   j0=j1
   if p[j0]==0:break
  while j0:
   j1=way[j0];p[j0]=p[j1];j0=j1
 assert sorted(p[1:])==list(range(1,n+1))
 value=sum(a[p[j]-1][j-1] for j in range(1,n+1))
 assert value==sum(u[1:])+sum(v[1:])
 assert all(u[i+1]+v[j+1]<=a[i][j] for i in range(n) for j in range(n))
 return value

def structural(h,branch,tabs):
 N,M,E=branch
 caps=sorted(max((cap for nn,cap in tab),default=0) for m,tab in zip(M,tabs) for _ in range(m))
 return any(c<r for c,r in zip(caps,range(2,h+2)))

def verify(h,m,typ,branch,tabs,cert):
 if structural(h,branch,tabs):return None
 assert cert is not None
 sam,beta=cert;pairs=balance_pairs(branch)
 assert len(beta)==len(pairs) and all(type(b)==int for b in beta)
 seen=set();den=[]
 for row,weight in sam:
  assert type(weight)==int and weight>0
  row=tuple(row);assert row not in seen;seen.add(row)
  if row[0]=='U':
   _,x,y,z=row;q=(h+1)//2-m;assert 0<=x<=q and 0<=y<=q and x+y+z>q
  else:
   _,mask,x,y,z=row;N,M,E=branch;q=(h+1)//2-m
   assert row[0]=='S' and mask>=0 and not mask&~sum(1<<j for j,u in enumerate(N[:-2]) if u[0]<2)
   assert 0<=x<=M[-2] and 0<=y<=M[-1] and mask.bit_count()+x+y+z>q
  assert 0<=z<=int(typ=='path')
  den.append(denominator(h,m,branch,row))
 assert sam and min(den)>0
 L=lcm(*den);target=L*sum(weight for row,weight in sam);mat=[]
 for k,(v,mu,tab) in enumerate(zip(branch[0],branch[1],tabs)):
  if not mu:continue
  sc=[]
  for nn,cap in tab:
   val=sum(weight*(L//d)*failure(h,m,typ,branch,k,nn,row) for (row,weight),d in zip(sam,den))
   val+=L*sum(a*b for a,b in zip(beta,deltas(k,nn,pairs)))
   sc.append((cap,val))
  row=[max((val for cap,val in sc if cap>=r),default=None) for r in range(2,h+2)]
  mat.extend([row]*mu)
 B=max(abs(v) for row in mat for v in row if v is not None)
 cost=[[2*h*B+1 if v is None else -v for v in row] for row in mat]
 bound=-hungarian_min(cost)
 assert bound<target,(h,m,typ,bound,target)
 from fractions import Fraction
 return Fraction(bound,target)

def residual_cases(prior):
 seen={(h,m,t,tuple(p)) for h,m,t,p,*_ in prior}
 cases=[]
 for h in range(13,24,2):
  for m,t in ((1,'loop'),(2,'path')):
   q=(h+1)//2-m
   for a in range(3):
    for b in range(3-a):
     for s in range(min(q-a,2*b)+1):
      for u in range(min(q-b,2*a)+1):
       p=(a,b,s,u)
       if (a,s)>=(b,u) and (h,m,t,p) not in seen:cases.append((h,m,t,p))
 return cases

if __name__=='__main__':
 from pathlib import Path
 from collections import Counter
 from fractions import Fraction
 root=Path(__file__).parent
 prior=json.load(gzip.open(sys.argv[1] if len(sys.argv)>1 else root/'odd-wcut-certs.json.gz'))
 certs=json.load(gzip.open(sys.argv[2] if len(sys.argv)>2 else root/'named-certs.json.gz'))
 records={}
 for c,j,status,cert in certs:
  c=tuple(c[:3])+(tuple(c[3]),);key=(c,j)
  assert key not in records and status in ('cap','cert')
  records[key]=(status,cert)
 counts=Counter();nopts=0;worst=None;cases=residual_cases(prior)
 assert len(cases)==21 and all(c[3][0]+c[3][1]==2 for c in cases)
 for c in cases:
  cnt=Counter()
  for j,br in enumerate(branches(*c)):
   status,cert=records.pop((c,j));tabs=local_options(*c[:3],br);nopts+=sum(map(len,tabs))
   rat=verify(*c[:3],br,tabs,cert)
   assert (rat is None)==(status=='cap')
   if rat is not None:worst=rat if worst is None else max(worst,rat)
   cnt[status]+=1;counts[status]+=1
  print(*c,'cap',cnt['cap'],'cert',cnt['cert'],'PASS')
 assert not records and counts=={'cap':196,'cert':162}
 print('PASS',len(cases),'profiles;',sum(counts.values()),'branches;',counts['cap'],'cap exclusions;',counts['cert'],'integer certificates;',nopts,'options; worst',worst)
