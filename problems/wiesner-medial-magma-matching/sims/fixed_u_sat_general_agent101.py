#!/usr/bin/env python3
"""General fixed-mixed C=2 CNF for one, two or three default rows.
No external Python dependencies.  Usage: python fixed_u_sat.py residual.txt case-index out.cnf
case-index is zero-based.  All constraints are necessary for a literal table.
"""
import itertools as it,math,sys,hashlib
from rank_sat19 import CNF,A,M,N,R

def cases(path):
 for line in open(path):
  v=list(map(int,line.split()));assert len(v)==97
  yield v[0],tuple(v[1:9]),[tuple(v[j:j+8]) for j in range(9,97,8)]

def encode(s,U):
 c=CNF(); assert len(s)==M and all(s[b]>>b&1 for b in range(M))
 assert len(U)==A and all(len(u)==M and sum(u)==M and min(u)>=0 for u in U)
 defaults=sum(u==(1,)*M for u in U);assert 1<=defaults<=3
 assert sum(min(max(0,U[x][z]-1),max(0,U[y][z]-1))for z in range(M)for x,y in it.combinations(range(A),2))==2
 h=[12-mask.bit_count() for mask in s]
 assert all(sum(u[z]>0 for u in U)==h[z] for z in range(M)) # no rescue
 g=[[h[b] if z==b else (s[b]>>z&1) for z in range(M)]for b in range(M)]
 assert all(sum(u[z] for u in U)==sum(g[b][z] for b in range(M))for z in range(M))
 S0=R*math.comb(A,2)-174-sum(math.comb(k,2)for row in g for k in row);assert S0==12
 # Exact per-row B-compatible degree projection, allowing at most two restorations.
 # This also independently derives the five-star cap in the four D1 families.
 caps=[];allowed=[]
 for x,u in enumerate(U):
  um=sum((v>0)<<z for z,v in enumerate(u));choices=[set()for _ in range(M)]
  for mask in range(1<<M):
   if mask&um!=um or (mask^um).bit_count()>2:continue
   off=[(mask&s[z]&~1&~(1<<z)).bit_count()for z in range(M)]
   for st in range(max(u[0],int(bool(mask&1))),min(6,R-off[0])+1 if mask&1 else 1):
    lo=[st]+[max(u[z],int(bool(mask>>z&1)))for z in range(1,M)]
    hi=[st];ok=True
    for z in range(1,M):
     q=R-st-off[z]
     if q<0:ok=False
     hi.append(min(u[z]+A,q if q<h[z] else u[z]+A)if mask>>z&1 else 0)
    if not ok or any(a>b for a,b in zip(lo,hi)) or sum(lo)>N or sum(hi)<N:continue
    for z in range(M):
     mn=max(lo[z],N-(sum(hi)-hi[z]));mx=min(hi[z],N-(sum(lo)-lo[z]))
     choices[z].update(range(mn,mx+1))
  if any(not q for q in choices):c.add();return c
  cap=[max(q)for q in choices];caps.append(cap);allowed.append(choices)
 # Actual physical symmetric AA cells, loops count once in a row.
 E={}
 for x in range(A):
  for y in range(x,A):
   L=[]
   for z in range(M):
    if caps[x][z]>U[x][z] and caps[y][z]>U[y][z]:E[x,y,z]=E[y,x,z]=c.new();L.append(E[x,y,z])
   c.one(L)
 H={}
 for x in range(A):
  for z in range(M):
   dmax=caps[x][z]-U[x][z]; Q=c.sum([[E.get((x,y,z),c.F)]for y in range(A)],dmax+1)
   c.add(-c.u(Q,dmax+1));H[x,z]=[c.T]*U[x][z]+Q[:dmax]
   for q in range(U[x][z],caps[x][z]+1):
    if q not in allowed[x][z]:c.add(-c.u(H[x,z],q),c.u(H[x,z],q+1))
  for b in range(M):
   # B0 contributes H0, and H0 is not capped by g[b][0].
   L=[H[x,0]]+[H[x,z][:g[b][z]]for z in range(1,M)]
   c.bounded(L,R)
 # Established global bound on mixed-zero restorations (not required if omitted).
 c.bounded([[c.u(H[x,z],1)]for x in range(A)for z in range(M)if not U[x][z]],2)
 # Pair-overlap exact, including total deficit from 9.  Mixed overlaps are positive.
 deficits=[]
 for x,y in it.combinations(range(A),2):
  Q=c.sum([[c.AND(u,v)for u,v in zip(H[x,z],H[y,z])]for z in range(M)],R+1)
  c.add(-c.u(Q,R+1));deficits.append([-c.u(Q,k) for k in range(R,0,-1)])
  if U[x]==U[y]==(1,)*M:c.add(c.u(Q,R)) # physical default edge forces equality
  # Pair saturation forces the physical edge into the saturating colour.
  for z in range(M):
   q=R-sum(min(U[x][j],U[y][j])for j in range(M)if j!=z)
   c.add(-c.u(H[x,z],q+1),-c.u(H[y,z],q+1))
   c.add(-c.u(H[x,z],q),-c.u(H[y,z],q),E.get((x,y,z),c.F))
 c.bounded(deficits,S0-2)
 # Exact ranks: strictly descending H, tie by fixed physical row index.
 GT={}
 def gt(x,y,z):
  key=(x,y,z)
  if key not in GT:GT[key]=c.any([c.AND(u,-c.u(H[y,z],k))for k,u in enumerate(H[x,z],1)])
  return GT[key]
 P={};Rank={}
 for z in range(M):
  for x in range(A):
   L=c.sum([[gt(y,x,z) if y>x else -gt(x,y,z)] for y in range(A)if y!=x],A-1)
   Rank[x,z]=L
   for r in range(A):P[x,z,r]=c.AND(c.u(L,r),-c.u(L,r+1))
  # Redundant permutation clauses, and order-statistic caps proved by k-row overlap counting.
  for r in range(A):c.one([P[x,z,r] for x in range(A)])
  for k in range(2,A+1):
   den=math.comb(k,2);b=sum(math.comb(max(0,k-(A-h[j])),2)for j in range(M)if j!=z);q=R-(b+den-1)//den
   for x in range(A):c.add(-c.u(Rank[x,z],k-1),-c.u(H[x,z],q+1))
 # Rank graph and exact physical transport.  Each color contributes nonnegative regret.
 costgroups=[];diags=[];offedges=[]
 for z in range(M):
  F={};groups=[]
  for r in range(A):
   for t in range(r,A):
    v=c.new();F[r,t]=F[t,r]=v;w=r-1 if r==t else r+t-5
    (diags if r==t else offedges).append([v])
    if w:groups.append([v if w>0 else -v]*abs(w))
  for x in range(A):
   L=Rank[x,z];u=U[x][z]
   if u:
    groups.append(L[h[z]:]) # max(0,r-h_z)
    groups.extend([L]*(u-1)) # additional mixed multiplicities times r
   else:groups.append([-c.u(L,j)for j in range(h[z],0,-1)]) # max(0,h_z-r)
  # factor the transport through physical x, rank t.  Include diagonal in same channel.
  T={}
  for x in range(A):
   for t in range(A):
    v=c.new();T[x,t]=v
    for r in range(A):
     p=P[x,z,r];q=F[r,t];c.add(-p,-q,v);c.add(-p,q,-v)
  for x in range(A):
   for y in range(x,A):
    v=E.get((x,y,z),c.F)
    for t in range(A):
     p=P[y,z,t];q=T[x,t];c.add(-p,-q,v);c.add(-p,q,-v)
  Q=c.sum(groups,S0+1);c.add(-c.u(Q,S0+1));costgroups.append(Q[:S0])
  # If all star caps <=5 and the sole mixed star layer is one extra unit,
  # rank-zero either omits >=2 negative root slots, or omits >=1 and
  # places the extra layer elsewhere (>=1 rank unit). If restored at rank
  # zero, the heavy-support omission alone costs h_0>=7.
  if z==0 and all(cap[0]<=5 for cap in caps) and sum(max(0,u[0]-1)for u in U)==1 and h[0]>=7:
   c.add(c.u(Q,2))
 # Exact rank identity: sum regret + mixed rank cost + deficit =12.
 c.exactly(diags,A);c.exactly(offedges,math.comb(A,2))
 c.exactly(costgroups+deficits,S0)
 return c

if __name__=='__main__':
 path,i,out=sys.argv[1:];_,s,U=list(cases(path))[int(i)];c=encode(s,U);c.write(out);print(c.n,len(c.clauses),hashlib.sha256(open(out,'rb').read()).hexdigest(),flush=True)
