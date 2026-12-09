from functools import lru_cache
from pathlib import Path
import sys
rows=[line.split() for line in (Path(__file__).resolve().parents[1]/'profiles.txt').read_text().splitlines()]
rs=[int(row[0]) for row in rows]
S=[[(p,tuple(d)) for p,*d in (tuple(map(int,x.split(','))) for x in row[1:]) if p<5] for row in rows]
Z=(0,0,0,0);v=(0,1,0,-1);w=(1,1,0,-1);D=[Z,(-1,1,1,-1),(-1,2,-1,0),(0,1,-2,1)];D=D+ [tuple(-x for x in d) for d in D[1:]]
mode=sys.argv[1];M=int(sys.argv[2]) if len(sys.argv)>2 else (5 if mode=='buffer' else 4);F=int(sys.argv[3]) if mode=='parent' else 2
@lru_cache(None)
def trans(state,i):
 c,f,l,d=state;out=set()
 for p,e in S[i]:
  if l+1<=4 and (f or l+1<F):
   g=tuple(x+(-1 if c==0 else 1)*(y+(j==p+1)) for j,(x,y) in enumerate(zip(d,e),2))
   if max(map(abs,g))<=M:out.add((c,f,l+1,g))
  for s in (c,1-c):
   t=l+1+(p if s==c else 0);u=1+(p if s!=c else 0)
   if (t>5 if f else t!=F) or u>4:continue
   g=tuple(x+(1-2*s)*y+(1-2*c)*(f!=0 and j==t) for j,(x,y) in enumerate(zip(d,e),2))
   if max(map(abs,g))<=M:out.add((1-c,f or t,u,g))
 return out

states=[];idx={}
def ident(x):
 if x not in idx:idx[x]=len(states);states.append(x)
 return idx[x]
root=ident((0,0,0,Z));T=[]
for j,a in enumerate(states):
 T.append([sorted(ident(x) for x in sorted(trans(a,i))) for i in range(16)])
print(len(states),16);print(*rs);print(1,root)
def bounded(c,d,r):
 base=tuple((1+(1-2*c))*y for y in v)
 e=tuple(x-y for x,y in zip(d,base));t=sum(e);b=-e[-1]-t;g=b-e[-2]
 return ((t&1)==(r==0) and abs(t)<=2 and abs(b)<=1 and abs(g)<=1
         and tuple(t*x+b*y+g*z for x,y,z in zip(w,D[1],D[2]))==e)
for r in (0,2):
 groups=[]
 if mode=='parent':
  U=(0,2,0,-1);vf=tuple(x-(j==F+1) for j,x in enumerate(U,2))
  for c in (0,1):
   group=[]
   for t in ((-1,1) if r==0 else (0,)):
    p=(c,F,2,tuple(x+(1-2*c)*y+t*z for x,y,z in zip(vf,v,w)))
    if p in idx:group.append([idx[p]])
   groups.append(group)
 elif mode=='buffer':
  for c in (0,1):
   for d in D:
    for t in ((-1,1) if r==0 else ((-2,0,2) if d==Z else (0,))):
     p=(c,2,2,tuple((1+(1-2*c))*x+t*y+z for x,y,z in zip(v,w,d)))
     groups.append([[idx[p]]])
 elif mode=='weak':
  for c in (0,1):
   groups.append([[i] for i,(c0,f,l,d) in enumerate(states) if c0==c and f==l==2 and bounded(c,d,r)])
 elif mode=='one-sided':
  group=[]
  for i,(c,f,l,d) in enumerate(states):
   if c!=0 or f!=2 or l!=2 or not bounded(0,d,r):continue
   e=tuple(x-2*y for x,y in zip(d,v));j=idx.get((1,2,2,e))
   if j is not None:group.append(sorted({i,j}))
  groups.append(group)
 else:raise ValueError(mode)
 assert all(groups)
 print(len(groups))
 for g in groups:
  print(len(g))
  for p in g:print(len(p),*p)
for t in T:
 for z in t:print(len(z),*z)
