#!/usr/bin/env python3
"""Exact necessary projected-matrix feasibility at mass 448; no SAT solver."""
from collections import defaultdict,deque
from functools import lru_cache
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess,sys,numpy as np

@lru_cache(None)
def comps(n,k):
 if k==0:return ((),) if n==0 else ()
 if k==1:return ((n,),) if n>=1 else ()
 return tuple((i,)+s for i in range(1,n-k+2) for s in comps(n-i,k-1))
def interleave(p,q):return tuple(v for pair in zip(p,q) for v in pair)+(p[-1:] if len(p)>len(q) else ())
def gp(L,mass):
 assert mass%32==0
 H=mass//16;O=[]
 for p,q in product(comps(H//2,L//2),comps(H//2,(L-1)//2)):
  k=interleave(p,q);a=tuple(x+y for x,y in zip((0,)+k,k+(0,)))
  if min(a[1:-1])<3 or min(a[0],a[-1])<2 or min(a[1],a[-2])<6:continue
  if (a[1]<=7 and a[2]<8) or (a[-2]<=7 and a[-3]<8):continue
  if k[2]<2 or k[-3]<2:continue
  if sum(a[:4])<21 or sum(a[-4:])<21:continue
  if any(k[i]==2 and ((a[i]==3 and a[i+1]<6) or (a[i+1]==3 and a[i]<6)) for i in range(L-1)):continue
  O.append(tuple(4*v for v in a))
 return sorted(set(O))

@lru_cache(None)
def blocks(L):
 out=[]
 for m in range(1,1<<(L-1)):
  intervals=[];i=0
  while i<L-1:
   if not m>>i&1:i+=1;continue
   j=i+1
   while j<L-1 and m>>j&1:j+=1
   if j-i<4:break
   intervals.append((i,j));i=j
  else:out.append(tuple(intervals))
 return tuple(out)
@lru_cache(None)
def pos_cuts(n,s):
 return tuple(interleave(p,q) for p,q in product(comps(s,(n+1)//2),comps(s,n//2)))
@lru_cache(None)
def domain(L,mass):
 assert mass%8==0
 out=set();s=mass//8
 for intervals in blocks(L):
  for ss in comps(s,len(intervals)):
   if any(x<2 for x in ss):continue
   opts=[pos_cuts(j-i,x) for (i,j),x in zip(intervals,ss)]
   for vv in product(*opts):
    k=[0]*(L-1)
    for (i,j),v in zip(intervals,vv):k[i:j]=v
    a=tuple(x+y for x,y in zip((0,)+tuple(k),tuple(k)+(0,)))
    assert sum(a)*2==mass
    out.add(a)
 return tuple(sorted(out))

def matrix(X,Z,mass,exe):
 GX,GZ=gp(X,mass),gp(Z,mass)
 if not GX or not GZ: print('EMPTY AXIS',X,Z);return False
 V=[];vcache={}
 for G,L,K in ((GX,X,Z),(GZ,Z,X)):
  for i in range(L):
   ms=sorted({p[i]*2 for p in G});caps=[max(p[j] for p in (GZ if K==Z and L==X else GX)) for j in range(K)] if X!=Z else [max(p[j] for p in GX) for j in range(K)]
   key=(K,tuple(ms),tuple(caps))
   if key not in vcache:vcache[key]=sorted({p for m in ms for p in domain(K,m) if all(x<=cap for x,cap in zip(p,caps))})
   v=vcache[key]
   V.append(v);print('domain',L,K,i,len(v),flush=True)
 V += [GX,GZ]; n=len(V);arrays=[np.array(v,dtype=np.int16) for v in V]
 B=defaultdict(dict);adj=defaultdict(list)
 def maps(i,j):
  if j not in B[i]:
   a=arrays[i][:,j] if j>=0 else arrays[i].sum(axis=1)
   B[i][j]={int(x):int.from_bytes(np.packbits(a==x,bitorder='little').tobytes(),'little') for x in np.unique(a)}
  return B[i][j]
 def edge(i,j,h,k):
  a,b=maps(i,j),maps(h,k)
  common=tuple((a[x],b[x]) for x in sorted(a.keys()&b.keys()))
  adj[i].append((h,common));adj[h].append((i,tuple((y,x) for x,y in common)))
 for i in range(X):
  for j in range(Z):edge(i,j,X+j,i)
 for i in range(X):edge(i,-1,n-2,i)
 for j in range(Z):edge(X+j,-1,n-1,j)
 def prop(D,Q):
  inq=set(Q);Q=deque(Q)
  while Q:
   i=Q.popleft();inq.remove(i);d=D[i]
   if not d:return False
   for h,pairs in adj[i]:
    nd=0
    for a,b in pairs:
     if d&a:nd|=b
    nd &= D[h]
    if nd!=D[h]:
     if not nd:return False
     D[h]=nd
     if h not in inq:Q.append(h);inq.add(h)
  return True
 count=0; queries=0; rejected=0
 D=[(1<<len(v))-1 for v in V]
 if not prop(D,range(n)):
  print('EXCLUDED initial AC',X,Z,mass);return False
 print('initial AC domain sizes',[d.bit_count() for d in D],flush=True)
 def canonical(p):
  i=next(i for i,v in enumerate(p) if v);j=len(p)-next(i for i,v in enumerate(reversed(p)) if v)
  q=p[i:j];return min(q,q[::-1])
 proc=subprocess.Popen([str(exe)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
 cache={};tested=[0]*(X+Z);goodmask=[0]*(X+Z)
 def check(p):
  nonlocal queries,rejected
  q=canonical(p)
  if q not in cache:
   proc.stdin.write(str(len(q))+' '+' '.join(map(str,q))+'\n');proc.stdin.flush()
   r=proc.stdout.readline().strip();assert r in ('0','1'),r
   cache[q]=(r=='1');queries+=1;rejected+=r=='0'
  return cache[q]
 def clean(D,i):
  mask=D[i]&~tested[i]
  if mask:
   ids=np.flatnonzero(np.unpackbits(np.frombuffer(mask.to_bytes((len(V[i])+7)//8,'little'),dtype=np.uint8),bitorder='little')[:len(V[i])])
   good=bytearray((len(V[i])+7)//8)
   for j in ids:
    if check(V[i][j]):good[int(j)//8]|=1<<(int(j)%8)
   tested[i]|=mask;goodmask[i]|=int.from_bytes(good,'little')
  nd=D[i]&goodmask[i]
  if not nd:return False
  if nd!=D[i]:D[i]=nd;return prop(D,[i])
  return True
 def rec(D):
  nonlocal count
  count+=1
  if count%100==0:print('search',count,'queries',queries,'rejected',rejected,flush=True)
  while True:
   choices=[((D[i]&~tested[i]).bit_count(),i) for i in range(X+Z) if D[i]&~tested[i]]
   if not choices:break
   k,i=min(choices)
   minbranch=min((d.bit_count() for d in D if d.bit_count()>1),default=1)
   if k>max(200,2*minbranch):break
   if not clean(D,i):return False
  choices=[(d.bit_count(),i) for i,d in enumerate(D) if d.bit_count()>1]
  if not choices:
   for i in range(X+Z):
    if not clean(D,i):return False
   print('MATRIX',[V[k][d.bit_length()-1] for k,d in enumerate(D)],flush=True);return True
  _,i=min(choices);d=D[i]
  if i<X+Z:
   if not clean(D,i):return False
   d=D[i]
   if d.bit_count()==1:return rec(D)
  while d:
   v=d&-d;d^=v;N=D.copy();N[i]=v
   if prop(N,[i]) and rec(N):return True
  return False
 try:
  for i in sorted([0,X-1,X,X+Z-1],key=lambda i:D[i].bit_count()):
   if not clean(D,i):
    print('EXCLUDED boundary',X,Z,mass,'queries',queries,'rejected',rejected);return False
  print('boundary AC domain sizes',[d.bit_count() for d in D],'queries',queries,'rejected',rejected,flush=True)
  ok=rec(D);print('mass',mass,'dimensions',X,Z,'queries',queries,'rejected',rejected,'nodes',count,'FEASIBLE' if ok else 'EXCLUDED',flush=True)
  return ok
 finally:
  proc.stdin.close();proc.wait();assert proc.returncode==0
if __name__=='__main__':
 assert [len(gp(L,448)) for L in range(9,13)]==[2702,824,84,0]
 pairs=[tuple(map(int,sys.argv[1:3]))] if len(sys.argv)>2 else [(11,11),(11,10),(11,9),(10,10),(9,9)]
 mass=int(sys.argv[3]) if len(sys.argv)>3 else 448
 with TemporaryDirectory() as td:
  exe=Path(td)/'oracle'
  subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('verify_unit_planar_profile_w11_agent44.cpp')),'-o',str(exe)],check=True)
  for X,Z in pairs:
   result=matrix(X,Z,mass,exe)
   if mass==448 and (X,Z) in [(11,11),(11,10),(11,9),(10,10)]:assert not result
   if mass==448 and (X,Z)==(9,9):assert result
