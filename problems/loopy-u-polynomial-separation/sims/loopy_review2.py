#!/usr/bin/env python3
"""Independent exact enumeration of A105's two loopy Outlook candidates.
No imports of A105's code; construct vertices as labeled mathematical tuples.
"""
from itertools import combinations, permutations, product
from collections import Counter, defaultdict
from math import prod

def sign(xs):
 return sum(a>b for a,b in combinations(xs,2))%2

def base4(s):
 I=set(range(4)); D=list(combinations(range(4),2)); R=[('R',i) for i in sorted(I)]
 P={d:('P',)+d for d in D}; T={d:('T',)+d for d in D}
 V=R+list(P.values())+list(T.values()); E=set()
 def edge(u,v): E.add(frozenset((u,v)))
 for d in D:
  for i in d: edge(R[i],P[d]); edge(R[i],T[d])
  edge(P[d],P[tuple(sorted(I-set(d)))])
  for e in D:
   a,b=set(d),set(e)
   if len(a&b)==1:
    w=tuple(next(iter(t)) for t in (a&b,a-b,b-a,I-(a|b)))
    if sign(w)==s: edge(P[d],T[e])
 assert len(V)==16 and len(E)==39
 return V,E

def base5(s):
 I=set(range(5)); D=list(combinations(range(5),2)); R=[('R',i) for i in sorted(I)]
 P={d:('P',)+d for d in D}; cyc=[(0,)+tail for tail in permutations(range(1,5)) if tail[0]<tail[-1] and sign((0,)+tail)==s]
 H=[('H',)+c for c in cyc]; V=R+list(P.values())+H; E=set()
 for d in D:
  for i in d:E.add(frozenset((R[i],P[d])))
 for c,h in zip(cyc,H):
  for i in range(5): E.add(frozenset((h,P[tuple(sorted((c[i],c[(i+1)%5])))])))
 assert len(V)==21 and len(E)==50
 return V,E

def append_decoration(V,E,i,name):
 root=('R',i)
 if name=='none':return
 if name.startswith('path'):
  n=int(name[-1]); edges=[(j,j+1) for j in range(n)]
 elif name=='triangle':n=2;edges=[(0,1),(1,2),(2,0)]
 elif name.startswith('star'):
  n=int(name[-1]);edges=[(0,j) for j in range(1,n+1)]
 vs=[root]+[('D',i,j) for j in range(1,n+1)];V.extend(vs[1:]);E.update(frozenset((vs[u],vs[v])) for u,v in edges)

def graph4(s,decorations=('none','path2','triangle','star3')):
 V,E=base4(s)
 for i,d in enumerate(decorations):append_decoration(V,E,i,d)
 return V,E

def graph5(s,decorations=('none','path1','path2','path3','star3')):
 V,E=base5(s)
 for i,d in enumerate(decorations):append_decoration(V,E,i,d)
 return V,E

def adj(V,E):
 A={v:set() for v in V}
 for e in E:
  u,v=e;A[u].add(v);A[v].add(u)
 return A

def connected_components(A,excluded=()):
 rem=set(A)-set(excluded);out=[]
 while rem:
  stack=[rem.pop()];c=set(stack)
  while stack:
   for v in A[stack.pop()]&rem:rem.remove(v);c.add(v);stack.append(v)
  out.append(c)
 return out

def permute_base4(v,p):
 return (v[0],)+tuple(sorted(p[i] for i in v[1:]))
def permute_base5(v,p):
 a=tuple(p[i] for i in v[1:]);
 if v[0]!='H':return (v[0],)+tuple(sorted(a))
 j=a.index(0);a=a[j:]+a[:j]; b=(0,)+a[:0:-1]
 return ('H',)+min(a,b)

def check_parity():
 for m,base,f in [(4,base4,permute_base4),(5,base5,permute_base5)]:
  for s in (0,1):
   V,E=base(s)
   for p in permutations(range(m)):
    W,F=base(s^sign(p));assert {f(v,p) for v in V}==set(W)
    assert {frozenset(f(v,p) for v in e) for e in E}==F
 print('all 288 parity transports PASS')

