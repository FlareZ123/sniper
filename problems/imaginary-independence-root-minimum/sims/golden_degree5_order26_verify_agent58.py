#!/usr/bin/env python3
"""Exact order-26 residual histogram certificates, using pinned degree-five oracle."""
import collections, itertools, pathlib, subprocess, tempfile
P = pathlib.Path(__file__).resolve().parent
D = {
11: [(100000000,-71343350,-38703234,33044718),(100000000,-67179308,-38969187,30033061)],
12: [(100000000,3494048,-39888926,0),(10000000,211699,-3970963,209)],
13: [(100000000,45145552,-39525858,-18577574),(100000000,64080299,-39465433,-26105143)],
14: [(36081784,100000000,-13645479,-40137555)]}
ALLOWED = {11:{(0,1,0),(1,0,0)},12:{(0,1,0),(1,0,0),(1,0,1),(1,1,0)},13:{(0,1,0),(0,1,1),(0,2,0),(1,0,0),(1,0,1),(1,1,0),(2,0,0)}}
EXPECTED={11:{(0,1,0):(371825,12),(1,0,0):(44693,426)},12:{(0,1,0):(52250,6),(1,0,0):(5591,2078),(1,0,1):(80,13),(1,1,0):(8,0)},13:{(0,1,0):(7539,10),(0,1,1):(100,0),(0,2,0):(9,0),(1,0,0):(780,142),(1,0,1):(18,12),(1,1,0):(3,3),(2,0,0):(1,1)},14:{(1,0,0):(144,5),(1,0,1):(4,2),(1,1,0):(1,1),(2,0,0):(1,1)}}
MARGINS={11:121255320,12:22790640,13:134735040,14:3757323040}
def edges(k,z):return {p for j,p in enumerate(itertools.combinations(range(k),2)) if z>>j&1}
def canon(k,e):
 return min(sum((tuple(sorted((p[u],p[v]))) in e)<<j for j,(u,v) in enumerate(itertools.combinations(range(k),2))) for p in itertools.permutations(range(k)))
def cap(k,z):
 e=edges(k,z)
 return 1+max(len(s) for j in range(k+1) for s in itertools.combinations(range(k),j) if all(p in e for p in itertools.combinations(s,2)))
def X(v):a,b,c,d=v;return(-d,a,b-3*d,c)
B=[(1,0,0,0)]
for j in range(1,27):B.append(tuple(a+b for a,b in zip(B[-1],X(B[-1]))))
def main(exe):
 T=[];H=collections.defaultdict(list)
 for line in subprocess.check_output([str(exe),'hist','9'],text=True).splitlines():
  z=line.split()
  if z[0]=='T':
   i,k,code=map(int,z[1:]);assert i==len(T);T.append((k,code))
  else:
   assert z[0]=='H';n=int(z[1]);h=bytearray(53)
   for s in z[4:]:i,c=map(int,s.split(':'));h[i]=c
   assert sum(h)==n;H[n].append(bytes(h))
 assert len(T)==53 and len(set(T))==53
 assert {n:len(H[n]) for n in range(5,10)}=={5:34,6:150,7:802,8:5681,9:45067}
 assert all(len(set(H[n]))==len(H[n]) for n in range(5,10))
 C=[cap(*t) for t in T];ids5=[i for i,c in enumerate(C) if c==5]
 t6=T.index((5,1023));center=T.index((5,511));ep=T.index((4,63))
 ext={(i,a):T.index((k+a,canon(k+a,edges(k,z)))) for i,(k,z) in enumerate(T) for a in (1,2) if k+a<=5};ep1=ext[ep,1]
 def blocks(h):
  a,b=h[t6]//6,h[center]//4;c=(sum(h[i] for i in ids5)-6*b)//5
  assert h[t6]==6*a and h[center]==4*b and sum(h[i] for i in ids5)==6*b+5*c
  return a,b,c
 proc=subprocess.Popen([str(exe)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
 total=residual=0
 for r in range(11,15):
  hist=set()
  def record(h,isolated):
   assert sum(h)==26-r
   b=blocks(h)
   if (isolated or b[0]==0) and (r==14 or b in ALLOWED[r]):hist.add(bytes(h))
  for h0 in H[20-r]:
   h=bytearray(h0);h[t6]+=6;record(h,True)
   if r==14:continue
   choices=[-1]+[i for i,c in enumerate(h0) if c and (i,1) in ext]
   for i,j in itertools.combinations_with_replacement(choices,2):
    h=bytearray(h0);h[center]+=4;h[ep]+=(i<0)+(j<0);h[ep1]+=(i>=0)+(j>=0)
    if i==j and i>=0:
     if (i,2) in ext:
      q=bytearray(h);q[i]-=1;q[ext[i,2]]+=1;record(q,False)
     if h0[i]<2:continue
    for u in (i,j):
     if u>=0:h[u]-=1;h[ext[u,1]]+=1
    record(h,False)
  ids=sorted({i for h in hist for i,c in enumerate(h) if c});scores=[];nodes=0
  for w in D[r]:
   support=[0]*53
   for i in ids:
    print(r,*T[i],*w,file=proc.stdin,flush=True)
    z=list(map(int,proc.stdout.readline().split()));assert len(z)==6 and z[0]==sum(a*b for a,b in zip(w,z[1:5]));support[i]=z[0];nodes+=z[5]
   scores.append((60*sum(a*b for a,b in zip(w,B[r])),support))
  counts=collections.defaultdict(lambda:[0,0]);margin=None
  for h in hist:
   sparse=[(i,c) for i,c in enumerate(h) if c]
   s=max(core+sum(c*w[i] for i,c in sparse) for core,w in scores)
   count=counts[blocks(h)];count[0]+=1
   if s<=0:count[1]+=1
   else:margin=s if margin is None else min(margin,s)
  actual={k:tuple(v) for k,v in counts.items()};assert actual==EXPECTED[r],(r,actual);assert margin==MARGINS[r],(r,margin)
  count=sum(v[0] for v in actual.values());rem=sum(v[1] for v in actual.values());total+=count;residual+=rem
  print(r, count,rem,'residual; min positive margin',margin,'nodes',nodes,flush=True)
  for b,v in sorted(actual.items()):print(' ',b,v,flush=True)
 proc.stdin.close();assert proc.wait()==0;assert (total,residual)==(483047,2712)
 print('PASS',total-residual,'strictly excluded of',total,'histograms;',residual,'residual')
if __name__=='__main__':
 with tempfile.TemporaryDirectory() as td:
  exe=pathlib.Path(td)/'hist'
  subprocess.run(['g++','-std=c++17','-O3',str(P/'golden_degree5_hist_agent58.cpp'),'-o',str(exe)],check=True)
  main(exe)
