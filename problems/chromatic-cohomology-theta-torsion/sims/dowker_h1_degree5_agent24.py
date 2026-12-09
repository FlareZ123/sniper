"""Literal degree-five bipartite Dowker H1 torsion construction."""
from itertools import product,combinations
from collections import Counter,defaultdict
from heapq import heappush,heappop
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

def presentation(N):
    ds=[];x=N
    while x:
        d=0 if x%2==0 else 2-x%4;ds.append(d);x=(x-d)//2
    ds.reverse();k=len(ds)-1;b=sum(d!=0 for d in ds[1:]);ng=1;y=x=0;rel=[]
    for d in ds[1:]:
        u,v,w=range(ng,ng+3);ng+=3
        rel.extend([[(u,1),(y,-1)],[(v,1),(y,-1)],[(u,-1),(v,-1),(w,1)]]);y=w
        if d:
            a,z=ng,ng+1;ng+=2;rel.append([(a,1),(x,-1)]);x=a
            rel.append([(w,-1),(x,-d),(z,1)]);y=z
    rel.append([(y,1)])
    return ng,rel,k,b

def fast_smith(cols):
 inv=defaultdict(set)
 for j,c in enumerate(cols):
  for i in c:inv[i].add(j)
 heap=[]
 for i,S in inv.items():heappush(heap,(len(S),i))
 while heap:
  d,i=heappop(heap)
  if d!=len(inv[i]) or d==0:continue
  js=[j for j in inv[i] if abs(cols[j][i])==1]
  if not js:continue
  j=min(js,key=lambda j:len(cols[j]));c=cols[j];p=c[i];changed=set(c)
  for k in list(inv[i]-{j}):
   col=cols[k];a=col[i]*p
   for u,b in c.items():
    v=col.get(u,0)-a*b
    if v:col[u]=v;inv[u].add(k)
    else:col.pop(u,None);inv[u].discard(k)
  for u in c:inv[u].discard(j)
  cols[j]={}
  for u in changed:
   if inv[u]:heappush(heap,(len(inv[u]),u))
 rem=[c for c in cols if c];rr=sorted({i for c in rem for i in c})
 if not rem:return []
 M=Matrix([[c.get(i,0) for c in rem] for i in rr]);D=smith_normal_form(M,domain=ZZ)
 return [abs(int(D[i,i])) for i in range(min(D.shape)) if abs(D[i,i])>1]

def box():
 V=list(product(range(4),range(2),range(2)));D={v:i for i,v in enumerate(V)}
 F=[];H=[]
 # oriented faces: choose axes u,v with cross outward
 for axis in range(3):
  for side in (0,1):
   z=(3 if axis==0 else 1)*side
   a,b=[i for i in range(3) if i!=axis]
   orient=((-1)**axis)*(1 if side else -1)
   if orient<0:a,b=b,a
   for i in range(3 if a==0 else 1):
    for j in range(3 if b==0 else 1):
     f=[]
     for da,db in [(0,0),(1,0),(1,1),(0,1)]:
      v=[0]*3;v[axis]=z;v[a]=i+da;v[b]=j+db;f.append(D[tuple(v)])
     if axis==0 or (axis==1 and side==0 and min(V[q][0] for q in f)==1):H.append(tuple(f))
     else:F.append(tuple(f))
 assert len(F)==11 and len(H)==3 and len(set(v for f in H for v in f))==12
 B=[];at={};n=16
 for j,h in enumerate(H):
  t=tuple(range(n,n+4));n+=4;B.append(t)
  for i in range(4):
   q=(i+1)%4;at[len(F)]=[(j,(i,q))];F.append((h[i],h[q],t[i],t[q]))
 assert len(F)==23 and max(Counter(v for f in F for v in f).values())<=5
 return F,B,n,[-1]*3,at

def blocks():
 F=[];at={}
 for j in range(2):
  for i in range(4):
   q=(i+1)%4;at[len(F)]=[(j,(i,q))];F.append((4*j+i,4*j+q,8+i,8+q))
 return {1:([(0,1,2,3)],[(0,1,2,3)],4,[1],{}),2:(F,[(0,1,2,3),(4,5,6,7)],12,[-1,1],at),3:box()}
BLOCKS=blocks()

