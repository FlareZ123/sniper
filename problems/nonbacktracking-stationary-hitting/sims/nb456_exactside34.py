"""Exact leverage-vector convex hull for four-vertex minimal two-cut sides."""
from nb456_highcuts34 import *
from itertools import product

def inverse(M):
 n=len(M);A=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
 for j in range(n):
  p=next(i for i in range(j,n) if A[i][j]);A[j],A[p]=A[p],A[j];v=A[j][j];A[j]=[x/v for x in A[j]]
  for i in range(n):
   if i!=j:
    v=A[i][j]
    if v:A[i]=[x-v*y for x,y in zip(A[i],A[j])]
 return [row[n:] for row in A]

def side_configs(q,types):
 for missing in (False,True):
  edges=[(u,v) for u in range(4) for v in range(u+1,4) if not(missing and (u,v)==(0,1))]
  p=[3 if missing or u>=2 else 4 for u in range(4)]
  for d in product(*(range(max(4,pp),7) for pp in p)):
   if d[0]>d[1] or d[2]>d[3]:continue
   ti=[types.index((dd,pp)) for dd,pp in zip(d,p)]
   v={};m={};w={};z={}
   for i in ti:v[i]=v.get(i,0)+1
   for c in (F(3,2*(q-3)),F(1)):
    L=[[F(0)]*4 for _ in range(4)];rr=[]
    for a,b in edges:
     R=1-F(1,d[a])-F(1,d[b]);rr.append(R);C=1/R
     L[a][a]+=C;L[b][b]+=C;L[a][b]-=C;L[b][a]-=C
    L[0][0]+=c;L[1][1]+=c;L[0][1]-=c;L[1][0]-=c
    G=[r+[F(0)] for r in inverse([r[:3] for r in L[:3]])]+[[F(0)]*4]
    m={};w={};z={}
    for (a,b),R in zip(edges,rr):
     k=tuple(sorted((ti[a],ti[b])));x=(G[a][a]+G[b][b]-2*G[a][b])/R
     assert 0<x<1
     m[k]=m.get(k,0)+1;w[k]=w.get(k,F(0))+x;z[k]=z.get(k,F(0))+x*x
    yield v,m,w,z

def exactside_data(q,sizes):
 data=high_data(q,'two',3,sizes=sizes);keys,EQ,UB,obj=data;keys=list(keys);EQ=list(EQ);UB=list(UB);obj=list(obj)
 types=[(d,p) for d in range(4,7) for p in range(3,d+1)];n=len(types);pairs=list(combinations_with_replacement(range(n),2))
 cfg=list(side_configs(q,types));exact=[l for l,s in enumerate(sizes) if s==4];assert exact
 keys += [('theta',l,j) for l in exact for j in range(len(cfg))];obj += [F(0)]*(len(keys)-len(obj));ids={v:i for i,v in enumerate(keys)}
 def vec(a):
  z={}
  for key,v in a:
   i=ids[key];z[i]=z.get(i,F(0))+F(v)
  return {i:v for i,v in z.items() if v}
 def eq(a,b=0):EQ.append((vec(a),F(b)))
 def ub(a,b=0):UB.append((vec(a),F(b)))
 for l in exact:
  eq([(('theta',l,j),1) for j in range(len(cfg))],F(1,q))
  for i in range(n):eq([(('V',l,i),-1)]+[(('theta',l,j),v.get(i,0)) for j,(v,m,w,z) in enumerate(cfg)])
  for a,b in pairs:
   eq([(('M',l,a,b),-1)]+[(('theta',l,j),m.get((a,b),0)) for j,(v,m,w,z) in enumerate(cfg)])
   eq([(('W',l,a,b),-1)]+[(('theta',l,j),w.get((a,b),0)) for j,(v,m,w,z) in enumerate(cfg)])
 for a,b in pairs:
  di,pi=types[a];dj,pj=types[b];R=1-F(1,di)-F(1,dj)
  alt=(F(3,4)-F(1,di))/(pi-1)+(F(3,4)-F(1,dj))/(pj-1);ell=alt/(R+alt)
  path=min(q-1,max(2,q+3-pi-pj));U=F(2,3)*path/(F(2,3)*path+R)
  cn=max(0,pi+pj-q)
  if cn:U=min(U,F(4,3)/(F(4,3)+R*cn))
  row=[(('z',a,b),1),(('w',a,b),-(ell+U)),(('m',a,b),ell*U)]
  for l in exact:
   for j,(v,m,w,z) in enumerate(cfg):
    k=(a,b);delta=z.get(k,0)-(ell+U)*w.get(k,0)+ell*U*m.get(k,0)
    row.append((('theta',l,j),-delta))
  ub(row)
 return keys,EQ,UB,obj
