from functools import lru_cache
from pathlib import Path
import sys
rows=[line.split() for line in (Path(__file__).resolve().parents[1]/'profiles.txt').read_text().splitlines()]
rs=[int(row[0]) for row in rows]
S=[[(p,tuple(d)) for p,*d in (tuple(map(int,x.split(','))) for x in row[1:]) if p<5] for row in rows]
Z=(0,0,0,0);v=(0,1,0,-1);w=(1,1,0,-1);D=[Z,(-1,1,1,-1),(-1,2,-1,0),(0,1,-2,1)];D=D+ [tuple(-x for x in d) for d in D[1:]]
F=2;M=int(sys.argv[1]) if len(sys.argv)>1 else 4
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
for r in (0,2):
 groups=[]
 for c in (0,1):
  for d in D:
   group=[]
   for t in ((-1,1) if r==0 else (0,)):
    p=(c,2,2,tuple((1+(1-2*c))*x+t*y+z for x,y,z in zip(v,w,d)))
    if p in idx:group.append(idx[p])
   assert group,(r,c,d)
   groups.append(group)
 print(len(groups))
 for g in groups:print(len(g),*g)
for t in T:
 for z in t:print(len(z),*z)
