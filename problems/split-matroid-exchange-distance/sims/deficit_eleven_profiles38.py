#!/usr/bin/env python3
"""Exact profile and paired-line root generator for deficit d.
Python 3 + NetworkX 3.6.1 (colored graph isomorphism).
"""
from math import comb
from collections import Counter
from functools import lru_cache

def sc(k,d,cap):
 P=[]
 for b in range(d//2+1):
  a=d-2*b;q=k-a-b
  if q<0 or 2*q+a!=2*k-d: continue
  for w0 in range(q//2+1):
   if w0 and q<3:continue
   W=k-w0
   types=[(r,w,z,u,v) for r in range(3,cap//2+1) for w in range(1,r//2+1) for v in range(2) for u in range(min(a,r-v)+1) for z in [r-u-v] if 0<=z<=b]
   # q0=L augmented, no requirement selected; source total P no missing row
   def rec(start,t,W,Z,U,V,pair,Q,NP):
    if W==0:
     h=len(t);m=h+1;Q=q+Q;D=3*k-Q
     S=min(comb(m,2)-3*k+2*D,(comb(m,2)-3*k+4*D)//2)
     if S<a or Z<b or Q<2*k or Q>3*k: return
     # at most 2(a+q) L-bearing pairs, tight centers must be some of them
     if V<q-w0:return
     # number of demand L points upper given required tight centers
     nd=sum(1 for r,w,z,u,v in t if v and w>=2)
     # source L-bearing count <= V, at least q-w0 must involve tight row centered
     Dmax=U+V-max(0,q-w0-nd)
     if Dmax<0:raise ValueError('bad Dmax')
     # rows not on selected L? for w0=0 tight rows need one nonL each as centers
     P.append(((a,b,q,w0,h),tuple(t),Q,D,S,Dmax))
     return
    for i in range(start,len(types)):
     r,w,z,u,v=types[i]
     if w>W or Z+z>3*b or U+u>a or V+v>2*(a+q) or pair+comb(z,2)>comb(b,2) or Q+r+q>3*k or NP+comb(r,2)>comb(k,2)-comb(q,2):continue
     rec(i,t+[types[i]],W-w,Z+z,U+u,V+v,pair+comb(z,2),Q+r,NP+comb(r,2))
   # quick scalar prefilter (if q nonnegative)
   rec(0,[],W,0,0,0,0,0,0)
 out=[]
 for p in P:
  a,b,q,w0,h=p[0]; Dmax=p[-1]
  if any(y[0][1]<=d-k+Dmax and b<=d-k+y[-1] for y in P):out.append(p)
 return P,out

from itertools import combinations
from collections import Counter
from functools import lru_cache
from math import comb

def mask(S):return sum(1<<p for p in S)
def bits(n):
 while n:
  t=n&-n;yield t.bit_length()-1;n-=t

def sources(k,profile):
 (a,b,q,w0,h),types,Q,D,S,DM=profile
 # normalize nonL line order by decreasing zero count, then others
 types=tuple(sorted(types,key=lambda t:(-t[2],-t[3],-t[4],-t[1],-t[0])))
 # normalize zero and single rows by first incidence of off-off pairs
 zeros=[0]*b; used=[0]*k; A=[]
 def off(j,nzero,nsingle):
  if j==h:
   if nzero!=b:return
   yield tuple(A),nsingle
   return
  r,w,z,u,v=types[j]
  # choose seen zeros and first new zeros.  For equal types, can permute lines,
  # but do not assume further symmetry.
  for new in range(max(0,z-nzero),min(z,b-nzero)+1):
   for old in combinations(range(nzero),z-new):
    zset=tuple(old)+tuple(range(nzero,nzero+new))
    rows=zset+tuple(range(b+nsingle,b+nsingle+u));m=mask(rows)
    if nsingle+u>a or any(zeros[i]==3 for i in zset):continue
    if any(used[i]&m for i in rows):continue
    if j and types[j]==types[j-1] and m<=A[-1]:continue  # canonical sorted same-type lines; see proof
    # enough remaining zero slots to cover unseen rows
    if nzero+new+sum(t[2] for t in types[j+1:])<b:continue
    for i in rows:used[i]|=m^(1<<i)
    for i in zset:zeros[i]+=1
    A.append(m)
    yield from off(j+1,nzero+new,nsingle+u)
    A.pop()
    for i in zset:zeros[i]-=1
    for i in rows:used[i]^=m^(1<<i)
 # each point mask of a source row
 row=[7<<(3*i) for i in range(k)]
 L=mask([3*i for i in range(b,b+a)]+[3*i+t for i in range(b+a,k) for t in (0,1)])
 w=(w0,)+tuple(t[1] for t in types)
 # For off pairs there is unique zero/single hypergraph normalization; add L-bearing rows.
 @lru_cache(None)
 def center_match(inc):
  # DP on rows by line capacities; simpler repeated slot matching
  matches=[-1]*k
  slots=[j for j,t in enumerate(w) for _ in range(t)]
  assert len(slots)==k
  def augment(i,seen):
   for s,j in enumerate(slots):
    if j not in inc[i] or (seen>>s)&1:continue
    ss=seen|(1<<s)
    if matches[s]<0 or augment(matches[s],ss):
     matches[s]=i;return True
   return False
  return all(augment(i,0) for i in sorted(range(k),key=lambda i:len(inc[i])))
 for offm,nsingle in off(0,0,0):
  # off() retains used during yield, but mutating used in attachments must restore
  att=[-1]*h;cnt=[0]*k
  def attach(j,ntight,nsg):
   if j==h:
    # all selected witness centers can be assigned
    inc=[tuple(([0] if i>=b+a and w0 else [])+[p+1 for p in range(h) if ((offm[p]>>i)&1) or att[p]==i]) for i in range(k)]
    if any(not x for x in inc) or not center_match(tuple(inc)):return
    # normalize all point-pair choices within rows
    H=[0]*h
    for i in range(b):
     js=[p for p in range(h) if offm[p]>>i&1]
     for p,pair in zip(js,((0,1),(0,2),(1,2))):H[p]|=mask(3*i+x for x in pair)
    for i in range(b,b+a):
     for p in range(h):
      if offm[p]>>i&1:H[p]|=mask((3*i+1,3*i+2))
    seen=Counter()
    for p,i in enumerate(att):
     if i<0:continue
     t=seen[i];seen[i]+=1
     pair=(0,t+1) if i<b+a else (t,2)
     H[p]|=mask(3*i+x for x in pair)
    assert all(H[p].bit_count()==2*types[p][0] for p in range(h))
    lines=(L,*H)
    if any((x&y).bit_count()>1 for x,y in combinations(lines,2)):return
    # row pair-line intersection constraints and singleton count
    rr=[sum((x&y).bit_count()==2 for x in lines) for y in row]
    if min(rr)<1:return
    P=sum(comb(r,2) for r in rr)
    zz=rr.count(1)
    # stronger known singleton budget if selected L singleton points count a
    if P>comb(h+1,2) or a>comb(h+1,2)-P+zz:return
    yield lines,types
    return
   if not types[j][4]:yield from attach(j+1,ntight,nsg);return
   m=offm[j]
   candidates=tuple(range(b,b+nsg))+((b+nsg,) if nsg<a else ())+tuple(range(b+a,b+a+ntight))+((b+a+ntight,) if ntight<q else ())
   for i in candidates:
    if cnt[i]>=2 or m>>i&1 or used[i]&m:continue
    # no other L-bearing row per line; preserve adjacency
    att[j]=i;cnt[i]+=1;used[i]|=m
    for v in bits(m):used[v]|=1<<i
    yield from attach(j+1,max(ntight,i-b-a+1),max(nsg,i-b+1) if i<b+a else nsg)
    for v in bits(m):used[v]^=1<<i
    used[i]^=m;cnt[i]-=1;att[j]=-1
  yield from attach(0,0,nsingle)


"""Exact graph-isomorphism deduplication of normalized roots, preserving line types."""
import networkx as nx

def reduce(k,rr):
 buckets={};keep=[]
 for L,T in rr:
  G=nx.Graph();G.add_node(k,c='fixed L')
  for i,t in enumerate(T,1):G.add_node(k+i,c=str(t))
  for i in range(k):
   R=7<<(3*i);G.add_node(i,c='row'+str((L[0]&R).bit_count()))
   for j,l in enumerate(L):
    if (R&l).bit_count()==2:G.add_edge(i,k+j)
  key=nx.weisfeiler_lehman_graph_hash(G,node_attr='c',iterations=4)
  bucket=buckets.setdefault(key,[])
  if any(nx.is_isomorphic(G,F,node_match=lambda a,b:a['c']==b['c']) for F in bucket):continue
  bucket.append(G);keep.append((L,T))
 return keep

def patreduce(p,Z):
 T=tuple(sorted(p[1],key=lambda t:(-t[2],-t[3],-t[4],-t[1],-t[0])))
 buckets={};keep=[];b=p[0][1]
 for zz in Z:
  G=nx.Graph();G.add_nodes_from((i,{'c':'zero'}) for i in range(b));G.add_nodes_from((b+j,{'c':str(t)}) for j,t in enumerate(T))
  for i,m in enumerate(zz):G.add_edges_from((i,b+j) for j in bits(m))
  key=nx.weisfeiler_lehman_graph_hash(G,node_attr='c',iterations=4)
  bucket=buckets.setdefault(key,[])
  if any(nx.is_isomorphic(G,F,node_match=lambda a,b:a['c']==b['c']) for F in bucket):continue
  bucket.append(G);keep.append(zz)
 return keep

def main(k,d):
 import sys
 _,P=sc(k,d,2*k-d); R=[];ZZ=[]
 for i,p in enumerate(P):
  rr=list(sources(k,p));b=p[0][1];Z=sorted(set(tuple(sorted(mask(j for j,l in enumerate(L[1:]) if (l&(7<<(3*i))).bit_count()==2) for i in range(b))) for L,_ in rr))
  r=reduce(k,rr);z=patreduce(p,Z);R.append(r);ZZ.append(z)
  print('profile',i,'roots',len(rr),'->',len(r),'patterns',len(Z),'->',len(z),file=sys.stderr,flush=True)
 print(k,d,len(P))
 for p,rr,Z in zip(P,R,ZZ):
  a,b,q,w0,h=p[0];Q,delta,S,D=p[2:];T=tuple(sorted(p[1],key=lambda t:(-t[2],-t[3],-t[4],-t[1],-t[0])))
  print(a,b,q,w0,h,Q,S,D,len(rr),len(Z))
  for t in T:print(*t)
  for z in Z:print(*z)
  for L,_ in rr:print(*L)
if __name__=='__main__':
 import sys
 main(*map(int,sys.argv[1:3]))
