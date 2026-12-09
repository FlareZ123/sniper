#!/usr/bin/env python3
"""Exact order-26, core-size-14 closure. Python + numpy + C++17; no solver."""
import collections, functools, itertools, pathlib, subprocess, tempfile
import numpy as np
R=14; COMPLETE=32767; W0=(36081784,100000000,-13645479,-40137555)
EXPECTED={4095:(52,100,2515),6143:(49,75,2278),7167:(52,90,2405),8159:(31,64,1951),8191:(315,2811,135469),15870:(31,64,1972),15871:(365,3470,169790),16383:(846,35983,2986422),32767:(1159,1159,299373)}
B=[[(1,0,0,0)]]
def X(v):a,b,c,d=v;return(-d,a,b-3*d,c)
for d in range(1,R+1):B[0].append(tuple(a+b for a,b in zip(B[0][-1],X(B[0][-1]))))
for j in range(1,7):B.append([X(v) for v in B[j-1]])
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def directions():
 out=[]
 for i in range(4):
  w=[0]*4;w[i]=100000000;out.extend([tuple(w),tuple(-x for x in w)])
 for i in range(4):
  for sign in (-1,1):
   for eps in (1000000,5000000,20000000):
    w=list(W0);w[i]+=sign*eps;out.append(tuple(w))
 return out[:24]
# Bound every intermediate finite signed-integer score before vectorized arithmetic.
assert 12*32*60*4*max(abs(x) for w in [W0]+directions() for x in w)*max(abs(x) for v in B for a in v for x in a)<2**62

def edges(n,code):return {p for j,p in enumerate(itertools.combinations(range(n),2)) if code>>j&1}
@functools.lru_cache(None)
def canon(n,code):
 e=edges(n,code)
 return min(sum((tuple(sorted((p[u],p[v]))) in e)<<j for j,(u,v) in enumerate(itertools.combinations(range(n),2))) for p in itertools.permutations(range(n)))
def graphs(n):
 c={0}
 for k in range(1,n+1):
  nxt=set()
  for z in c:
   e=edges(k-1,z)
   for s in range(1<<(k-1)):
    f=e|{(u,k-1) for u in range(k-1) if s>>u&1}
    q=sum((p in f)<<b for b,p in enumerate(itertools.combinations(range(k),2)))
    nxt.add(canon(k,q))
  c=nxt
 return c
@functools.lru_cache(None)
def roottypes(z):
 e=edges(6,z);a=[[] for i in range(6)]
 for u,v in e:a[u].append(v);a[v].append(u)
 out=[]
 for p in a:
  k=len(p);code=sum((tuple(sorted((p[i],p[j]))) in e)<<b for b,(i,j) in enumerate(itertools.combinations(range(k),2)));out.append((k,canon(k,code)))
 return out
@functools.lru_cache(None)
def cliques(z):
 e=edges(6,z)
 return [s for j in range(1,7) for s in itertools.combinations(range(6),j) if all(p in e for p in itertools.combinations(s,2))]
@functools.lru_cache(None)
def intervals(w):
 a=np.zeros((7,R,R),dtype=np.int64)
 for j in range(1,7):
  for l in range(R):
   for u in range(l,R):a[j,l,u]=min(60*dot(w,B[j][p]) for p in range(l,u+1))
 return a

