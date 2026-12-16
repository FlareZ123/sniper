import math,random,sys,time,json
from collections import Counter
from functools import cmp_to_key
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def rep(T):
 p=[(x,y) for x in range(-T,T+1,2) for y in range(1,T+1,2) if math.gcd(x,y)==1]
 p.sort(key=cmp_to_key(lambda a,b: -((cross(a,b)>0)-(cross(a,b)<0))))
 return [(x*(((T//max(abs(x),abs(y))-1)//2)*2+1),y*(((T//max(abs(x),abs(y))-1)//2)*2+1)) for x,y in p]
def solve(n,seed=22,limit=20):
 rng=random.Random(seed);T=n-1
 V=rep(T);L=len(V);P=[((x+T)//2,(y+T)//2) for x,y in V+[(-x,-y) for x,y in V]]
 A=[p for p in P if sum(p)%2==0];B=[p for p in P if sum(p)%2==1];assert len(A)==len(B)==L
 def col(i,j):
  x,y=A[i];u,v=B[j];dx,dy=u-x,v-y
  if math.gcd(dx,dy)!=1:return None
  if dx<0 or dx==0 and dy<0:dx,dy=-dx,-dy
  return dx,dy
 start=time.monotonic();best=L
 for attempt in range(100):
  if time.monotonic()-start>limit:break
  M=list(range(L));rng.shuffle(M);C=[col(i,j) for i,j in enumerate(M)];freq=Counter(c for c in C if c is not None)
  score=L-len(freq)
  for it in range(max(10000,100*L)):
   if score<best:best=score
   if score==0:return {'n':n,'lamps':2*L,'spokes':[[[(x+T)//2,(y+T)//2],[(T-x)//2,(T-y)//2]] for x,y in V],'matching':[[A[i],B[j]] for i,j in enumerate(M)],'attempt':attempt,'iterations':it,'time':time.monotonic()-start}
   if it%1000==0 and time.monotonic()-start>limit:break
   i=rng.randrange(L)
   while C[i] is not None and freq[C[i]]==1:i=rng.randrange(L)
   c0=C[i];j=rng.randrange(L)
   if i==j:continue
   c1=C[j];d0=col(i,M[j]);d1=col(j,M[i]);delta=0
   for c in (c0,c1):
    if c is not None:
     freq[c]-=1
     if freq[c]==0:delta-=1
   for c in (d0,d1):
    if c is not None:
     if freq[c]==0:delta+=1
     freq[c]+=1
   accept=delta>=0 or rng.random() < (0.008 if score>10 else 0.0005)
   if accept:
    M[i],M[j]=M[j],M[i];C[i],C[j]=d0,d1;score-=delta
   else:
    for c in (d0,d1):
     if c is not None:freq[c]-=1
    for c in (c0,c1):
     if c is not None:freq[c]+=1
  print('restart',n,attempt,'best',best,flush=True,file=sys.stderr)
 return {'n':n,'lamps':2*L,'best_deficit':best,'time':time.monotonic()-start}
if __name__=='__main__':
 for n in range(int(sys.argv[1]),int(sys.argv[2])+1,2):
  ans=solve(n,22+n,20);print(json.dumps(ans),flush=True)
