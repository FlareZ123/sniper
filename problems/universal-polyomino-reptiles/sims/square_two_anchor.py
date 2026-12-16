#!/usr/bin/env python3
# Exact square two-anchor exclusion; requires square_three_anchor.py.
from fractions import Fraction as Q
from itertools import product, permutations, combinations
from collections import Counter
from functools import reduce
from math import gcd,lcm
import square_three_anchor as C

D=list(product(range(4),[1,-1]))
# B,R,T,L; CCW side parameters; corner k starts side k.
# Opposite anchors BL,TR, one side-only tile at B/L and one at R/T.
LAYOUTS=[(('C',0),('C',2),('S',s),('S',t)) for s,t in product((0,3),(1,2))]

def rows(layout,oris):
 p=[[] for _ in range(4)]
 for i,((kind,k),(r,e)) in enumerate(zip(layout,oris)):
  for s in ([k,(k-1)%4] if kind=='C' else [k]):
   p[s].append((i,(e*(s-r))%4,e==-1))
 return p

def length_test(src):
 # eliminate singleton chains; test positive eigenvector of 2x2 matrix.
 B=[s for s in range(4) if len(src[s])==2];root=[]
 assert len(B)==2
 for s in range(4):
  t=s;k=0;seen=set()
  while t not in B:
   if t in seen:return None
   seen.add(t);t=src[t][0];k+=1
  root.append((B.index(t),k))
 M=[[sum((Q(1,2**(1+root[t][1])) for t in src[s] if root[t][0]==j),Q(0)) for j in range(2)] for s in B]
 a,b=M[0];c,d=M[1]
 if (1-a)*(1-d)!=b*c:return None
 if a==1 and b or d==1 and c or a!=1 and not b or d!=1 and not c:return None
 return B,root,M

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def const(n,c):return (Q(0),)*n+(Q(c),)
def var(n,i):return tuple(Q(j==i) for j in range(n))+(Q(0),)

def candidates():
 for li,L in enumerate(LAYOUTS):
  for o in product(D,repeat=4):
   p=rows(L,o);src=[[s for _,s,_ in row] for row in p];v=length_test(src)
   if v is None:continue
   B,root,M=v
   for occ in (1,5): # BL occupied; TR possibly occupied
    if any((occ>>((e*(k-r-(e==-1)))%4)&1)!=(occ>>k&1) for (typ,k),(r,e) in zip(L,o) if typ=='C'):continue
    # Exactly one closed branch A (two direct self maps), other branch H
    # has one child A and one singleton chain returning to H.
    A=[s for s in B if src[s]==[s,s]];assert len(A)==1
    A=A[0];H=next(s for s in B if s!=A)
    assert sorted(root[t][0] for t in src[H])==[0,1]
    assert any(t==A for t in src[H]) and occ==1
    yield li,L,o,p,B,occ

def systems(L,p,B,occ):
 n=6;z=const(n,0);one=const(n,1)
 offsets=[]
 for i,(typ,k) in enumerate(L):
  if typ=='C':offsets.append([(z,z),(one,z),(one,one),(z,one)][k])
  else:
   u=var(n,i-2);offsets.append([(u,z),(one,u),(sub(one,u),one),(z,sub(one,u))][k])
 def transform(P,i,s,rv):
  a,b=P;typ,k=L[i]
  u=(z if k==s else one) if typ=='C' else var(n,i-2)
  if rv:a,b=sub(one,b),sub(one,a)
  return mul(Q(1,2),add(a,u)),mul(Q(1,2),add(b,u))
 P=[None]*4
 for j,s in enumerate(B):P[s]=(var(n,2+2*j),var(n,3+2*j))
 def prof(s):
  if P[s] is None:
   i,t,rv=p[s][0];P[s]=transform(prof(t),i,s,rv)
  return P[s]
 for s in range(4):prof(s)
 eq=[];gt=[var(n,0),sub(one,var(n,0)),var(n,1),sub(one,var(n,1))]
 for s,(a,b) in enumerate(P):
  gt.append(sub(b,a))
  (eq if occ>>s&1 else gt).append(a)
  (eq if occ>>((s+1)%4)&1 else gt).append(sub(one,b))
 for order in product((0,1),repeat=2):
  eq2=list(eq)
  for j,s in enumerate(B):
   I,J=[transform(P[t],i,s,rv) for i,t,rv in p[s]]
   if order[j]:I,J=J,I
   eq2.extend([sub(P[s][0],I[0]),sub(I[1],J[0]),sub(J[1],P[s][1])])
  yield offsets,P,eq2,gt

def solve(eq,n=6):
 B=[list(x) for x in eq if any(x)];r=0;piv=[]
 for j in range(n):
  i=next((i for i in range(r,len(B)) if B[i][j]),None)
  if i is None:continue
  B[r],B[i]=B[i],B[r];q=B[r][j];B[r]=[x/q for x in B[r]]
  for i in range(len(B)):
   if i!=r and B[i][j]:
    q=B[i][j];B[i]=[x-q*y for x,y in zip(B[i],B[r])]
  piv.append(j);r+=1
 if any(row[-1] for row in B[r:]):return None
 free=[i for i in range(n) if i not in piv];d=len(free)
 V=[None]*n
 for k,i in enumerate(free):V[i]=var(d,k)
 for k,i in enumerate(piv):V[i]=tuple(-B[k][j] for j in free)+(-B[k][-1],)
 return V

