#!/usr/bin/env python3
"""Exact regular-projective paired-block census and 27 covariance certificates.
No external libraries or floating-point arithmetic.
"""
from itertools import permutations, combinations, combinations_with_replacement
from collections import Counter
from functools import lru_cache
from ast import literal_eval
from pathlib import Path
REPS=('10325476 23016745 45670123','10325476 23016745 45671032','10325476 23016745 45760132','10325476 23106754 45672310','10325476 23106754 45761023')
E=tuple(range(8)); mul=lambda p,q:tuple(p[q[i]] for i in range(8)); inv=lambda p:tuple(p.index(i) for i in range(8));act=lambda p,w:sum(1<<p[i] for i in range(8) if w>>i&1)
par=lambda n:n.bit_count()%2

def group(gs):
 S={E};todo=[E]
 for p in todo:
  for g in gs:
   h=mul(g,p)
   if h not in S:S.add(h);todo.append(h)
 return tuple(sorted(S))
def basis(xs):
 B={}
 for x in xs:
  while x:
   i=x.bit_length()-1
   if i in B:x^=B[i]
   else:B[i]=x;break
 return list(B.values())
def span(B):
 A=[0]
 for x in B:A += [x^y for y in A]
 return A
def rref(rows,n):
 A={}
 for x in rows:
  for i,r in sorted(A.items()):
   if x>>i&1:x^=r
  y=x&((1<<n)-1)
  if not y:
   assert not x>>n&1;continue
  i=(y&-y).bit_length()-1
  for j,r in list(A.items()):
   if r>>i&1:A[j]=r^x
  A[i]=x
 return A
def nullbasis(rows,n):
 A=rref(rows,n)
 return [1<<j|sum(1<<i for i,r in A.items() if r>>j&1) for j in range(n) if j not in A]
def cocycle(G,C):
 D={g:i for i,g in enumerate(G)};cb=basis(sorted(C));r=len(cb);mp={w:i for i,w in enumerate(span(cb))};eq=[]
 for i,g in enumerate(G):
  for j,h in enumerate(G):
   k=D[mul(g,h)]
   for b,w in enumerate(cb):eq.append((1<<(k*r+b))^(1<<(i*r+b))^(mp[act(inv(g),w)]<<(j*r)))
 Z=nullbasis(eq,len(G)*r)
 V=basis(sum(par((1<<t)&(w^act(inv(g),w)))<<(j*r+i) for j,g in enumerate(G) for i,w in enumerate(cb)) for t in range(8))
 W=basis(V+Z)
 assert len(W)==len(Z) and W[:len(V)]==V
 return cb,W[len(V):]
def norm(k,s):return k,s^(255 if s&1 else 0)
def mulg(G,A,B):
 k,s=A;h,t=B;return norm(G.index(mul(G[k],G[h])),s^act(G[k],t))
def invg(G,A):
 k,s=A;p=inv(G[k]);return norm(G.index(p),act(p,s))
def lifts(G,cb,ep):
 S=span(cb);r=len(cb);return {(k,s) for k,g in enumerate(G) for s in range(0,256,2) if all(par(s&w)==par((ep>>(k*r))&S.index(w)) for w in cb)}
@lru_cache(None)
def normalizers(G):
 S=set(G);ans=[]
 for q in permutations(range(1,8)):
  p=(0,*q);ip=inv(p)
  if all(mul(mul(p,g),ip) in S for g in G):ans.append(p)
 return ans

def census():
 allcases=[]
 for gi,w in enumerate(REPS):
  G=group([tuple(map(int,s)) for s in w.split()]);assert len(G)==8 and len({g[0] for g in G})==8
  invol=[J for J in G[1:] if mul(J,J)==E]
  for J in invol:
   pairs=sorted({tuple(sorted((g[0],g[J[0]]))) for g in G});assert len(pairs)==4 and len(set(sum((list(p) for p in pairs),[])))==8
   if J[0]!=min(h[0] for h in invol if any(aut[J[0]]==h[0] for aut in normalizers(G))):continue
   for even in [True,False]:
    ds=[sum((1<<i)+(1<<j) for k,(i,j) in enumerate(pairs) if m>>k&1) for m in range(16) if not even or not par(m)]
    C=[c for c in range(256) if all(not par(c&d) for d in ds)];cb,Z=cocycle(G,C)
    for ep in span(Z):
     H=lifts(G,cb,ep);k=G.index(J);s=next(s for h,s in H if h==k)
     i,j=pairs[0];assert i==0 and j==J[0]
     if not par(s&((1<<i)|(1<<j))):continue
     assert len(H)==(32 if even else 64)
     assert all(invg(G,A) in H for A in H)
     assert all(mulg(G,A,B) in H for A in H for B in H)
     allcases.append((gi,J[0],even,ep,cb,G,H))
 assert len(allcases)==36
 assert Counter(c[0] for c in allcases)=={0:9,1:10,2:10,3:2,4:5}
 return allcases

