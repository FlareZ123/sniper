#!/usr/bin/env python3
"""Exact necessary projected-matrix feasibility at mass 480; no SAT solver."""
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
def bounded_cuts(n,s,caps):
 out=[]
 def rec(k,r0,r1):
  i=len(k)
  if i==n:
   if r0==r1==0 and k[-1]<=caps[-1]:out.append(tuple(k))
   return
  parity=i%2;left=r1 if parity else r0
  remaining=(n-1-i)//2
  low=left if remaining==0 else 1
  high=min(left-remaining,caps[i]-(k[-1] if k else 0),caps[i+1]-(1 if i+1<n else 0))
  for v in range(low,high+1):rec(k+[v],r0-(v if parity==0 else 0),r1-(v if parity else 0))
 rec([],s,s)
 return tuple(out)
@lru_cache(None)
def domain(L,mass,caps):
 assert mass%8==0
 out=[];s=mass//8
 for intervals in blocks(L):
  for ss in comps(s,len(intervals)):
   if any(x<2 for x in ss):continue
   opts=[bounded_cuts(j-i,x,caps[i:j+1]) for (i,j),x in zip(intervals,ss)]
   for vv in product(*opts):
    k=[0]*(L-1)
    for (i,j),v in zip(intervals,vv):k[i:j]=v
    a=tuple(x+y for x,y in zip((0,)+tuple(k),tuple(k)+(0,)))
    assert sum(a)*2==mass and all(x<=cap for x,cap in zip(a,caps))
    out.append(a)
 return tuple(sorted(out))
def filtered_gp(L,K,mass):
 G=[p for p in gp(L,mass) if p<=p[::-1]]
 if K in (9,10):
  mins={16:48,24:48,32:56,40:80,48:80,56:80,64:96,72:112 if K==9 else 96}
  G=[p for p in G if all(2*p[j]>=mins.get(2*p[i],0) for i,j in [(0,1),(-1,-2)])]
 return G
