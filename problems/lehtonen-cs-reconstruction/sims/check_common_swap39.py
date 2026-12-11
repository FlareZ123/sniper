"""Generate and independently validate sorted-representative common-swap paths."""
from collections import defaultdict, deque
from math import comb
from functools import lru_cache

@lru_cache(None)
def comps(n,k):
 if k==1:return ((n,),)
 return tuple((i,)+t for i in range(n+1) for t in comps(n-i,k-1))

def encode(x,B):return sum(a*B**i for i,a in enumerate(x[:-1]))

def group_code(z,k):
 ans=0; p=1
 for i,c in enumerate(z):
  for _ in range(c):ans+=i*p;p*=k
 return ans

def paths(k,m,t):
 N=m+5*t; B=N+1; W=B**(k-1)
 E={}
 for a in comps(t,k):
  ca=group_code(a,k)*k**m
  for b in comps(t,k):
   low=tuple(max(0,2-2*x-3*y) for x,y in zip(a,b))
   u=m-sum(low)
   if u<0:continue
   cb=group_code(b,k)*k**(m+t)
   for e in comps(u,k):
    z=tuple(x+y for x,y in zip(low,e))
    x=tuple(2*i+3*j+l for i,j,l in zip(a,b,z)); y=tuple(3*i+2*j+l for i,j,l in zip(a,b,z))
    assert min(x+y)>=2 and sum(x)==sum(y)==N
    X,Y=encode(x,B),encode(y,B)
    E.setdefault((X,Y),ca+cb+group_code(z,k))
 adj=defaultdict(list)
 for (x,y),c in E.items():adj[x].append((y+W,c));adj[y+W].append((x,c))
 reps=[tuple(i+2 for i in p) for p in comps(N-2*k,k) if tuple(sorted(p))==p]
 cert=[]
 for x in reps:
  x=encode(x,B); q=deque([x]); seen={x:None}
  while x+W not in seen and q:
   v=q.popleft()
   for w,c in adj[v]:
    if w not in seen:seen[w]=(v,c);q.append(w)
  assert x+W in seen,(k,m,t,x)
  p=[];v=x+W
  while v!=x:v,c=seen[v];p.append(c)
  cert.append(p[::-1])
 # independently replay literal assignments, check every edge against explicit labelled sums
 slots=[(1,1)]*m+[(2,3)]*t+[(3,2)]*t
 for x,p in zip(reps,cert):
  v=x;side=0
  for c in p:
   assert 0<=c<k**len(slots)
   l=[0]*k;r=[0]*k
   for a,b in slots:
    j=c%k;c//=k;l[j]+=a;r[j]+=b
   if side:assert tuple(r)==v;v=tuple(l)
   else:assert tuple(l)==v;v=tuple(r)
   side^=1
  assert side==1 and v==x
 print('case',k,m,t,'N',N,'vertices',comb(N-k-1,k-1),'edges',len(E),'reps',len(reps),'steps',sum(map(len,cert)),flush=True)
 return N,cert

def main():
 npath=nedges=cases=0
 for k in range(4,8):
  for t in range(2,k//2+1):
   m=max(k-1,2*(k-1)-2*t)
   N,cert=paths(k,m,t)
   npath+=len(cert);nedges+=sum(map(len,cert));cases+=1
 assert (cases,npath,nedges)==(6,56,186)
 print('PASS',cases,'cases',npath,'sorted paths',nedges,'literal edges')
if __name__=='__main__':main()
