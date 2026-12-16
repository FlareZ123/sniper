#!/usr/bin/env python3
"""Exact edge-colored source-root generator and targeted repair mode.

Usage: deficit_colored_roots38.py k d [--repair] [--flows]
--repair retains all feasible scalar profiles but only generates source roots
where forgetting the off/bearing edge marking could be unsafe.
--flows writes nine integers per flow entry (new v7 format); omit for v5.
"""
from deficit_flow38 import sc,fastscreen
from collections import Counter,defaultdict
from functools import lru_cache
from itertools import combinations,permutations,product
from math import comb,factorial
import networkx as nx
import sys

def mask(S):return sum(1<<p for p in S)
def bits(n):
 while n:
  t=n&-n;yield t.bit_length()-1;n-=t
class Iso:
 def __init__(self):self.b=defaultdict(list)
 def add(self,G):
  key=nx.weisfeiler_lehman_graph_hash(G,node_attr='c',edge_attr='e',iterations=3)
  b=self.b[key]
  if any(nx.is_isomorphic(G,F,node_match=lambda a,b:a['c']==b['c'],edge_match=lambda a,b:a['e']==b['e']) for F in b):return False
  b.append(G);return True
def sources(k,profile,min_tight):
 (a,b,q,w0,h),types,Q,D,S,DM=profile
 types=tuple(sorted(types,key=lambda t:(-t[2],-t[3],-t[4],-t[1],-t[0])))
 V=sum(t[4] for t in types);U=sum(t[3] for t in types);min_vtight=max(0,min_tight-U)
 zeros=[0]*b;used=[0]*k;A=[]
 offIso=[Iso() for _ in range(h+1)]
 def off_graph():
  G=nx.Graph()
  for i in range(b):G.add_node(i,c='z')
  for j,m in enumerate(A):
   G.add_node(k+j,c=str(types[j]));G.add_edges_from(((i,k+j) for i in bits(m) if i<b),e='off')
  return G
 def off(j,nzero,nsingle):
  if j and not offIso[j].add(off_graph()):return
  if j==h:
   if nzero!=b:return
   yield tuple(A),nsingle;return
  r,w,z,u,v=types[j]
  for new in range(max(0,z-nzero),min(z,b-nzero)+1):
   for old in combinations(range(nzero),z-new):
    zset=tuple(old)+tuple(range(nzero,nzero+new));rows=zset+tuple(range(b+nsingle,b+nsingle+u));m=mask(rows)
    if nsingle+u>a or any(zeros[i]==3 for i in zset):continue
    if any(used[i]&m for i in rows):continue
    if nzero+new+sum(t[2] for t in types[j+1:])<b:continue
    for i in rows:used[i]|=m^(1<<i)
    for i in zset:zeros[i]+=1
    A.append(m);yield from off(j+1,nzero+new,nsingle+u);A.pop()
    for i in zset:zeros[i]-=1
    for i in rows:used[i]^=m^(1<<i)
 row=[7<<(3*i) for i in range(k)]
 L=mask([3*i for i in range(b,b+a)]+[3*i+t for i in range(b+a,k) for t in (0,1)])
 w=(w0,)+tuple(t[1] for t in types)
 @lru_cache(None)
 def center_match(inc):
  matches=[-1]*k;slots=[j for j,t in enumerate(w) for _ in range(t)]
  assert len(slots)==k
  def augment(i,seen):
   for s,j in enumerate(slots):
    if j not in inc[i] or (seen>>s)&1:continue
    ss=seen|(1<<s)
    if matches[s]<0 or augment(matches[s],ss):matches[s]=i;return True
   return False
  return all(augment(i,0) for i in sorted(range(k),key=lambda i:len(inc[i])))
 n_off=0;n_att=0
 groups=[]
 for t in dict.fromkeys(types):groups.append(tuple(j for j,x in enumerate(types) if x==t))
 pcount=1
 for g in groups:pcount*=factorial(len(g))
 tables=None
 if pcount*(1<<h)<=2000000:
  tables=[]
  for pp in product(*(permutations(g) for g in groups)):
   perm=[0]*h
   for g,p in zip(groups,pp):
    for i,j in zip(g,p):perm[i]=j
   lookup=[0]*(1<<h)
   for m in range(1,1<<h):
    u=m&-m;lookup[m]=lookup[m-u]|(1<<perm[u.bit_length()-1])
   tables.append(lookup)
 for offm,nsingle in off(0,0,0):
  n_off+=1;att=[-1]*h;cnt=[0]*k
  js=[j for j,t in enumerate(types) if t[4]]
  offrow=[sum(1<<j for j,m in enumerate(offm) if m>>i&1) for i in range(b+a)]
  zero_key=sorted(offrow[:b])
  autom=[tab for tab in tables if sorted(tab[m] for m in offrow[:b])==zero_key] if tables is not None else None
  keys=set();finalIso=Iso()
  def novel():
   if autom is not None:
    attachrow=[0]*k
    for j in js:attachrow[att[j]]|=1<<j
    key=min((tuple(sorted((tab[offrow[i]],tab[attachrow[i]]) for i in range(b,b+a))),tuple(sorted(tab[attachrow[i]] for i in range(b+a,k)))) for tab in autom)
    if key in keys:return False
    keys.add(key);return True
   G=nx.Graph();G.add_node(k,c='fixed L')
   for i in range(k):
    G.add_node(i,c='z' if i<b else 's' if i<b+a else 't')
    if i>=b+a:G.add_edge(i,k,e='L')
   for j,t in enumerate(types):
    G.add_node(k+j+1,c=str(t));G.add_edges_from(((i,k+j+1) for i in bits(offm[j])),e='off')
    if att[j]>=0:G.add_edge(att[j],k+j+1,e='bearing')
   return finalIso.add(G)
  def attach(pos,ntight,nsg,vt):
   nonlocal n_att
   if vt+len(js)-pos<min_vtight:return
   if pos==len(js):
    if sum(min(t[1],t[3]+int(att[j]>=b+a)) for j,t in enumerate(types))<min_tight:return
    inc=[tuple(([0] if i>=b+a and w0 else [])+[p+1 for p in range(h) if ((offm[p]>>i)&1) or att[p]==i]) for i in range(k)]
    if any(not x for x in inc) or not center_match(tuple(inc)):return
    n_att+=1
    if not novel():return
    H=[0]*h
    for i in range(b):
     js2=[p for p in range(h) if offm[p]>>i&1]
     for p,pair in zip(js2,((0,1),(0,2),(1,2))):H[p]|=mask(3*i+x for x in pair)
    for i in range(b,b+a):
     for p in range(h):
      if offm[p]>>i&1:H[p]|=mask((3*i+1,3*i+2))
    seen=Counter()
    for p,i in enumerate(att):
     if i<0:continue
     t=seen[i];seen[i]+=1;pair=(0,t+1) if i<b+a else (t,2);H[p]|=mask(3*i+x for x in pair)
    assert all(H[p].bit_count()==2*types[p][0] for p in range(h))
    lines=(L,*H)
    if any((x&y).bit_count()>1 for x,y in combinations(lines,2)):return
    rr=[sum((x&y).bit_count()==2 for x in lines) for y in row]
    if min(rr)<1:return
    P=sum(comb(r,2) for r in rr);zz=rr.count(1)
    if P>comb(h+1,2) or a>comb(h+1,2)-P+zz:return
    yield lines,types;return
   j=js[pos];m=offm[j]
   candidates=tuple(range(b,b+nsg))+((b+nsg,) if nsg<a else ())+tuple(range(b+a,b+a+ntight))+((b+a+ntight,) if ntight<q else ())
   for i in candidates:
    if cnt[i]>=2 or m>>i&1 or used[i]&m:continue
    if i<b+a and V-min_vtight<=pos-vt:continue
    att[j]=i;cnt[i]+=1;used[i]|=m
    for v in bits(m):used[v]|=1<<i
    yield from attach(pos+1,max(ntight,i-b-a+1),max(nsg,i-b+1) if i<b+a else nsg,vt+(i>=b+a))
    for v in bits(m):used[v]^=1<<i
    used[i]^=m;cnt[i]-=1;att[j]=-1
  yield from attach(0,0,nsingle,0)
 print('off-iso',n_off,'att-candidates',n_att,file=sys.stderr,flush=True)