def graph5(N):
 assert N>=2
 g,rel,k,b=presentation(N);req=defaultdict(list)
 for e,row in enumerate(rel):
  for j,(v,s) in enumerate(row):req[v].append((e,j,s))
 assert set(req)==set(range(g))
 assert all(len(a) in (2,3) for a in req.values())
 assert sum(len(a)==3 for a in req.values())==k+b-1
 assert all(len(set(v for v,s in r))==len(r) for r in rel)
 assert all(len(set(v for v,s in r)&set(v for v,s in q))<=1 for i,r in enumerate(rel) for q in rel[i+1:])
 off={};size=0;maps={};lows={}
 for v in range(g):
  a=req[v];off[v]=size;size+=6 if len(a)==3 else 4
  for i,(e,j,s) in enumerate(a):
   _,_,_,S,_=BLOCKS[len(rel[e])];sgn=s*S[j]
   if len(a)==3:
    low={i,i+3};h=[u for u in range(6) if u not in low]
    L={frozenset((h[z],h[(z+1)%4])):(h[z]+1)%6 for z in range(4) if (h[z]+2)%6==h[(z+1)%4]}
    assert len(L)==2 and set(L.values())==low
    if sgn==-1:h=h[::-1]
    maps[e,j]=[off[v]+u for u in h];lows[e,j]={frozenset(off[v]+u for u in p):off[v]+q for p,q in L.items()}
   else:
    h=list(range(4));maps[e,j]=[off[v]+u for u in (h if sgn==1 else h[::-1])]
 F=[]
 for e,row in enumerate(rel):
  cells,bd,n,S,at=BLOCKS[len(row)];M={u:w for j,h in enumerate(bd) for u,w in zip(h,maps[e,j])}
  for u in range(n):
   if u not in M:M[u]=size;size+=1
  for i,c in enumerate(cells):
   C=set(M[u] for u in c)
   for j,a in at.get(i,[]):
    if (e,j) in lows:
     T=frozenset(maps[e,j][r] for r in a)
     if T in lows[e,j]:C.add(lows[e,j][T])
   assert len(C)<=5;F.append(tuple(sorted(C)))
 d=Counter(v for f in F for v in f)
 assert len(d)==size==38*k+30*b+2 and max(d.values())<=5
 assert len(F)==39*k+31*b+1 and sum(map(len,F))==162*k+130*b-2
 return F,size

def h1(F):
 T={t for f in F for t in combinations(f,3)};rows={};cols=[]
 for t in sorted(T):
  col={}
  for i in range(3):col[rows.setdefault(t[:i]+t[i+1:],len(rows))]=(-1)**i
  cols.append(col)
 return fast_smith(cols)

def rp4():
 # Antipodal quotient of the 2-by-2 square grid on every cube face.
 V=[v for v in product((-1,0,1),repeat=3) if v!=(0,0,0)]
 canon=lambda v:min(v,tuple(-x for x in v))
 D={v:i for i,v in enumerate(sorted(set(map(canon,V))))}
 F=set()
 for axis in range(3):
  for z in [-1,1]:
   a,b=[i for i in range(3) if i!=axis]
   for x,y in product([-1,0],repeat=2):
    f=[]
    for dx,dy in product([0,1],repeat=2):
     p=[0]*3;p[axis]=z;p[a]=x+dx;p[b]=y+dy;f.append(D[canon(tuple(p))])
    F.add(tuple(sorted(f)))
 F=sorted(F);assert len(D)==13 and len(F)==12 and all(len(f)==4 for f in F)
 d=Counter(v for f in F for v in f);assert max(d.values())==4 and sum(x==3 for x in d.values())==4
 assert h1(F)==[2]
 return F

if __name__=='__main__':
 import sys
 print('cap4 RP2 witness',rp4(),flush=True)
 Ns=list(map(int,sys.argv[1:])) or list(range(2,65))+[127,128,255,256,257,1000,65535,65536,2**32-1,2**64-59]
 for N in Ns:
  F,n=graph5(N);t=h1(F);assert t==[N],(N,t)
  print(N,n+len(F),sum(map(len,F)),max(Counter(v for f in F for v in f).values()),max(map(len,F)),t,flush=True)
 print('PASS literal H1 Dowker',len(Ns),flush=True)
