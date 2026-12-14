#!/usr/bin/env python3
"""Fixed mixed histogram completion: exact Boolean AA, full row overlaps, rank budget.
Three-default symmetry and rank-free default structural clauses added by Agent 3.
Input line: support index, 8 support masks, 88 row-major mixed multiplicities.
"""
import itertools as it,math,sys,hashlib
from rank_sat19 import CNF,A,M,N,R

def encode(s,U,mode='rank'):
 c=CNF(); assert len(s)==M and all(s[b]>>b&1 for b in range(M))
 assert len(U)==A and all(len(u)==M and sum(u)==M and min(u)>=0 for u in U)
 defaults=[x for x,u in enumerate(U) if u==(1,)*M];assert 1<=len(defaults)<=3
 h=[12-mask.bit_count() for mask in s]
 assert all(sum(u[z]>0 for u in U)==h[z] for z in range(M))
 g=[[h[b] if z==b else (s[b]>>z&1) for z in range(M)]for b in range(M)]
 assert all(sum(u[z] for u in U)==sum(g[b][z] for b in range(M))for z in range(M))
 assert sum(math.comb(v,2) for v in h)==309
 assert sum(min(U[x][z],U[y][z])for x,y in it.combinations(range(A),2)for z in range(M))==311
 caps=[];allowed=[]
 for x,u in enumerate(U):
  um=sum((v>0)<<z for z,v in enumerate(u));choices=[set()for _ in range(M)]
  for mask in range(1<<M):
   if mask&um!=um or (mask^um).bit_count()>2:continue
   off=[(mask&s[z]&~1&~(1<<z)).bit_count()for z in range(M)]
   for st in range(0,7):
    if st<u[0] or bool(st)!=bool(mask&1) or st+off[0]>9:continue
    lo=[st]+[max(u[z],int(bool(mask>>z&1)))for z in range(1,M)];hi=[st];ok=True
    for z in range(1,M):
     q=R-st-off[z]
     if q<0:ok=False
     hi.append(min(u[z]+A,q if q<h[z] else u[z]+A)if mask>>z&1 else 0)
    if not ok or any(a>b for a,b in zip(lo,hi)) or sum(lo)>N or sum(hi)<N:continue
    for z in range(M):
     mn=max(lo[z],N-(sum(hi)-hi[z]));mx=min(hi[z],N-(sum(lo)-lo[z]));choices[z].update(range(mn,mx+1))
  if any(not q for q in choices):c.add();return c
  caps.append([max(q)for q in choices]);allowed.append(choices)
 E={}
 for x in range(A):
  for y in range(x,A):
   L=[]
   for z in range(M):
    if caps[x][z]>U[x][z] and caps[y][z]>U[y][z]:E[x,y,z]=E[y,x,z]=c.new();L.append(E[x,y,z])
   c.one(L)
 def e(x,y,z):return E.get((x,y,z),c.F)
 H={}
 for x in range(A):
  for z in range(M):
   dmax=caps[x][z]-U[x][z];Q=c.sum([[e(x,y,z)]for y in range(A)],dmax+1)
   c.add(-c.u(Q,dmax+1));H[x,z]=[c.T]*U[x][z]+Q[:dmax]
   for q in range(U[x][z],caps[x][z]+1):
    if q not in allowed[x][z]:c.add(-c.u(H[x,z],q),c.u(H[x,z],q+1))
  for b in range(M):c.bounded([H[x,0]]+[H[x,z][:g[b][z]]for z in range(1,M)],R)
 c.bounded([[c.u(H[x,z],1)]for x in range(A)for z in range(M)if not U[x][z]],2)
 deficits=[]
 for x,y in it.combinations(range(A),2):
  Q=c.sum([[c.AND(u,v)for u,v in zip(H[x,z],H[y,z])]for z in range(M)],R+1)
  c.add(-c.u(Q,R+1));deficits.append([-c.u(Q,k) for k in range(R,0,-1)])
  if x in defaults and y in defaults:c.add(c.u(Q,R))
  for z in range(M):
   q=R-sum(min(U[x][j],U[y][j])for j in range(M)if j!=z)
   c.add(-c.u(H[x,z],q+1),-c.u(H[y,z],q+1))
   c.add(-c.u(H[x,z],q),-c.u(H[y,z],q),e(x,y,z))
 c.bounded(deficits,10)
 # Default geometry: three positive degrees would force all three mutual edges,
 # hence each default's degree >=2, contradicting pair minimum <=1.
 for z in range(M):
  for x,y,w in it.combinations(defaults,3):c.add(*[-c.u(H[t,z],2)for t in (x,y,w)])
  for x,y in it.combinations(defaults,2):
   c.add(-c.u(H[x,z],3),-c.u(H[y,z],3))
   # If x,y both positive, their mutual edge consumes the entire smaller degree.
   c.add(-c.u(H[x,z],2),-c.u(H[y,z],2),e(x,y,z))
   for w in range(A):
    if w!=y:c.add(-e(x,y,z),-e(x,w,z),-c.u(H[y,z],3))
    if w!=x:c.add(-e(x,y,z),-e(y,w,z),-c.u(H[x,z],3))
 # Lex symmetry among equal mixed rows; simultaneous physical row/column swaps.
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
 if mode=='plain':return c
 P={};Rank={}
 for z in range(M):
  for x in range(A):
   L=c.sum([[gt(y,x,z) if y>x else -gt(x,y,z)] for y in range(A)if y!=x],A-1)
   Rank[x,z]=L
   for r in range(A):P[x,z,r]=c.AND(c.u(L,r),-c.u(L,r+1))
  for r in range(A):c.one([P[x,z,r] for x in range(A)])
  for k in range(2,A+1):
   den=math.comb(k,2);b=sum(math.comb(max(0,k-(A-h[j])),2)for j in range(M)if j!=z);q=R-(b+den-1)//den
   for x in range(A):c.add(-c.u(Rank[x,z],k-1),-c.u(H[x,z],q+1))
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
   if u:groups.append(L[h[z]:]);groups.extend([L]*(u-1))
   else:groups.append([-c.u(L,j)for j in range(h[z],0,-1)])
  T={}
  for x in range(A):
   for t in range(A):
    v=c.new();T[x,t]=v
    for r in range(A):
     p=P[x,z,r];q=F[r,t];c.add(-p,-q,v);c.add(-p,q,-v)
  for x in range(A):
   for y in range(x,A):
    v=e(x,y,z)
    for t in range(A):
     p=P[y,z,t];q=T[x,t];c.add(-p,-q,v);c.add(-p,q,-v)
  Q=c.sum(groups,13);c.add(-c.u(Q,13));costgroups.append(Q[:12])
  # The star cap gives an unconditional extra reserve when the rank-zero
  # mixed value is large. The stronger inherited cap-five special case is safe.
  if z==0 and all(cap[0]<=5 for cap in caps) and sum(max(0,u[0]-1)for u in U)==1 and h[0]>=7:c.add(c.u(Q,2))
 c.exactly(diags,A);c.exactly(offedges,math.comb(A,2));c.exactly(costgroups+deficits,12)
 return c

def cases(path):
 for line in open(path):
  v=list(map(int,line.split()));assert len(v)==97
  yield v[0],tuple(v[1:9]),[tuple(v[j:j+8])for j in range(9,97,8)]
if __name__=='__main__':
 path,i,out=sys.argv[1:4];idx,s,U=list(cases(path))[int(i)];c=encode(s,U,sys.argv[4]if len(sys.argv)>4 else 'rank');c.write(out);print(idx,c.n,len(c.clauses),hashlib.sha256(open(out,'rb').read()).hexdigest(),flush=True)