def main(exe):
 proc=subprocess.Popen([str(exe)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1);nodes=0
 @functools.lru_cache(None)
 def support(k,e,d,w,nd=()):
  nonlocal nodes
  print(R,k,e,d,int(bool(nd)),*w,*nd,file=proc.stdin,flush=True)
  s=proc.stdout.readline().split();assert len(s)==2,s;nodes+=int(s[1]);assert s[0]!='INF'
  return int(s[0])
 @functools.lru_cache(None)
 def table(k,e,w):return np.array([support(k,e,d,w) for d in range(R)],dtype=np.int64)
 def bound(z,P,w):
  a=np.zeros(len(P),dtype=np.int64)
  for i,t in enumerate(roottypes(z)):a+=table(*t,w)[P[:,i]]
  b=np.zeros(len(P),dtype=np.int64);M=intervals(w);valid=np.ones(len(P),dtype=bool)
  for s in cliques(z):
   j=len(s);q=P[:,s];l=np.maximum(0,q.sum(axis=1,dtype=np.int16)-(j-1)*R);u=np.minimum(R-j,q.min(axis=1));valid&=l<=u;b+=M[j,np.minimum(l,u),u]
  # At R=14 and these degree bounds all intervals are nonempty; check rather than rely on it.
  assert valid.all();return np.maximum(a,b)
 def profiles(z,budget):
  tables=[table(*t,W0) for t in roottypes(z)];mins=[min(t) for t in tables];ps=[]
  def rec(d,s):
   i=len(d)
   if i==6:ps.append(d);return
   cap=budget-s-sum(mins[i+1:]);prev=d[-1] if z==COMPLETE and d else 0
   for v in range(prev,R):
    if tables[i][v]<=cap:rec(d+(v,),s+int(tables[i][v]))
  rec((),0);P=np.array(ps,dtype=np.int8).reshape(-1,6);b=bound(z,P,W0);return P[b<=budget],b[b<=budget]
 core=60*dot(W0,B[0][R]);km=6*support(5,1023,-1,W0);G=graphs(6);assert len(G)==156
 cases={z:sum(support(*t,-1,W0) for t in roottypes(z)) for z in G}
 cases={z:m for z,m in cases.items() if core+km+m<=0};assert set(cases)==set(EXPECTED)
 for z,jm in sorted(cases.items()):
  P,u=profiles(COMPLETE,-core-jm);Q,v=profiles(z,-core-km);assert len(u) and len(v)
  umin,vmin=u.min(),v.min();P,u=P[u<=-core-vmin],u[u<=-core-vmin];Q,v=Q[v<=-core-umin],v[v<=-core-umin]
  a,b=np.where(u[:,None]+v[None,:]+core<=0);a=a.astype(np.int32);b=b.astype(np.int32)
  assert (len(P),len(Q),len(a))==EXPECTED[z]
  for i,w in enumerate(directions()):
   if not len(a):break
   s=bound(COMPLETE,P,w)[a]+bound(z,Q,w)[b]+60*dot(w,B[0][R]);ok=s<=0;a,b=a[ok],b[ok]
  print('case',z,EXPECTED[z],'after independent directions',len(a),flush=True)
  if z!=COMPLETE:assert not len(a);continue
  assert len(a)==595 and np.array_equal(P,Q)
  def joint(p,w):
   p=tuple(map(int,p))
   return sum(p.count(d)*support(5,1023,d,w,tuple(p[:p.index(d)]+p[p.index(d)+1:])) for d in set(p))
  for w,n in [(W0,18),((0,-100000000,0,0),0)]:
   vals={i:joint(P[i],w) for i in np.unique(np.r_[a,b])}
   s=[vals[i]+vals[j]+60*dot(w,B[0][R]) for i,j in zip(a,b)];ok=np.array([v<=0 for v in s]);a,b=a[ok],b[ok];assert len(a)==n
   print('joint',w,'remaining',len(a),'minimum removed margin',min(v for v in s if v>0),flush=True)
 proc.stdin.close();assert proc.wait()==0
 print('PASS all core-size-14 order-26 degree-five exteriors excluded; support nodes',nodes)
if __name__=='__main__':
 with tempfile.TemporaryDirectory() as td:
  exe=pathlib.Path(td)/'oracle'
  subprocess.run(['g++','-std=c++17','-O3',str(pathlib.Path(__file__).with_name('golden_degree5_profile_agent58.cpp')),'-o',str(exe)],check=True)
  main(exe)