def main(k,d,repair=False,write_flows=False):
 _,P=sc(k,d,2*k-d);_,fl=fastscreen(P,k,d)
 data=[(p,f) for p,f in zip(P,fl) if f]
 print(k,d,len(data),flush=True)
 for i,(p,f) in enumerate(data):
  a,b,q,w0,h=p[0];Q,delta,S,D=p[2:];T=tuple(sorted(p[1],key=lambda t:(-t[2],-t[3],-t[4],-t[1],-t[0])))
  min_tight=min(sum(m[j] for j in (2,5,8)) for m in f)
  U=sum(t[3] for t in T);V=sum(t[4] for t in T)
  danger=a>=2 and V-min_tight+U>=2 and any(t[3] and t[4] for t in T)
  rr=list(sources(k,p,min_tight)) if not repair or danger else []
  print('profile',i,'repair',danger,'roots',len(rr),'min-tight',min_tight,file=sys.stderr,flush=True)
  print(a,b,q,w0,h,Q,S,D,len(rr),len(f) if write_flows else 0)
  for t in T:print(*t)
  if write_flows:
   for m in sorted(f):print(*m)
  for L,_ in rr:print(*L)
  sys.stdout.flush()
if __name__=='__main__':main(*map(int,sys.argv[1:3]),'--repair' in sys.argv,'--flows' in sys.argv)
