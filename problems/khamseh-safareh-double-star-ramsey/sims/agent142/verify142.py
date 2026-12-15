#!/usr/bin/env python3
"""Exact standard-library verifier for flagged four-vertex certificates.
Certificate format: P,Q; base triples [kind,canonical rooted code,weight];
products [root flags u,v, residual indices i,j, weight]; squares
[root flags u,v, integer vector of length 36, weight].
Kind 0=pair common lower, 1=vertex degree lower (high or other), 2=low upper.
"""
from itertools import combinations, permutations
from pathlib import Path
import json,sys

COLORS=tuple(range(3));CP=tuple(p+(3,) for p in permutations(COLORS))

def edges(n):return tuple(combinations(range(n),2))
def digits(x,b,n):
 out=[]
 for _ in range(n):out.append(x%b);x//=b
 assert x==0
 return tuple(out)
def code(es,hs):return sum(c*3**i for i,c in enumerate(es))+3**len(es)*sum(h*4**i for i,h in enumerate(hs))
def decode(s,n):
 m=n*(n-1)//2;return digits(s%3**m,3,m),digits(s//3**m,4,n)
def transform(es,hs,p,c):
 n=len(hs);d=dict(zip(edges(n),es))
 return code([c[d[tuple(sorted((p[i],p[j])))]] for i,j in edges(n)],[c[hs[i]] for i in p])
def orbit_maps(n,kind):
 ps=[p for p in permutations(range(n)) if kind==0 or (kind==1 and set(p[:2])=={0,1}) or (kind==2 and p[0]==0)]
 cs=[c for c in CP if kind==0 or c[0]==0]
 total=3**(n*(n-1)//2)*4**n;mp=[-1]*total;reps=[]
 for i in range(total):
  if mp[i]>=0:continue
  es,hs=decode(i,n)
  if kind==1 and (es[0]==0 or hs[0]==0 or hs[1]==0):continue
  orbit={transform(es,hs,p,c) for p in ps for c in cs}
  assert min(orbit)==i
  reps.append(i)
  for v in orbit:
   assert mp[v]<0;mp[v]=i
 return mp,reps

def residuals(hu,hv,P,Q):
 # Extension type is 12*color(u,z)+4*color(v,z)+flag(z).
 out=[]
 for h,axis in [(hu,0),(hv,1)]:
  for c in COLORS:
   I=[int((t//12 if axis==0 else t//4%3)==c) for t in range(36)]
   if h==c:out.append(tuple(2*Q*v-Q-P for v in I))
   else:
    out.append(tuple(Q*v-P for v in I));out.append(tuple(Q+P-2*Q*v for v in I))
 for c in (1,2):
  if hu!=c and hv!=c:out.append(tuple(Q*int(t//12==c==t//4%3)-P for t in range(36)))
 return out

def verify(path):
 d=json.loads(Path(path).read_text());P,Q=d['P'],d['Q'];assert type(P)==type(Q)==int and 0<P<Q
 pm,pr=orbit_maps(3,1);vm,vr=orbit_maps(3,2);fm,fr=orbit_maps(4,0)
 assert len(pr)==180 and len(vr)==476 and len(fr)==1585 and all(v>=0 for v in fm)
 low={v for v in vr if decode(v,3)[1][0]!=0}
 weights={};count=0
 for kind,r,w in d['base']:
  assert type(w)==int and w>0 and (kind,r) not in weights
  assert (kind==0 and r in pr) or (kind==1 and r in vr) or (kind==2 and r in low)
  weights[kind,r]=w;count+=1
 terms={};seen=set()
 for hu,hv,i,j,w in d['products']:
  assert 0<=hu<4 and 0<=hv<4 and type(w)==int and w>0 and (hu,hv,i,j) not in seen;seen.add((hu,hv,i,j));v=residuals(hu,hv,P,Q);assert 0<=i<=j<len(v)
  terms.setdefault((hu,hv),[]).append((v[i],v[j],w));count+=1
 for hu,hv,f,w in d['squares']:
  assert 0<=hu<4 and 0<=hv<4 and len(f)==36 and all(type(x)==int for x in f) and any(f) and type(w)==int and w>0
  terms.setdefault((hu,hv),[]).append((tuple(f),tuple(f),w));count+=1
 # Aggregate pair terms into a 36 x 36 integer matrix per rooted flag pair.
 pairmat={}
 for k,ts in terms.items():
  pairmat[k]=[[sum(w*f[i]*g[j] for f,g,w in ts) for j in range(36)] for i in range(36)]
 high_only=d['high_only'];mn=None;mx=None;lowcount=0;highcount=0
 for r in fr:
  es,hs=decode(r,4);adj=dict(zip(edges(4),es))
  def color(i,j):return adj[tuple(sorted((i,j)))]
  def root(p,c,kind):
   e=[(color(p[i],p[j])-c)%3 for i,j in edges(3)];h=[3 if hs[i]==3 else (hs[i]-c)%3 for i in p];idx=(pm if kind==0 else vm)[code(e,h)];assert idx>=0;return idx
  val=0
  for z in range(4):
   U=[i for i in range(4) if i!=z]
   for i,j in combinations(U,2):
    for c in COLORS:
     if c==color(i,j) or c==hs[i] or c==hs[j]:continue
     k=next(k for k in U if k not in (i,j));idx=root([i,j,k],c,0);I=int(color(i,z)==c==color(j,z));val+=weights.get((0,idx),0)*Q*(P-Q*I)
   for i in U:
    for c in COLORS:
     idx=root([i]+[j for j in U if j!=i],c,1);I=int(color(i,z)==c)
     val+=weights.get((1,idx),0)*Q*((Q+P-2*Q*I) if hs[i]==c else (P-Q*I))
     if hs[i]!=c:val+=weights.get((2,idx),0)*Q*(2*Q*I-Q-P)
  for cp in CP:
   for u,v,x,y in permutations(range(4)):
    if cp[color(u,v)]!=0:continue
    M=pairmat.get((cp[hs[u]],cp[hs[v]]))
    if M is None:continue
    tx=12*cp[color(u,x)]+4*cp[color(v,x)]+cp[hs[x]];ty=12*cp[color(u,y)]+4*cp[color(v,y)]+cp[hs[y]];val-=M[tx][ty]
  if high_only and all(h==3 for h in hs):assert val==0,(r,val);lowcount+=1
  else:
   assert val>0,(r,val);mn=val if mn is None else min(mn,val);mx=val if mx is None else max(mx,val);highcount+=1
 assert mn==d['margin'] and mx==d['max']
 print('PASS',path,'orbits',len(fr),'positive',highcount,'zero',lowcount,'terms',count,'margin',mn,'max',mx)

if __name__=='__main__':
 for path in sys.argv[1:]:verify(path)