PAIRS=list(combinations(range(8),2)); SYM=list(combinations_with_replacement(range(8),2))
def orbit(G,seed,gens):
 S={seed};Q=[seed]
 for A in Q:
  for B in [invg(G,A)]+[mulg(G,A,g) for g in gens]+[mulg(G,g,A) for g in gens]:
   if B not in S:S.add(B);Q.append(B)
 return S

def offbasis(G,D,J):
 p=G[J[0]];s=J[1];seen=set();B=[]
 for i,j in PAIRS:
  if par(D[1]&((1<<i)|(1<<j))):continue
  q=tuple(sorted((p[i],p[j])));sg=(-1)**par(s&((1<<q[0])|(1<<q[1])))
  if q==(i,j) and sg<0:continue
  if (i,j) in seen:continue
  e={(i,j):1}
  if q!=(i,j):e[q]=sg
  seen.update([(i,j),q]);B.append(e)
 return B

def action(G,A,ij):
 p=G[A[0]];s=A[1];u,v=sorted((p[ij[0]],p[ij[1]]));return (u,v),(-1)**par(s&((1<<u)^(1<<v)))
def verify_weighted(G,H,seeds,gens,coeffs,pair=None):
 W={};used=set()
 for seed,c in zip(seeds,coeffs):
  S=orbit(G,seed,gens)
  assert S<=H and not S&used;used |= S
  assert c[0]>=abs(c[1])+abs(c[2])
  for A in S:W[A]=c
 assert W[(0,0)]==(2,0,0)
 if pair is not None:
  D,J=gens;assert D[0]==0 and D in H and J in H
  p=G[J[0]];s=J[1];assert mul(p,p)==E and act(p,s)^s==255
  assert mulg(G,D,J)==mulg(G,J,D)
  B=offbasis(G,D,J);assert len(B)==4 and all(len(e)==2 for e in B)
  U,V=B[pair[0]],B[pair[1]]
 for ij in SYM:
  for k in range(3):
   lhs=Counter()
   for A,w in W.items():
    uv,sg=action(G,A,ij);lhs[uv]+=sg*w[k]
   rhs=Counter()
   if ij[0]==ij[1]:
    if k==0:rhs.update({(i,i):4 for i in range(8)})
   elif pair is not None:
    u=U.get(ij,0);v=V.get(ij,0)
    x,y=[(4*u,4*v),(4*u,-4*v),(4*v,4*u)][k]
    for t,b in U.items():rhs[t]+=x*b
    for t,b in V.items():rhs[t]+=y*b
   assert {i:v for i,v in lhs.items() if v}=={i:v for i,v in rhs.items() if v},(ij,k,lhs,rhs)

def check_enlargement(cases):
 _,_,_,ep,cb,G,H=cases[22];H2=cases[23][6];assert G==cases[23][5] and H<=H2
 C=span(cb);M={m for m in combinations_with_replacement(range(8),4) if sum(1<<i for i in set(m) if m.count(i)%2) in C};cnt=0
 while M:
  m=min(M);w=sum(1<<i for i in set(m) if m.count(i)%2);O={};ok=True
  for g,p in enumerate(G):
   t=tuple(sorted(p.index(i) for i in m));s=par((ep>>(g*len(cb)))&C.index(w))
   if t in O and O[t]!=s:ok=False
   O[t]=s
  M-=O.keys()
  if not ok:continue
  cnt+=1
  for k,s in H2:
   p=G[k]
   for t,e in O.items():
    u=tuple(sorted(p[i] for i in t));w=sum(1<<i for i in set(u) if u.count(i)%2)
    assert u in O and O[u]==e^par(s&w)
 assert cnt==13

if __name__=='__main__':
 cases=census();data=literal_eval(Path(__file__).with_name('nonseparating_regular_agent35_data.txt').read_text())
 ids=set()
 for i,ep,rows in data['constant']:
  assert cases[i][3]==ep;G,H=cases[i][-2:];seeds=[a for a,w in rows];coeffs=[(w,0,0) for a,w in rows]
  verify_weighted(G,H,seeds,[],coeffs);ids.add(i)
 for i,ep,D,J,pair,seeds,coeffs in data['pointwise']:
  assert cases[i][3]==ep;G,H=cases[i][-2:]
  verify_weighted(G,H,seeds,[D,J],coeffs,pair);ids.add(i)
 check_enlargement(cases);assert 23 in ids;ids.add(22)
 assert len(ids)==27
 assert sorted(set(range(36))-ids)==[10,12,29,30,31,32,33,34,35]
 print('PASS 36 irreducible paired-block gauge representatives; 18 constant, 8 pointwise, 1 enlargement; 27 covered; 9 unresolved')
