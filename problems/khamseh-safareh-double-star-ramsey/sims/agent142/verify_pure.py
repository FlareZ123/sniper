#!/usr/bin/env python3
"""Exact small-pattern score verifier, standard library only.
Terms: [semantic_descriptor, positive integer weight].
lin/prod: ordered roots, one or more independent single extensions.
sq/loc: two independent extension groups, optionally a separate residual.
All unused vertices are ordered dummies. Root edge 01 normalized to 0.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from pathlib import Path
import gzip,json,sys

@lru_cache(None)
def pairs(n): return tuple(combinations(range(n),2))
@lru_cache(None)
def p3(n): return tuple(3**i for i in range(n))
@lru_cache(None)
def dec(k,n):
 assert 0<=k<3**n
 return tuple(k//3**i%3 for i in range(n))
def enc(es):return sum(c*3**i for i,c in enumerate(es))

@lru_cache(None)
def maps(n):
 ep={p:i for i,p in enumerate(pairs(n))}
 return tuple(tuple(ep[tuple(sorted((p[i],p[j])))] for i,j in pairs(n)) for p in permutations(range(n)))
CP=tuple(permutations(range(3)))
def variants(e,n):
 for cp in CP:
  a=tuple(cp[c] for c in e)
  for p in maps(n):yield tuple(a[i] for i in p)

def representatives(n):
 m=len(pairs(n));covered=bytearray(3**m);ans=[]
 for k in range(len(covered)):
  if covered[k]:continue
  e=dec(k,m);ans.append(e)
  for f in variants(e,n):
   j=enc(f);assert j>=k;covered[j]=1
 assert all(covered)
 return ans

def residual(r,rt,d,P,Q):
 assert r>=1
 root=tuple([0])+dec(rt,len(pairs(r))-1) if r>=2 else ()
 E=dict(zip(pairs(r),root));kind,i=d[:2]
 assert 0<=i<r
 if kind=='cn':
  assert len(d)==4;j,c=d[2:];assert i<j<r and c in range(3) and E[i,j]!=c
  return tuple(Q*int(e[i]==c==e[j])-P for e in (dec(t,r) for t in range(3**r)))
 assert len(d)==3;c=d[2];assert c in range(3)
 if kind=='dl':return tuple(Q*int(dec(t,r)[i]==c)-P for t in range(3**r))
 if kind=='du':return tuple(Q-4*P-Q*int(dec(t,r)[i]==c) for t in range(3**r))
 if kind=='d17':return tuple(1000*int(dec(t,r)[i]==c)-179 for t in range(3**r))
 raise ValueError(kind)

def layout(n,r,groups):
 ep={p:i for i,p in enumerate(pairs(n))};rr=tuple(ep[p] for p in pairs(r));cur=r;ext=[]
 for s in groups:
  ext.append(tuple(ep[(i,j)] for j in range(cur,cur+s) for i in range(r))+tuple(ep[p] for p in combinations(range(cur,cur+s),2)));cur+=s
 assert cur<=n
 return rr,tuple(ext)

def prepare(x):
 n,P,Q=x['n'],x['P'],x['Q'];assert n in (5,6) and type(P)==type(Q)==int and Q<8*P and 4*P<Q
 tables=defaultdict(lambda:defaultdict(list))
 for d,w in x['terms']:
  assert type(w)==int and w>0;kind,r,rt=d[:3];assert 0<=r<n and 0<=rt<3**max(0,len(pairs(r))-1)
  if kind=='lin':assert len(d)==4;vs=[residual(r,rt,d[3],P,Q)];g=(1,)
  elif kind=='prod':
   assert len(d)==4 and len(d[3])>=2;vs=[residual(r,rt,v,P,Q) for v in d[3]];g=(1,)*len(vs)
  elif kind in ('sq','loc'):
   assert len(d)==6;s,res,sp=d[3:];assert type(s)==int and s>=1;L=3**(r*s+s*(s-1)//2);v=[0]*L
   for i,a in sp:assert type(i)==type(a)==int and 0<=i<L and a and not v[i];v[i]=a
   assert any(v)
   if kind=='sq':assert res is None;g=(s,s);vs=[v,v]
   else:assert res is not None;g=(1,s,s);vs=[residual(r,rt,res,P,Q),v,v]
  else:raise ValueError(kind)
  assert r+sum(g)<=n;tables[r,g][rt].append((w,vs))
 # Precompute each rooted configuration's exact contribution for extension-type tuple.
 out={}
 for k,root in tables.items():
  r,g=k;tab={}
  for rt,terms in root.items():
   sub={};dims=[3**(r*s+s*(s-1)//2) for s in g]
   for e in product(*(range(d) for d in dims)):
    val=0
    for w,vs in terms:
     t=-w
     for v,i in zip(vs,e):t*=v[i]
     val+=t
    if val:sub[e]=val
   tab[rt]=sub
  out[k]=tab
 return out

def verify(path):
 b=Path(path).read_bytes();x=json.loads(gzip.decompress(b) if b[:2]==b'\x1f\x8b' else b);n=x['n'];tab=prepare(x)
 lay={k:layout(n,*k) for k in tab};reps=representatives(n);lo=None;hi=None
 if n==5:assert len(reps)==142
 for e in reps:
  val=0
  for f in variants(e,n):
   for k,T in tab.items():
    r,g=k;rr,ex=lay[k]
    if r>=2:
     if f[rr[0]]:continue
     rt=enc(f[i] for i in rr[1:])
    else:rt=0
    U=T.get(rt)
    if U is not None:val+=U.get(tuple(enc(f[i] for i in s) for s in ex),0)
  assert val>0,(enc(e),val)
  lo=val if lo is None else min(lo,val);hi=val if hi is None else max(hi,val)
 assert lo==x['margin'] and hi==x['max'],(lo,hi,x['margin'],x['max'])
 print('PASS',path,'orbits',len(reps),'terms',len(x['terms']),'margin',lo,'max',hi)
if __name__=='__main__':
 for p in sys.argv[1:]:verify(p)
