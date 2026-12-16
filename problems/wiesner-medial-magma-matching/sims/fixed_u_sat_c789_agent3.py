#!/usr/bin/env python3
"""Literal fixed-U C>=7 completion with explicit restoration limit."""
import itertools as it,math,sys,hashlib
from rank_sat19 import CNF,A,M,N,R
from fixed_u_sat_d3_agent3 import cases

def encode(s,U,restoration_limit=0):
 c=CNF();assert len(s)==M and all(s[z]>>z&1 for z in range(M))
 assert len(U)==A and all(len(u)==M and sum(u)==M and min(u)>=0 for u in U)
 h=[12-mask.bit_count()for mask in s];p=[sum(u[z]>0 for u in U)for z in range(M)]
 assert 0<=sum(v-w for v,w in zip(p,h))<=1 and all(0<=v-w<=1 for v,w in zip(p,h))
 g=[[h[b]if z==b else (s[b]>>z&1)for z in range(M)]for b in range(M)]
 assert all(sum(u[z]for u in U)==sum(g[b][z]for b in range(M))for z in range(M))
 assert sum(math.comb(v,2)for v in h)==309
 C=sum(min(U[x][z],U[y][z])for x,y in it.combinations(range(A),2)for z in range(M))-309
 assert 7<=C<=12;budget=12-C;dmax_global=6+budget;costs=[]
 caps=[]
 for u in U:
  # Enumerate support supersets obtained by at most one restored coordinate.
  # Coordinate projections are safe hulls; the exact global bound is below.
  mask=sum((v>0)<<z for z,v in enumerate(u));choices=[set()for _ in range(M)]
  masks=[mask]+([mask|1<<z for z in range(M)if not mask>>z&1]if restoration_limit else [])
  for supp in masks:
   lower=[max(v,int(bool(supp>>z&1)))for z,v in enumerate(u)]
   off=[(supp&s[z]&~1&~(1<<z)).bit_count()for z in range(M)]
   for st in range(lower[0],min(6,u[0]+dmax_global)+1 if supp&1 else 1):
    if st+off[0]>9:continue
    lo=[st]+lower[1:];hi=[st];ok=True
    for z in range(1,M):
     q=R-st-off[z]
     if q<0:ok=False;break
     hi.append(min(u[z]+dmax_global,q if q<h[z]else u[z]+dmax_global)if supp>>z&1 else 0)
    if not ok or any(a>b for a,b in zip(lo,hi))or sum(lo)>N or sum(hi)<N:continue
    for z in range(M):
     mn=max(lo[z],N-(sum(hi)-hi[z]));mx=min(hi[z],N-(sum(lo)-lo[z]));choices[z].update(range(mn,mx+1))
  if any(not q for q in choices):c.add();return c
  caps.append([max(q)for q in choices])
 E={}
 for x in range(A):
  for y in range(x,A):
   L=[]
   for z in range(M):
    if caps[x][z]>U[x][z]and caps[y][z]>U[y][z]:E[x,y,z]=E[y,x,z]=c.new();L.append(E[x,y,z])
   c.one(L)
 def e(x,y,z):return E.get((x,y,z),c.F)
 H={}
 for x in range(A):
  for z in range(M):
   dmax=caps[x][z]-U[x][z];Q=c.sum([[e(x,y,z)]for y in range(A)],dmax+1)
   c.add(-c.u(Q,dmax+1));H[x,z]=[c.T]*U[x][z]+Q[:dmax]
  for b in range(M):c.bounded([H[x,0]]+[H[x,z][:g[b][z]]for z in range(1,M)],R)
 c.bounded([[c.u(H[x,z],1)]for x in range(A)for z in range(M)if U[x][z]==0],restoration_limit)
 for x,y in it.combinations(range(A),2):
  Q=c.sum([[c.AND(u,v)for u,v in zip(H[x,z],H[y,z])]for z in range(M)],R+1)
  c.add(c.u(Q,R-budget));c.add(-c.u(Q,R+1));costs.extend([[-c.u(Q,k)]for k in range(R-budget+1,R+1)])
  for z in range(M):
   q=R-sum(min(U[x][j],U[y][j])for j in range(M)if j!=z)
   c.add(-c.u(H[x,z],q+1),-c.u(H[y,z],q+1));c.add(-c.u(H[x,z],q),-c.u(H[y,z],q),e(x,y,z))
 GT={}
 def gt(x,y,z):
  key=(x,y,z)
  if key not in GT:GT[key]=c.any([c.AND(u,-c.u(H[y,z],k))for k,u in enumerate(H[x,z],1)])
  return GT[key]
 for u in sorted(set(U)):
  rows=[x for x in range(A)if U[x]==u]
  for x,y in zip(rows,rows[1:]):
   pre=c.T
   for z in range(M):c.add(-pre,-gt(y,x,z));pre=c.AND(pre,c.AND(-gt(x,y,z),-gt(y,x,z)))
 P={}
 for z in range(M):
  # The exact mixed rank penalty is the sum of inverted pair differences.
  for x,y in it.combinations(range(A),2):
   delta=U[x][z]-U[y][z]
   if delta:costs.append([gt(y,x,z)if delta>0 else -gt(y,x,z)]*abs(delta))
  for x in range(A):
   L=c.sum([[gt(y,x,z)if y>x else -gt(x,y,z)]for y in range(A)if y!=x],A-1)
   for r in range(A):
    P[x,z,r]=c.AND(c.u(L,r),-c.u(L,r+1))
    
    # Mandatory base degrees and possible zero-cost slots, exact through transport below.
    mind=[5,3,2,2,1,0,0,0,0,0,0][r];maxd=[6,5,3,3,2,1,0,0,0,0,0][r]
    c.add(-P[x,z,r],c.u(H[x,z],U[x][z]+max(0,mind-budget)));c.add(-P[x,z,r],-c.u(H[x,z],U[x][z]+maxd+budget+1))
  for r in range(A):c.one([P[x,z,r]for x in range(A)])
  F={}
  for r in range(A):
   for t in range(r,A):
    w=r-1 if r==t else r+t-5
    v=c.T if w < -budget else c.F if w>budget else c.new();F[r,t]=F[t,r]=v
    if w and abs(w)<=budget:costs.append([v if w>0 else -v]*abs(w))
  T={}
  for x in range(A):
   for t in range(A):
    v=c.new();T[x,t]=v
    for r in range(A):
     pr=P[x,z,r];q=F[r,t];c.add(-pr,-q,v);c.add(-pr,q,-v)
  for x in range(A):
   for y in range(x,A):
    v=e(x,y,z)
    for t in range(A):
     pr=P[y,z,t];q=T[x,t];c.add(-pr,-q,v);c.add(-pr,q,-v)
 c.bounded(costs,budget)
 return c

if __name__=='__main__':
 path,i,out,*extra=sys.argv[1:];idx,s,U=list(cases(path))[int(i)];c=encode(s,U,int(extra[0])if extra else 0);c.write(out);print(idx,c.n,len(c.clauses),hashlib.sha256(open(out,'rb').read()).hexdigest(),flush=True)