def matrix(X,Z,mass,exe,pair_exe):
 GX,GZ=filtered_gp(X,Z,mass),filtered_gp(Z,X,mass)
 print("GLOBAL",X,Z,len(GX),len(GZ),flush=True)
 if not GX or not GZ: print('EMPTY AXIS',X,Z);return False
 V=[];vcache={}
 for G,L,K in ((GX,X,Z),(GZ,Z,X)):
  for i in range(L):
   ms=sorted({p[i]*2 for p in G});caps=[max(p[j] for p in (GZ if K==Z and L==X else GX)) for j in range(K)] if X!=Z else [max(p[j] for p in GX) for j in range(K)]
   key=(K,tuple(ms),tuple(caps))
   if key not in vcache:vcache[key]=sorted({p for m in ms for p in domain(K,m,tuple(caps))})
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
 count=0; queries=0; rejected=0; pq=0; pr=0; pcalls=0
 D=[(1<<len(v))-1 for v in V]
 if not prop(D,range(n)):
  print('EXCLUDED initial AC',X,Z,mass);return False
 print('initial AC domain sizes',[d.bit_count() for d in D],flush=True)
 def canonical(p):
  i=next(i for i,v in enumerate(p) if v);j=len(p)-next(i for i,v in enumerate(reversed(p)) if v)
  q=p[i:j];return min(q,q[::-1])
 proc=subprocess.Popen([str(exe)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
 pairproc=subprocess.Popen([str(pair_exe)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=subprocess.DEVNULL,text=True,bufsize=1)
 paircache={}
 pair_masks=defaultdict(dict)
 pairs=[(0,1),(X-1,X-2),(X,X+1),(X+Z-1,X+Z-2)]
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
 def paircheck(p,q):
  nonlocal pq,pr,pcalls
  pcalls+=1
  if any(a and b<=a for a,b in zip(p,q)):return False
  i=next(i for i,(a,b) in enumerate(zip(p,q)) if a or b);j=len(p)-next(i for i,(a,b) in enumerate(zip(reversed(p),reversed(q))) if a or b)
  p,q=p[i:j],q[i:j];k=min((p,q),(p[::-1],q[::-1]))
  if k not in paircache:
   pairproc.stdin.write(str(len(p))+' '+' '.join(map(str,k[0]+k[1]))+'\n');pairproc.stdin.flush()
   r=pairproc.stdout.readline().strip();assert r in ('0','1'),r
   paircache[k]=(r=='1');pq+=1;pr+=r=='0'
  return paircache[k]
 def bititems(d):
  while d:
   x=d&-d;d^=x;yield x,x.bit_length()-1
 def pairprop(D):
  # Cached exact two-layer arc consistency on small products.
  while True:
   changed=False
   if X==Z:
    left=D[n-2]&((1<<D[n-1].bit_length())-1)
    right=D[n-1]&~((D[n-2]&-D[n-2])-1)
    if not left or not right:return False
    if (left,right)!=(D[n-2],D[n-1]):
     D[n-2],D[n-1]=left,right;changed=True
     if not prop(D,[n-2,n-1]):return False
   for a,b in sorted(pairs,key=lambda ab:D[ab[0]].bit_count()*D[ab[1]].bit_count()):
    if D[a].bit_count()*D[b].bit_count()>2000:continue
    aa=bb=0;tab=pair_masks[a,b]
    for x,i in bititems(D[a]):
     seen,good=tab.get(i,(0,0));unknown=D[b]&~seen
     if unknown:
      for y,j in bititems(unknown):
       if paircheck(V[a][i],V[b][j]):good|=y
      seen|=unknown;tab[i]=seen,good
     g=good&D[b]
     if g:aa|=x;bb|=g
    if not aa or not bb:return False
    if aa!=D[a] or bb!=D[b]:
     D[a]=aa;D[b]=bb;changed=True
     if not prop(D,[a,b]):return False
   if not changed:return True
 def knownclean(D):
  q=[]
  for i in range(X+Z):
   nd=D[i]&(~tested[i]|goodmask[i])
   if not nd:return False
   if nd!=D[i]:D[i]=nd;q.append(i)
  return prop(D,q)
 def rec(D):
  nonlocal count
  count+=1
  if count%100==0:print('search',count,'queries',queries,'rejected',rejected,'pair',pq,pr,'pcalls',pcalls,flush=True)
  if not knownclean(D) or not pairprop(D):return False
  while True:
   choices=[((D[i]&~tested[i]).bit_count(),i) for i in range(X+Z) if D[i]&~tested[i]]
   if not choices:break
   k,i=min(choices)
   minbranch=min((d.bit_count() for d in D if d.bit_count()>1),default=1)
   if k>max(200,2*minbranch):break
   if not clean(D,i):return False
   if not pairprop(D):return False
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
  ok=rec(D);print('mass',mass,'dimensions',X,Z,'queries',queries,'rejected',rejected,'nodes',count,'pair queries',pq,'pair rejected',pr,'pcalls',pcalls,'FEASIBLE' if ok else 'EXCLUDED',flush=True)
  return ok
 finally:
  proc.stdin.close();proc.wait();assert proc.returncode==0
  pairproc.stdin.close();pairproc.wait();assert pairproc.returncode==0
if __name__=='__main__':
 with TemporaryDirectory() as td:
  exe=Path(td)/'oracle';pair_exe=Path(td)/'pair_oracle'
  for name,target in [('verify_unit_planar_profile_w12_agent44.cpp',exe),('verify_unit_boundary_pair_w12_agent44.cpp',pair_exe)]:
   subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name(name)),'-o',str(target)],check=True)
  if len(sys.argv)>1:
   X,Z=map(int,sys.argv[1:3])
   matrix(X,Z,480,exe,pair_exe)
  else:
   for X,Z in [(12,12),(12,11),(12,10)]:
    assert not matrix(X,Z,480,exe,pair_exe)