def subst(a,V):
 z=const(len(V[0])-1,a[-1])
 for q,v in zip(a,V):z=add(z,mul(q,v))
 return z

def norm(a):
 d=lcm(*(x.denominator for x in a));v=tuple(int(x*d) for x in a);g=reduce(gcd,v)
 return tuple(x//g for x in v) if g else v

def pad(a):return (a[0],Q(0),a[-1])

def image(seg,o,off):
 ax,fix,lo,hi,n=seg;od=C.ori_data(*o);j=next(j for j in (0,1) if od[j][0]==ax);sg=od[j][1];sgn=od[1-j][1];one=C.affine(Q(1))
 if sg<0:lo,hi=C.sub(one,hi),C.sub(one,lo)
 if sgn<0:fix=C.sub(one,fix)
 return(j,C.mul(Q(1,2),C.add(fix,off[1-j])),C.mul(Q(1,2),C.add(lo,off[j])),C.mul(Q(1,2),C.add(hi,off[j])),n*sgn)

def segments(P):
 z=C.affine(Q(0));one=C.affine(Q(1));out=[]
 for s,(a,b) in enumerate(P):
  out.append([(0,z,a,b,1),(1,one,a,b,-1),(0,one,C.sub(one,b),C.sub(one,a),-1),(1,z,C.sub(one,b),C.sub(one,a),1)][s])
 return set(out)

def constraints(groups):
 strict=set();eq=set()
 for A,B in combinations(groups,2):
  for a in A:
   for b in B:
    ax,af,al,ah,an=a;bx,bf,bl,bh,bn=b
    if ax!=bx:
     c=tuple(sorted(set(map(norm,[C.sub(bf,al),C.sub(ah,bf),C.sub(af,bl),C.sub(bh,af)]))))
     if any(x[0]==x[1]==0 and x[2]<=0 for x in c):continue
     strict.add(tuple(x for x in c if x[0] or x[1]))
    elif an==bn:
     c=tuple(sorted(set(map(norm,[C.sub(ah,bl),C.sub(bh,al)]))))
     if any(x[0]==x[1]==0 and x[2]<=0 for x in c):continue
     c=tuple(x for x in c if x[0] or x[1]);e=norm(C.sub(af,bf))
     if e==(0,0,0):strict.add(c)
     elif e[0] or e[1]:eq.add((min(e,C.mul(-1,e)),c))
 return sorted(strict,key=lambda x:(len(x),x)),sorted(eq)

def feasible(P,gt):return all(max(C.val(f,p) for p in P)>0 for f in gt)

def nonisolated(cells,off,gt):
 one=C.affine(Q(1))
 for i in range(4):
  out=set()
  for P in cells:
   for j in range(4):
    if i==j:continue
    rows=tuple(norm(x) for a,b in zip(off[i],off[j]) for x in (C.add(one,C.sub(a,b)),C.add(one,C.sub(b,a))))
    q=P
    for a in rows:q=C.clip(q,a)
    if q and feasible(q,gt+rows):out.add(q)
  cells=out
  if not cells:break
 return cells

def run():
 count=Counter();depths=[0]*4
 for li,L,o,p,B,occ in candidates():
  count['orientations']+=1
  for off,P,eq,gt in systems(L,p,B,occ):
   count['systems']+=1;V=solve(eq)
   if V is None:continue
   g=[subst(a,V) for a in gt]
   if any(not any(a[:-1]) and a[-1]<=0 for a in g):continue
   assert len(V[0])==2
   count['linear']+=1
   g=tuple(sorted(set(norm(pad(a)) for a in g if any(a[:-1]))))
   poly=((Q(0),Q(0)),(Q(1),Q(0))) # free variable is one original coordinate
   for a in g:poly=C.clip(poly,a)
   if not poly or not feasible(poly,g):continue
   count['strict']+=1
   off=tuple(tuple(pad(subst(a,V)) for a in z) for z in off)
   P=tuple(tuple(pad(subst(a,V)) for a in z) for z in P)
   cells=nonisolated({poly},off,g)
   if not cells:continue
   depths[0]+=1;base=segments(P)
   for d in (1,2,3):
    groups=[{image(s,r,v) for s in base} for r,v in zip(o,off)]
    strict,eq=constraints(groups)
    cells=nonisolated({q for q in C.prune(cells,strict,eq) if feasible(q,g)},off,g)
    if not cells:break
    depths[d]+=1;base=base|set().union(*groups)
   assert not cells,(li,o,cells)
 assert count==Counter(orientations=16,systems=64,linear=32,strict=20),count
 assert depths==[20,14,2,0],depths
 print('orientation assignments, merger systems, linear systems, strict feasible:',dict(count))
 print('after nonisolated and depths 1,2,3:',depths)
if __name__=='__main__':run()