def complement(s,p,b,distinct=True):
 V,E=graph4(s);assert len(V)==23 and len(E)==47
 roots=[('R',i) for i in range(4)];A=adj(V,E);Cs=connected_components(A,roots)
 assert sorted(map(len,Cs))==[1,1,1,2,2,4,4,4]
 # Enumerate literal conditional component colorings. Base 24 encodes each
 # unique color-class count; no digit can exceed 23.
 rad=24; units=[rad**i for i in range(4)];inv=[pow(z,-1,p) for z in b];d=[z*pow(z-1,-1,p)%p for z in b]
 Fs=[]
 for C in Cs:
  C=sorted(C); Es=[tuple(e) for e in E if e&set(C)]
  Fs.append((C,Es))
 totals=0
 for r in (permutations(range(4)) if distinct else product(range(4),repeat=4)):
  fixed=dict(zip(roots,r));pol={sum(units[i] for i in r):1}
  for C,Es in Fs:
   part=defaultdict(int)
   for a in product(range(4),repeat=len(C)):
    f=fixed|dict(zip(C,a));key=sum(units[i] for i in a)
    w=prod(inv[f[u]] for u,v in Es if f[u]==f[v])
    part[key]=(part[key]+w)%p
   nxt=defaultdict(int)
   for i,x in pol.items():
    for j,y in part.items():nxt[i+j]=(nxt[i+j]+x*y)%p
   pol=nxt
  table=[[pow(d[i],n,p)*pow(b[i],n*(n-1)//2,p)%p for n in range(24)] for i in range(4)]
  for k,w in pol.items():
   count=0
   for i in range(4):k,n=divmod(k,rad);count+=n;w=w*table[i][n]%p
   assert k==0 and count==23
   totals=(totals+w)%p
 return totals

def core(A):
 C=set(A)
 while True:
  dead={v for v in C if len(A[v]&C)<2}
  if not dead:return C
  C-=dead

def signature(X):
 V,E=X;A=adj(V,E);C=core(A); deg={v:len(A[v]&C) for v in C}
 # recover isolated, endpoint/center rooted tree distinction by degrees and
 # component sizes outside the core, incident to root.
 return C,deg,{v:sorted(len(c) for c in connected_components(A,C) if A[v]&c) for v in C}

def test_smaller():
 # Four-root 21-vertex and five-root 29-vertex variant. The roots are
 # recovered by degrees internal to core; tree signatures recover labels.
 for s in (0,1):
  for g,n,m,rd in [(graph4(s,('none','path1','path2','star2')),21,44,6),(graph5(s,('none','path1','path2','star2','path3')),29,58,4)]:
   V,E=g;assert (len(V),len(E))==(n,m);C,deg,D=signature(g)
   roots={('R',i) for i in range(4 if n==21 else 5)}
   assert {v for v in C if deg[v]==rd}==roots
   assert len({tuple(D[v]) for v in roots})==len(roots)
   assert len(connected_components(adj(V,E)))==1
 print('smaller 4/5-root core/decoration certificates PASS')

def build_chain(word, m):
 V=[]; E=set(); anchors=[('A',i) for i in range(len(word))];V.extend(anchors)
 for i in range(1,len(word)):E.add(frozenset((anchors[i-1],anchors[i])))
 for i,s in enumerate(word):
  W,F=(graph4(s,('none','path1','path2','star2')) if m==4 else graph5(s,('none','path1','path2','star2','path3')))
  tag=lambda v: ('B',i)+v
  V.extend(map(tag,W)); E.update(frozenset(map(tag,e)) for e in F)
  for j in range(m):E.add(frozenset((anchors[i],tag(('R',j)))))
  for j in range(int(i==0)):
   w=('L',i,j);V.append(w);E.add(frozenset((anchors[i],w)))
 return V,E

def test_chain():
 for m in (4,5):
  for k in (2,3,4):
   for word in product((0,1),repeat=k):
    V,E=build_chain(word,m);A=adj(V,E)
    assert len(V)==(22 if m==4 else 30)*k+1
    assert len(E)==(49 if m==4 else 64)*k
    assert max(map(len,A.values()))==(9 if m==4 else 7)
    if m==4:
     recovered={v for v in V if sum(len(A[u])>=7 for u in A[v])==4}
    else:
     recovered={v for v in V if len(A[v])>=6 and sum(len(A[u])>=6 for u in A[v])>=2}
    assert recovered=={('A',i) for i in range(k)}
    assert len(connected_components(A))==1
    if m==5:
     col={V[0]:0};stack=[V[0]]
     while stack:
      v=stack.pop()
      for u in A[v]:
       if u in col:assert col[u]!=col[v]
       else:col[u]=1-col[v];stack.append(u)
 print('all 56 tagged short chain graphs PASS')

if __name__=='__main__':
 check_parity();test_smaller();test_chain()
 for p in (7,11,1000003):
  x=[complement(s,p,(2,3,4,5)) for s in (0,1)]
  print('complement distinct-root residues',p,x,(x[0]-x[1])%p,flush=True)
 assert x==[623343,122715]
 full=[complement(s,7,(2,3,4,5),False) for s in (0,1)]
 assert full==[3,6]
 print('full modulo-7 residues',full,'difference',(full[0]-full[1])%7)

