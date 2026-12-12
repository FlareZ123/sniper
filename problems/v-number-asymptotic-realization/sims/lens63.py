"""Exact 12-vertex locally flag manifold certificate (Python standard library).
Facet bitmasks, manifold links, orientation, H1 over Z, deletion geometry.
Run: python lens63.py
"""
import itertools as I,collections
FACETS=[15,30,45,75,105,113,135,305,390,408,418,432,452,456,534,596,616,624,688,774,836,840,1050,1061,1098,1157,1176,1220,1224,1313,1314,1554,1665,1680,1793,1794,2076,2092,2115,2129,2132,2179,2210,2321,2328,2600,2689,2720,2817,2824,3106,3108,3138,3140]
N=12
V=range(N)
vs=lambda m:[i for i in V if m>>i&1]
mask=lambda s:sum(1<<i for i in s)
faces=[set() for _ in range(5)]
for f in FACETS:
 assert f.bit_count()==4
 s=f
 while s:
  faces[s.bit_count()].add(s);s=(s-1)&f
faces[0].add(0)
assert len(FACETS)==len(set(FACETS))==54
assert list(map(len,faces))==[1,12,66,108,54]
M=set.union(*faces)
missing={mask(t) for t in I.combinations(V,3)}-faces[3]
assert len(missing)==112
for S in range(1<<N):
 assert (S in M)==(not any(e&S==e for e in missing))
 if S.bit_count()==4: assert sum(e&S==e for e in missing)!=1
def connected(verts,edges):
 if not verts:return False
 adj={v:set() for v in verts}
 for a,b in edges:adj[a].add(b);adj[b].add(a)
 seen={verts[0]};stack=list(seen)
 while stack:
  for w in adj[stack.pop()]:
   if w not in seen:seen.add(w);stack.append(w)
 return len(seen)==len(verts)
for v in V:
 U=[i for i in V if i!=v]
 E={tuple(vs(t^(1<<v))) for t in faces[3] if t>>v&1}
 T={tuple(vs(t^(1<<v))) for t in faces[4] if t>>v&1}
 assert len(E)==27 and len(T)==18 and connected(U,E)
 assert all(sum(set(e)<=set(t) for t in T)==2 for e in E)
 for w in U:
  lE={tuple(i for i in t if i!=w) for t in T if w in t}
  lV=sorted({i for e in lE for i in e})
  assert all(sum(i in e for e in lE)==2 for i in lV) and connected(lV,lE)
 assert all((t in T)==all(e in E for e in I.combinations(t,2)) for t in I.combinations(U,3))
 assert not any(all(e in E for e in I.combinations(t,2)) for t in I.combinations(U,4))
 assert len(U)-len(E)+len(T)==2
inc=collections.defaultdict(list)
for f in FACETS:
 for j,v in enumerate(vs(f)):inc[f^(1<<v)].append((f,(-1)**j))
assert all(len(p)==2 for p in inc.values())
orientation={FACETS[0]:1};stack=[FACETS[0]]
while stack:
 f=stack.pop()
 for v in vs(f):
  ridge=f^(1<<v);(a,s),(b,t)=inc[ridge]
  if b==f:a,b,s,t=b,a,t,s
  assert a==f
  sign=-orientation[f]*s*t
  if b in orientation:assert orientation[b]==sign
  else:orientation[b]=sign;stack.append(b)
assert len(orientation)==54
E=sorted(e for e in faces[2] if not e&1);T=sorted(faces[3]);ei={e:i for i,e in enumerate(E)}
assert len(E)==55
cols=[]
for t in T:
 x=[0]*len(E)
 for j,v in enumerate(vs(t)):
  e=t^(1<<v)
  if e in ei:x[ei[e]]=(-1)**j
 cols.append(x)
def rankmod(cols,p):
 piv={};selected=[]
 for j,col in enumerate(cols):
  x=[a%p for a in col]
  for i,y in sorted(piv.items()):
   if x[i]:x=[(a-x[i]*b)%p for a,b in zip(x,y)]
  i=next((i for i,a in enumerate(x) if a),None)
  if i is not None:
   piv[i]=[a*pow(x[i],-1,p)%p for a in x];selected.append(j)
 return len(piv),selected
r,idx=rankmod(cols,2);r3,_=rankmod(cols,3)
assert (r,r3)==(55,54)
def det(A):
 A=[row[:] for row in A];n=len(A);prev=1;sgn=1
 for k in range(n-1):
  if not A[k][k]:
   j=next((j for j in range(k+1,n) if A[j][k]),None)
   if j is None:return 0
   A[k],A[j]=A[j],A[k];sgn=-sgn
  p=A[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    z=A[i][j]*p-A[i][k]*A[k][j];assert z%prev==0;A[i][j]=z//prev
   A[i][k]=0
  prev=p
 return sgn*A[-1][-1]
D=det([[cols[j][i] for j in idx] for i in range(55)])
print('minor det',D,'triangle masks',[T[j] for j in idx]);assert abs(D)==3
x=1;F0=[f for f in FACETS if not f&x];M0={s for f in F0 for s in range(1<<N) if s&f==s}
assert M0=={s for s in M if not s&x} and len(F0)==36
miss0={e for e in missing if not e&x};assert len(miss0)==84
interior=[s for s in M0 if s|x not in M]
assert min(map(int.bit_count,interior))==2
assert all(sum(e&s==e for e in miss0)!=1 for s in range(1<<N) if not s&x and s.bit_count()==4)
a=3*(11-4);v=3*11;r=3*11-4-2*2
assert (a,v,r)==(21,33,25) and (min(v,2*a-1)+2,r+1)==(35,26)
print('PASS: neighborly locally flag orientable 3-manifold, H1=Z/3, deletion face/depth data, (a,v,r)=(21,33,25)')
