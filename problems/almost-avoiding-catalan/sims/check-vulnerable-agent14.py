"""Check every root-cover recurrence against brute-force vertex covers."""
from functools import lru_cache
from itertools import combinations
from math import comb
@lru_cache(None)
def av(n):
 if not n:return ((),)
 return tuple(L+(n,)+tuple(x+l for x in R) for l in range(n) for L in av(l) for R in av(n-l-1))
@lru_cache(None)
def cover(E):
 if not E:return 0
 a,b=E[0]
 return 1+min(cover(tuple(e for e in E if a not in e)),cover(tuple(e for e in E if b not in e)))
@lru_cache(None)
def cuts(p):
 m=len(p)
 if not m:return (0,),(0,),(0,),(0,),((0,),)
 l=p.index(m);r=m-l-1;L=p[:l];R=tuple(x-l for x in p[l+1:]);P,Q,D,E,V=cuts(L);PP,QQ,DD,EE,VV=cuts(R)
 a=tuple(P[i] if i<=l else min(m-i,1+PP[i-l-1]) for i in range(m+1))
 b=tuple(0 if j==m else Q[j] if j<=l else min(j-l,1+QQ[j-l]) for j in range(m+1))
 c=tuple(D[i] if i<=l else min(l+DD[i-l-1],i-l+D[l]) for i in range(m+1))
 d=tuple(0 if j==m else EE[j-l] if j>=l else min(l-j+EE[0],r+1+E[j]) for j in range(m+1))
 g=tuple(tuple(a[i] if j==m else V[i][j] if i<=l and j<=l else VV[i-l-1][j-l] if i>=l+1 and j>=l else P[i]+min(j-l,1+QQ[j-l]) if i<=l else min(l-j+DD[i-l-1],i-l+E[j]) for j in range(m+1)) for i in range(m+1))
 return a,b,c,d,g

def check(p):
 m=len(p);I=[(a,b) for a,b in combinations(range(m),2) if p[a]>p[b]];J=[(a,b) for a,b in combinations(range(m),2) if p[a]<p[b]]
 P,Q,D,E,V=cuts(p)
 for i in range(m+1):
  assert P[i]==cover(tuple((a,b) for a,b in I if a<i<=b))
  assert Q[i]==cover(tuple((a,b) for a,b in I if p[b]<=i<p[a]))
  assert D[i]==cover(tuple((a,b) for a,b in J if b<i))
  assert E[i]==cover(tuple((a,b) for a,b in J if p[a]>i))
  for j in range(m+1):
   z=tuple(x+(x>j) for x in p[:i])+(j+1,)+tuple(x+(x>j) for x in p[i:]);bad=[]
   for a,b in combinations(range(m),2):
    aa=a+(a>=i);bb=b+(b>=i);u,v,w=sorted((aa,bb,i))
    if z[w]<z[u]<z[v]:bad.append((a,b))
   assert V[i][j]==cover(tuple(bad)),(p,i,j,V[i][j],bad)
 for k in range(4):
  pk=sum(a<=k for a in P);vk=sum(a<=k for row in V for a in row)
  if m:
   l=p.index(m);L=p[:l];R=tuple(x-l for x in p[l+1:]);pL,qL,dL,eL,vL=cuts(L);pR,qR,dR,eR,vR=cuts(R)
   toll=pk+sum(x<=k for x in pL)*(k+sum(x<=k-1 for x in qR))+k*(sum(x<=k for x in dR)+sum(x<=k for x in eL))
   assert vk<=sum(x<=k for row in vL for x in row)+sum(x<=k for row in vR for x in row)+toll
if __name__=='__main__':
 nchecks=0
 for m in range(9):
  Vmom=[[0,0,0] for _ in range(4)]
  for p in av(m):
   check(p);nchecks+=(m+1)**2+4*(m+1)
   v=cuts(p)[4]
   for k in range(4):
    q=sum(x<=k for row in v for x in row)
    for h in range(3):Vmom[k][h]+=q**(h+1)
  assert Vmom[0][0]==(m+1)*comb(2*(m+1),m+1)//(m+2)
  print('m',m,'trees',len(av(m)),'cumulative checks',nchecks,'normalized first moments',tuple(round(Vmom[k][0]/(len(av(m))*(m+1)),3) for k in range(4)),flush=True)
