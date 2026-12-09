#!/usr/bin/env python3
import verify_unit_marginal_agent28 as M
from collections import defaultdict,deque
from functools import lru_cache
from pathlib import Path
import subprocess,sys,time
from tempfile import TemporaryDirectory
import numpy as np

@lru_cache(None)
def domain(w,m):
 return tuple(sorted(M.patterns(w,m)))

def possible(p):
 k=0;start=0
 for i,a in enumerate(p):
  k=a-k
  if k<0:return False
  if k==0:
   if i==start:
    if a:return False
   elif i-start+1<5 or p[start+1]<=p[start] or p[i-1]<=p[i]:return False
   start=i+1
 return k==0

def matrix(X,Z,mass,exe):
 GX,GZ=M.globalprofiles(X,mass),M.globalprofiles(Z,mass)
 if not GX or not GZ:print('empty axis',X,Z);return False
 V=[];exact=[]
 for G,L,K in ((GX,X,Z),(GZ,Z,X)):
  for i in range(L):
   ms=sorted({p[i]*2 for p in G});v=sorted({p for m in ms for p in domain(K,m) if possible(p)})
   ex={m for m in ms if m<=56};V.append(v);exact.append(ex)
   print('domain',L,K,i,len(v),'exact masses',sorted(ex),flush=True)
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
 count=0
 def rec(D):
  nonlocal count
  count+=1
  choices=[(d.bit_count(),i) for i,d in enumerate(D) if d.bit_count()>1]
  if not choices:
   print('MATRIX',[V[k][d.bit_length()-1] for k,d in enumerate(D)],flush=True);return True
  _,i=min(choices);d=D[i]
  while d:
   v=d&-d;d^=v;N=D.copy();N[i]=v
   if prop(N,[i]) and rec(N):return True
  return False
 D=[(1<<len(v))-1 for v in V]
 if not prop(D,range(n)):
  print('EXCLUDED initial AC',X,Z,mass);return False
 print('initial AC domain sizes',[d.bit_count() for d in D],flush=True)
 # Query only the candidates that survived arc consistency.
 unknown=set();survivors=[]
 for i in range(X+Z):
  bits=np.unpackbits(np.frombuffer(D[i].to_bytes((len(V[i])+7)//8,'little'),dtype=np.uint8),bitorder='little')[:len(V[i])]
  ids=np.flatnonzero(bits);survivors.append(ids)
  unknown.update(V[i][j] for j in ids if sum(V[i][j])*2 not in exact[i])
 unknown=sorted(unknown,key=lambda p:(len(p),sum(p),p));print('oracle queries',len(unknown),flush=True)
 if unknown:
  s=''.join(str(len(p))+' '+' '.join(map(str,p))+'\n' for p in unknown)
  t=time.time();r=subprocess.run([str(exe)],input=s,text=True,capture_output=True,check=True)
  good=list(map(int,r.stdout.split()));assert len(good)==len(unknown);bad={p for p,ok in zip(unknown,good) if not ok}
  print('oracle rejected',len(bad),'time',time.time()-t,r.stderr,flush=True)
  for i,ids in enumerate(survivors):
   b=np.zeros(len(V[i]),dtype=np.uint8)
   for j in ids:
    if V[i][j] not in bad:b[j]=1
   D[i]=int.from_bytes(np.packbits(b,bitorder='little').tobytes(),'little')
  if not prop(D,range(n)):
   print('EXCLUDED exact AC',X,Z,mass);return False
 print('exact AC domain sizes',[d.bit_count() for d in D],flush=True)
 ok=rec(D);print('mass',mass,'dimensions',X,Z,'nodes',count,'FEASIBLE' if ok else 'EXCLUDED',flush=True)
 return ok
def main():
 M.load_catalogues()
 assert {L:len(M.globalprofiles(L,416)) for L in (9,10,11)}=={9:557,10:54,11:0}
 src=Path(__file__).with_name('verify_unit_planar_profile_agent28.cpp')
 with TemporaryDirectory() as td:
  exe=Path(td)/'oracle'
  subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
  pairs=[(9,9),(10,9),(10,10)]
  if len(sys.argv)>1:pairs=[tuple(map(int,sys.argv[1:3]))]
  for X,Z in pairs:
   assert not matrix(X,Z,416,exe),(X,Z,'relaxed projection feasible')
 print('PASS: all mass-416 width pairs excluded; conditional on preceding theorems, mass >=448.')
if __name__=='__main__':main()
