#!/usr/bin/env python3
"""Read exact projection representatives from trans6reps.cpp stdout; verify cocycle covering and constant covariance."""
from itertools import combinations
from collections import Counter
import sys
E=tuple(range(6));P=list(combinations(range(6),2))
mul=lambda p,q:tuple(p[q[i]] for i in range(6));inv=lambda p:tuple(p.index(i) for i in range(6));par=lambda n:n.bit_count()%2
act=lambda p,w:sum(1<<p[i] for i in range(6) if w>>i&1)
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
def nullbasis(rows,n):
 A={}
 for x in rows:
  for i,r in sorted(A.items()):
   if x>>i&1:x^=r
  if not x:continue
  i=(x&-x).bit_length()-1
  for j,r in list(A.items()):
   if r>>i&1:A[j]=r^x
  A[i]=x
 return [1<<j|sum(1<<i for i,r in A.items() if r>>j&1) for j in range(n) if j not in A]
def symbolic_lifts(gs):
 m=5*len(gs);X={E:(0,)*6};Q=[E];eq=[]
 syms=[(0,*[1<<(5*k+i) for i in range(5)]) for k in range(len(gs))]
 for p in Q:
  for g,s in zip(gs,syms):
   h=mul(p,g);ip=inv(p);v=tuple(X[p][i]^s[ip[i]] for i in range(6));v=tuple(a^v[0] for a in v)
   if h not in X:X[h]=v;Q.append(h)
   else:eq.extend(a^b for a,b in zip(X[h],v))
 Z=nullbasis(eq,m);V=basis(sum(par((1<<t)&((1<<i)^(1<<g.index(i))^1^(1<<g.index(0))))<<(5*k+i-1) for k,g in enumerate(gs) for i in range(1,6)) for t in range(6));W=basis(V+Z);assert len(W)==len(Z) and W[:len(V)]==V
 return X,W[len(V):]
def irreducible(G,H):
 rem=set(P)
 while rem:
  i,j=min(rem);orb={tuple(sorted((p[i],p[j]))) for p in G};rem-=orb
  if not any(tuple(sorted((p[i],p[j])))==(i,j) and par(s&((1<<i)|(1<<j))) for p,s in H):return False
 return True
CERT=[(0,0,16),(2,42,2),(5,50,3),(6,20,2),(7,26,3),(9,62,2),(22,26,7),(23,42,5),(24,54,5),(26,26,2),(28,54,2),(30,24,3),(33,14,3),(34,0,5),(35,40,2),(36,52,3),(39,24,3),(45,26,3),(48,44,7),(49,16,2),(50,6,3),(51,54,3),(54,30,5),(56,44,5),(58,30,2),(65,42,3),(67,14,2),(69,44,5),(70,54,3),(71,6,7),(74,34,2),(75,14,5),(86,40,2),(89,50,5),(93,34,3),(98,52,2),(99,56,5),(115,44,9),(119,52,7)]
def check(G,H):
 H=set(H);W={}
 for k,s,w in CERT:
  p=G[k];q=inv(p);t=act(q,s);t^=63 if t&1 else 0
  S={(p,s),(q,t)};assert S<=H and not S&W.keys()
  for A in S:W[A]=w
 assert W[(E,0)]==16
 for i,j in [(i,j) for i in range(6) for j in range(i,6)]:
  c=Counter()
  for (p,s),w in W.items():
   u,v=sorted((p[i],p[j]));c[u,v]+=w*(-1)**par(s&((1<<u)^(1<<v)))
  assert {k:v for k,v in c.items() if v}==({(k,k):40 for k in range(6)} if i==j else {})
if __name__=='__main__':
 irr=[];cnt=0;nc=0
 for l in sys.stdin:
  o,*words=l.split();gs=[tuple(map(int,s)) for s in words];X,Z=symbolic_lifts(gs);G=sorted(X);assert len(G)==int(o) and len({p[0] for p in G})==6;nc+=1;cnt+=2**len(Z)
  for ep in span(Z):
   H=[(p,sum(par(e&ep)<<i for i,e in enumerate(X[p]))) for p in G]
   if irreducible(G,H):
    irr.append((int(o),ep));print('irreducible',o,words,ep)
    if int(o)==120:check(G,H)
 assert nc==16 and cnt==36 and irr==[(120,38),(48,129),(24,225)],(cnt,irr)
 print('PASS 16 projection classes,',cnt,'covering sign gauges, 3 irreducible; order-120 exact anchor 2/5')
