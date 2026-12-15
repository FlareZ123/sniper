from BoundarySecond43 import path, poly, arm, graphs
from random import Random

def intervals_from_departures(n,k,dep):
 N=n-k;l=[max(1,i-k+1) for i in range(n)];r=[N]*n
 for i,v in enumerate(dep,1):r[v]=i
 assert all(a<=b for a,b in zip(l,r))
 return l,r

def adj(l,r):
 n=len(l);return [sum(1<<j for j in range(n) if i!=j and max(l[i],l[j])<=min(r[i],r[j])) for i in range(n)]

def random_dep(n,k,rng):
 active=list(range(k+1));dep=[]
 for b in range(k+1,n):
  v=rng.choice(active);dep.append(v);active.remove(v);active.append(b)
 return dep

def inversions(l,r):return sum(l[u]<l[v] and r[u]>r[v] for u in range(len(l)) for v in range(len(l)))

def sorting(n,k,dep):
 dep=dep[:];N=n-k;steps=[]
 while True:
  l,r=intervals_from_departures(n,k,dep);old=adj(l,r);oldp=poly(old);inv=inversions(l,r)
  if not inv: return steps,oldp
  idx=next((i for i in range(len(dep)-1) if l[dep[i]]>l[dep[i+1]]),None)
  if idx is not None:
   v,u=dep[idx:idx+2];dep[idx:idx+2]=[u,v]
  else:
   v=dep[-1];final=[u for u in range(n) if u not in dep and l[u]<l[v]]
   assert final
   u=max(final,key=lambda u:l[u]);dep[-1]=u;idx=N-2
  newl,newr=intervals_from_departures(n,k,dep);new=adj(newl,newr);newp=poly(new)
  assert all(a>=b for a,b in zip(oldp,newp)) and oldp[3]>newp[3]
  assert inversions(newl,newr)<inv
  b=k+idx+1
  assert old[u]>>b&1 and not old[v]>>b&1 and new[v]>>b&1 and not new[u]>>b&1
  steps.append((oldp,newp))

def run():
 rng=Random(43);tests=swaps=0
 for k in range(1,6):
  for n in range(2*k+2,min(13,2*k+7)):
   p=poly(path(n,k));gap=[0]*3+arm(n-2*k-2,k);gap += [0]*(n+1-len(gap))
   for _ in range(30):
    dep=random_dep(n,k,rng);steps,last=sorting(n,k,dep)
    assert last==p
    if steps:
     assert all(x-y>=z for x,y,z in zip(steps[-1][0],p,gap))
     assert all(x-y>=z for x,y,z in zip(steps[0][0],p,gap))
    swaps+=len(steps);tests+=1
 print('clique-path sorting',tests,'systems',swaps,'strict switches')
 for k,n in [(2,7),(2,8),(3,8)]:
  p=poly(path(n,k));t=n-2*k+1;cnt=0
  for a,_ in graphs(n,k):
   q=poly(a)
   if q!=p:
    assert all(q[j]>p[j] for j in range(3,t+1))
   cnt+=1
  print('strict-range',k,n,cnt,flush=True)
if __name__=='__main__':run()
