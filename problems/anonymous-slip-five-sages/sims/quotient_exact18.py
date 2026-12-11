#!/usr/bin/env python3
"""Exact short-trade quotient and sharp L1 certificates, standard library only."""
from itertools import combinations, permutations, product
from collections import Counter
from fractions import Fraction
from anchor_cnf18 import P,PI,V,VI,SV,VS,trades,PROFILES
C=list(combinations(range(5),2))
A=((0,0,1,2,-3),(0,0,0,-2,2),(-1,0,0,0,1),(-2,2,0,0,0),(3,-2,-1,0,0))
F=[[A[p.index(a)][p.index(b)] for p in P] for a,b in C]
R=[[int(s in B)-int(s in D) for s in range(120)] for B,D in trades()]
M=[[int(v in SV[s]) for s in range(120)] for v in range(100)]
def unit_rank(rows):
 a=[list(r) for r in rows];rank=0;cols=set(range(len(a[0])))
 while rank<len(a):
  p=next(((i,j) for i in range(rank,len(a)) for j in sorted(cols) if abs(a[i][j])==1),None)
  if p is None:break
  i,j=p;a[i],a[rank]=a[rank],a[i]
  if a[rank][j]==-1:a[rank]=[-v for v in a[rank]]
  for i in range(rank+1,len(a)):
   x=a[i][j]
   if x:a[i]=[u-x*v for u,v in zip(a[i],a[rank])]
  cols.remove(j);rank+=1
 return rank,all(not any(r) for r in a[rank:])
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def quotient(r):
 z=[dot(r,f) for f in F];assert all(x%46==0 for x in z);return tuple(x//46 for x in z)
def matrix(q):
 B=[[0]*5 for _ in range(5)]
 for (a,b),x in zip(C,q):B[a][b]=x;B[b][a]=-x
 return B
# Signed symmetry orbit of a view weight: rotate and/or reverse the oriented
# k-cycle, permuting unused labels. Rotation has sign +, reversal sign -.
DUALS={3:(5,23,[('x01',-2),('031',-1),('301',-2)]),4:(9,46,[('x01',-41),('012',-3),('013',30),('014',19),('021',11),('041',35),('401',-22)]),5:(8,46,[('x01',5),('x02',22),('01x',2),('012',5),('014',-24),('02x',1),('023',-18),('024',-3)])}
def residual(k):
 d,b,seeds=DUALS[k];z=[0]*100;seen={}
 for w,t in seeds:
  v=tuple(-1 if a=='x' else int(a) for a in w)
  for shift,sign,out in product(range(k),(1,-1),permutations(range(k,5))):
   g=tuple((shift+sign*i)%k for i in range(k))+out
   i=VI[tuple(g[a] if a>=0 else a for a in v)];wgt=t*sign
   assert i not in seen or seen[i]==wgt
   seen[i]=wgt;z[i]=wgt
 cycle=list(range(k));pairs=list(zip(cycle,cycle[1:]+cycle[:1]));h=[d*sum(A[p.index(a)][p.index(b)] for a,b in pairs)+sum(z[v] for v in SV[s]) for s,p in enumerate(P)]
 assert max(map(abs,h))==b
 return d,b,h
if __name__=='__main__':
 assert all(dot(f,m)==0 for f in F for m in M)
 assert all(dot(r,m)==0 for r in R for m in M)
 assert all(sum(a)==0 for a in A)
 print('unit ranks M,R30,R40,R80:',[unit_rank(a) for a in (M,R[:30],R[:40],R)])
 assert unit_rank(M)==(75,True) and unit_rank(R)==(45,True)
 Q=[quotient(r) for r in R];assert not any(any(q) for q in Q[:40])
 # The long-orbit images are precisely the 20 oriented unit triangles.
 qt=set()
 for a,b,c in permutations(range(5),3):
  B=[[0]*5 for _ in range(5)]
  for u,v in ((a,b),(b,c),(c,a)):B[u][v]=1;B[v][u]=-1
  qt.add(tuple(B[u][v] for u,v in C))
 assert len(qt)==20 and set(Q[40:])|{tuple(-x for x in q) for q in Q[40:]}==qt
 print('quotient image: all 20 oriented unit triangles; rank 6')
 for k in (3,4,5):
  d,b,h=residual(k);print('dual',k,'bound',Fraction(46*k*d,b),'residual distribution',sorted(Counter(h).items()))
 # Minimum outside short span attained by every existing long seed.
 assert all(sum(abs(x) for x in r)==30 and any(q) for r,q in zip(R[40:],Q[40:]))
 # Exact color swaps and conflict orbits.
 def sig(m,H,N,g):return tuple(m[i] for i in g),sorted((tuple(h[i] for i in g),n) for h,n in zip(H,N))
 for a,b in [(432,448),(433,449),(434,447)]:assert sig(*PROFILES[a],(1,0,2))==sig(*PROFILES[b],(0,1,2))
 seen=set();counts=Counter()
 for g in P[1:]:
  k=len(set(SV[0])&set(SV[PI[g]]))
  if k and g not in seen:
   inv=tuple(g.index(i) for i in range(5));seen.update((g,inv));z=60 if g==inv else 120;counts[k,z]+=1
   print('edge orbit',''.join(map(str,g)),''.join(map(str,inv)),k,z)
 assert counts==Counter({(1,120):6,(1,60):5,(2,60):2,(2,120):1})
 print('PASS exact integer quotient, duals, orbits')

def parity(p):return (-1)**sum(p[i]>p[j] for i,j in C)
def mod_rank(rows,p):
 a=[[v%p for v in r] for r in rows];rank=0
 for j in range(len(a[0])):
  i=next((i for i in range(rank,len(a)) if a[i][j]),None)
  if i is None:continue
  a[i],a[rank]=a[rank],a[i];z=pow(a[rank][j],-1,p);a[rank]=[(z*v)%p for v in a[rank]]
  for i in range(rank+1,len(a)):
   x=a[i][j]
   if x:a[i]=[(u-x*v)%p for u,v in zip(a[i],a[rank])]
  rank+=1
 return rank

def orbit(r):
 out=set()
 for g,rev in product(P,(False,True)):
  t=[0]*120
  for p,v in zip(P,r):t[PI[tuple(g[a] for a in (p[::-1] if rev else p))]]=v
  out.add(min(tuple(t),tuple(-v for v in t)))
 return out

def minimal_classification():
 # Add the sign-weighted first-position fibers to saturate the 39-dimensional short space.
 U=[[parity(p)*int(p[0]==a) for p in P] for a in range(5)]
 assert all(dot(u,m)==0 for u in U for m in M)
 assert all(not any(quotient(u)) for u in U)
 assert unit_rank(R[:40]+U)==(39,True) and mod_rank(R[:40],3)==35
 # Exact integer identity for 3 U_0; all relabelings preserve the short lattice.
 co={0:1,1:1,2:-1,3:-1,4:1,5:1,6:-1,7:1,8:1,9:-1,10:-1,11:1,12:-1,13:1,14:1,15:-1,16:1,17:-1,30:1,31:-1,32:-1,33:-1,34:1,35:-1}
 assert [sum(a*R[i][s] for i,a in co.items()) for s in range(120)]==[3*x for x in U[0]]
 assert any([sum(u[s] for u in U) for s in range(120)]==r for r in [ [sum(a*x for a,x in zip(c,t)) for t in zip(*R[30:40])] for c in [tuple(parity(P[next(i for i,x in enumerate(r) if x)])*next(x for x in r if x) for r in R[30:40])]])
 print('short integral lattice saturation index 3^4; five sign fibers suffice')
 # For two edge-disjoint triangles on 5 labels, equality in both dual bounds
 # forces support on an eight-seat set with full column rank.
 d,b,h=residual(3);g=(0,3,4,1,2);inv=tuple(g.index(i) for i in range(5));h2=[h[PI[tuple(inv[x] for x in p)]] for p in P]
 S=[i for i in range(120) if abs(h[i])==b and h[i]==h2[i]]
 assert len(S)==8 and unit_rank([[m[i] for i in S] for m in M])==(8,True)
 # Equality in the triangle dual forces sign and support on these 60 seats.
 S=[i for i in range(120) if abs(h[i])==b];sg={i:h[i]//b for i in S};assert len(S)==60
 par={i:i for i in S}
 def find(i):
  while par[i]!=i:i=par[i]
  return i
 changed=True
 while changed:
  changed=False
  for ss in VS:
   a=Counter()
   for i in ss:
    if i in sg:a[find(i)]+=sg[i]
   a={i:v for i,v in a.items() if v}
   if len(a)==2:
    i,j=a
    if a[i]==-a[j]:par[find(i)]=find(j);changed=True
 D={}
 for i in S:D.setdefault(find(i),[]).append(i)
 L=list(D.values());I={i:j for j,A in enumerate(L) for i in A};Q=[]
 for ss in VS:
  a=[0]*len(L)
  for i in ss:
   if i in sg:a[I[i]]+=sg[i]
  if any(a):Q.append(a)
 assert list(map(len,L))==[12,12,6,12,6,12]
 sol=[]
 def rec(i,k,x):
  if i==len(L):
   if k==0 and all(dot(x,r)==0 for r in Q):sol.append(tuple(x))
   return
  w=len(L[i])
  for a in range(k//w+1):rec(i+1,k-w*a,x+[a])
 rec(0,30,[])
 print('minimum equality solutions',sol);assert len(sol)==8
 Vectors=[]
 for x in sol:
  r=[sg[s]*x[I[s]] if s in sg else 0 for s in range(120)]
  assert all(dot(r,m)==0 for m in M) and sum(abs(v) for v in r)==30 and set(r)=={-1,0,1}
  Vectors.append(tuple(r))
 allorbs=[];seen=set()
 for r in Vectors:
  u=min(r,tuple(-v for v in r))
  if u in seen:continue
  orb=orbit(r);seen.update(orb);allorbs.append((len(orb),r))
 print('orbits',[n for n,r in allorbs]);assert len(seen)==80
 old={min(tuple(r),tuple(-x for x in r)) for r in R[40:]};assert old<=seen
 for n,r in allorbs:
  print('minimum orbit',n,'old',min(r,tuple(-x for x in r)) in old,'positive',[ ''.join(map(str,p)) for p,v in zip(P,r) if v>0], 'negative',[ ''.join(map(str,p)) for p,v in zip(P,r) if v<0])
 return Vectors,allorbs

if __name__=='__main__':minimal_classification()

def binary16():
 S=[0,4,14,17,40,41,54,58,60,64,82,83,96,101,110,112]
 L=[6,7,8,10,12,13,14,16,18,19,20,22]
 x=[int(i in S) for i in range(120)]
 assert all(dot(x,m)%2==0 for m in M) and sum(x[i] for i in L)%2==1
 assert all(sum(r[i] for i in L)%2==quotient(r)[0]%2 for r in R)
 O={tuple(sorted(PI[tuple(g[a] for a in (P[i][::-1] if rev else P[i]))] for i in S)) for g,rev in product(P,(0,1))}
 Z=[[int(i in s) for i in range(120)] for s in O]
 assert len(O)==30 and mod_rank(R[:40],2)==39 and mod_rank(R[:40]+Z,2)==44
 print('binary weight16 witness; orbit 30, combined rank44')
 return sorted(O)
if __name__=='__main__':binary16()

def binary18():
 S=[38,39,46,47,62,63,64,65,80,82,86,88,91,92,115,116,117,119]
 L=[0,2,3,4,6,16,19,22,24,26,27,28,31,32,34,36,37,38,42,44,50,56]
 x=[int(i in S) for i in range(120)]
 assert all(dot(x,m)%2==0 for m in M) and sum(x[i] for i in L)%2==1
 assert all(sum(r[i] for i in L)%2==sum(quotient(r))%2 for r in R)
 O={tuple(sorted(PI[tuple(g[a] for a in (P[i][::-1] if rev else P[i]))] for i in S)) for g,rev in product(P,(0,1))}
 Z=[[int(i in s) for i in range(120)] for s in O]
 assert len(O)==120 and mod_rank(R[:40]+Z,2)==45
 print('binary weight18 odd quotient witness; orbit 120, combined rank45')
 return sorted(O)
if __name__=='__main__':binary18()
