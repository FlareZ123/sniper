"""Independent exact replay of adaptive a-gap H4[S=4] branch certificates.
No LP optimization, eigenvalue calls or numerical acceptance tests.
Uses guarded residual phase check instead of the C++ phase-square engine.
"""
from root_lp4 import ROOTS,decode,typ,cost,automaton,occupancy,D,SCALE
from global_tail import universe,functional,sp,g
from gap_kraft import exact_rows
from agap_split4 import exact_split
from path_cuts4 import PathCuts
from extended4 import extend
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from pathlib import Path
import gzip,json,sys
@lru_cache(maxsize=180000)
def _phase(C):return functional([w for w in C if 'a' in w],2)
def phase(C):return _phase(tuple(sorted(C)))
def unit(n,L):return tuple(int(i in L) for i in range(n))
def check(path):
 d=json.load(gzip.open(path,'rt'));k,o=d['root'],d['ori'];ids,B,_=ROOTS[k];base=list(map(decode,ids));base=[w[::-1] for w in base] if o else base
 assert B==g(4,4)-1-sum(map(cost,base)),(k,o,B,base)
 if d.get('stats',{}).get('base_conflict'):
  assert not phase(base);return True
 assert base==d['base'] and B==d['B'] and phase(base)
 T=B+1;V=d['V'];n=len(V);allmask=(1<<n)-1;c=list(map(cost,V));base_types={typ(w) for w in base if 1<=typ(w)[0]<=2}
 expected=[w for w in universe(4,4) if typ(w)[1]>=2 and typ(w) not in base_types and phase(base+[w])]
 assert V==expected,('candidate cover',k,o,len(V),len(expected))
 rows=list(map(tuple,d['rows']));rhs=d['rhs'];tags=d['tags'];bad=list(map(lambda x:int(x,16),d['bad']))
 assert len(rows)==len(rhs)==len(tags) and len(bad)==n
 assert all(len(r)==n and all(isinstance(a,int) and a>=0 for a in r) and isinstance(b,int) and b>=0 for r,b in zip(rows,rhs))
 assert all(not bad[i]>>i&1 and bad[i]&~allmask==0 for i in range(n))
 assert all(bool(bad[i]>>j&1)==bool(bad[j]>>i&1) for i,j in combinations(range(n),2))
 E=automaton(base+V);terms=occupancy(base,V,kmax=1);terms2=None;verified=[];edge_cache={}
 def edge(i,j):
  i,j=sorted((i,j));key=(i,j)
  if key in edge_cache:return edge_cache[key]
  ok=typ(V[i])[0]<=2 and typ(V[i])==typ(V[j]) or not phase(base+[V[i],V[j]])
  if not ok:ok=any(r[i]+r[j]>b for r,b in verified)
  if ok:edge_cache[key]=True
  return ok
 for r,b,t in zip(rows,rhs,tags):
  tag=t[0]
  if tag=='type':
   _,a,s=t;assert (a in (1,2) and r==unit(n,[i for i,w in enumerate(V) if typ(w)==(a,s)]) and b==1)
  elif tag=='pressure':
   _,xs,ys,q=t;x=F(xs);y=F(ys);assert 0<x<1 and 0<y<=1 and len(q)==len(E) and all(isinstance(a,int) and a>0 for a in q)
   assert all(y*sum(x**k*q[j] for k,j in ed)<=q[i] for i,ed in enumerate(E))
   mass=lambda w:x**typ(w)[0]*y**typ(w)[1]
   assert b==int(SCALE*(1-sum(mass(w) for w in base))) and r==tuple(int(SCALE*mass(w)) for w in V)
  elif tag=='slot':
   key=tuple(t[1][0]),t[1][1];dd=terms[key];rr=[0]*n
   for m,a in dd.items():
    if m.bit_count()==1:rr[m.bit_length()-1]=a
   assert r==tuple(rr) and b==1-dd.get(0,0)
  elif tag=='pair':
   _,i,j=t;assert edge(i,j) and r==unit(n,[i,j]) and b==1
  elif tag=='b-gap':
   _,e,t0=t;rr=exact_rows(V,F(e,20),F(t0,20),[w for w in base if 'a' in w],scale=SCALE)
   assert any(r==tuple(s) and b==bb for s,bb in rr)
  elif tag=='clique':
   G=t[1];assert len(G)==len(set(G)) and all(edge(i,j) for i,j in combinations(G,2)) and r==unit(n,G) and b==1
  elif tag=='prod':
   if terms2 is None:terms2=occupancy(base,V,kmax=2)
   key=tuple(t[1][0]),t[1][1];dd=terms2[key];rr=[0]*n;bb=1-dd.get(0,0)
   for m,a in dd.items():
    if m.bit_count()==1:rr[m.bit_length()-1]+=a
   masks=[int(m,16) for m in t[2]];assert len(masks)==len(set(masks))
   for m in masks:
    assert m.bit_count()==2 and m in dd;i=(m&-m).bit_length()-1;j=(m^(1<<i)).bit_length()-1;a=dd[m];rr[i]+=a;rr[j]+=a;bb+=a
   assert r==tuple(rr) and b==bb
  else:raise ValueError(('unknown row',tag))
  verified.append((r,b))
 for i in range(n):
  for j in range(i+1,n):
   if bad[i]>>j&1:assert edge(i,j),('bad edge',i,j)
 H=0
 if d.get('extended'):
  from global_tail import residual_graph,HIT,data
  P=PathCuts(base,V);ext=extend(P);H=P.hit;assert d['aux']==H and d['ext']==len(ext)
  starts,adj=residual_graph(P.W,2);startset={(min(i,j),max(i,j),P.idx[t]) for i,j,t in starts}
  edset={(P.idx[u],P.idx[t],i) for u,ed in adj.items() for i,t in ed}
  for u,v,g0 in P.edges:
   G=P.groups[g0]
   if G:assert all((u,v,i+P.nb) in edset for i in G)
   else:assert any((u,v,i) in edset for i in range(P.nb))
  for u,GG in P.starts:
   groups=[P.groups[g0] for g0 in GG if P.groups[g0]]
   if not groups:assert any(i<P.nb and j<P.nb and t==u for i,j,t in startset)
   elif len(groups)==1:
    assert all(any((min(i+P.nb,j),max(i+P.nb,j),u) in startset for j in range(P.nb)) for i in groups[0])
   else:
    assert len(groups)==2 and all((min(i,j)+P.nb,max(i,j)+P.nb,u) in startset for i in groups[0] for j in groups[1])
  for G in P.groups:
   assert not G or len({P.slots[i+P.nb] for i in G})==1
  rows=[r+(0,)*H for r in rows]+[tuple(r.get(i,0) for i in range(n+H)) for r,b,tag in ext]
  rhs=rhs+[b for r,b,tag in ext]
 aux=H;tree=d['tree'];seen=set()
 def visit(idx,one,zero,ex):
  assert 0<=idx<len(tree) and idx not in seen;seen.add(idx);t=tree[idx];assert t['id']==idx
  for i in range(n):
   if one>>i&1:zero|=bad[i]
  assert int(t['one'],16)==one and int(t['zero'],16)==zero
  assert json.dumps(t.get('extra',[]),sort_keys=True)==json.dumps([tag for r,b,tag in ex],sort_keys=True)
  kind=t['kind'];children=t.get('children',[]);assert (one&zero)==0 or kind=='pair'
  if kind=='pair':assert one&zero and not children;return True
  if kind=='phase':assert not phase(base+[V[i] for i in range(n) if one>>i&1]) and not children;return True
  R=rows+[r for r,b,tag in ex];B0=rhs+[b for r,b,tag in ex]
  if kind=='row':
   k=t['row'];assert sum(R[k][i] for i in range(n) if one>>i&1)>B0[k] and not children;return True
  if kind in ('dual','fix'):
   lam=t['lam'];assert len({i for i,l in lam})==len(lam) and all(0<=i<len(R) and isinstance(l,int) and l>=0 for i,l in lam)
   red=[D*z for z in c]+[0]*aux;u=0
   for k,l in lam:
    u+=B0[k]*l
    for i,a in enumerate(R[k]):red[i]-=a*l
   u+=sum(red[i] for i in range(n) if one>>i&1)+sum(max(0,a) for a in red[n:])
   G=t['groups'];free=[i for i in range(n) if not ((one|zero)>>i&1)]
   assert sorted(i for H in G for i in H)==free and all(H for H in G)
   assert all(bad[i]>>j&1 for H in G for i,j in combinations(H,2))
   u+=sum(max([0]+[red[i] for i in H]) for H in G);assert u==int(t['U'])
   slack=u-D*T
   if kind=='dual':assert slack<0 and not children;return True
   assert slack>=0 and len(children)==1
   yes=0;no=0
   for H in G:
    M=max([0]+[red[i] for i in H])
    for i in H:
     if M-red[i]>slack:no|=1<<i
    if M>0:
     i=max(H,key=lambda i:red[i]);second=max([0]+[red[j] for j in H if j!=i])
     if M-second>slack:yes|=1<<i
   assert yes==int(t['yes'],16) and no==int(t['no'],16) and yes|no
   return visit(children[0],one|yes,zero|no,ex)
  if kind=='collision':
   L=t['support'];assert len(set(L))==len(L) and not phase(base+[V[i] for i in L]) and len(children)==1
   return visit(children[0],one,zero,ex+((unit(n,L),len(L)-1,('collision',tuple(L))),))
  if kind=='spectral':
   rr=t['rows'];assert rr and len(rr)==len(children);_,q,S,u,_=rr[0]
   expected=exact_split(base,V,q,S,u,d=6)
   assert expected is not None and json.dumps(rr)==json.dumps([tag for r,b,tag in expected])
   ans=[visit(ch,one,zero,ex+(row,)) for ch,row in zip(children,expected)];return all(ans)
  if kind=='branch':
   i=t['var'];assert not ((one|zero)>>i&1) and len(children)==2
   a=visit(children[0],one|(1<<i),zero,ex);b=visit(children[1],one,zero|(1<<i),ex);return a and b
  if kind in ('cap','witness','unexpected'):assert not children;return False
  raise ValueError(kind)
 ans=visit(0,0,0,());assert len(seen)==len(tree) and ans==d['closed']
 return ans
if __name__=='__main__':
 for p in sys.argv[1:]:print(p,'VERIFIED' if check(p) else 'OPEN',flush=True)
