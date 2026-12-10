"""Explicit D+2 gossip for odd rectangular tori p,m >= 5."""
def matching(n,idle,sign=1):
 return [((idle+sign*(2*j+1))%n,(idle+sign*(2*j+2))%n) for j in range((n-1)//2)]
def construct(p,m):
 assert p>=5 and m>=5 and p%2==m%2==1
 a=p//2;b=m//2
 y0=0;j=2;jp=3;xstar=a;xv=(a+2)%p
 P=matching(m,0)
 sig=[1]*m;phase=[0]*m
 for u,v in P:
  sig[u]=1;sig[v]=-1
 sig[1]=-1;sig[2]=1;sig[3]=1;sig[4]=-1
 for y in (1,2,3,4):phase[y]=2
 S=[]
 for t in range(a+1):
  r=[]
  for y in range(m):
   r += [(x+p*y,z+p*y) for x,z in matching(p,(phase[y]+sig[y]*t)%p,sig[y])]
  if t==0:r += [(phase[y]+p*y,phase[z]+p*z) for y,z in P]
  if t==a:r += [(xv+p*j,xv+p*jp)]
  S.append(r)
 Q=matching(p,xv)
 Qmate={u:v for u,v in Q}|{v:u for u,v in Q}
 z=next(z for z in [(xstar+1)%p,(xstar-1)%p] if z!=Qmate[xstar]);assert z!=xv
 tau=[1]*p
 for u,v in Q:tau[u]=1;tau[v]=-1
 for x in (xstar,z):tau[x]=1;tau[Qmate[x]]=-1
 initial=[(b-tau[x]*b)%m for x in range(p)]
 initial[xv]=j;tau[xv]=1
 for t in range(b+1):
  r=[]
  for x in range(p):r += [(x+p*y,x+p*z) for y,z in matching(m,(initial[x]+tau[x]*t)%m,tau[x])]
  if t==0:r += [(xstar,z)]
  if t==b:r += [(x+p*b,z+p*b) for x,z in Q]
  S.append(r)
 return S

def verify(p,m,S):
 N=p*m;K=[1<<u for u in range(N)]
 for t,r in enumerate(S):
  seen=set()
  for u,v in r:
   assert u not in seen and v not in seen and u!=v
   seen.update([u,v]);x,y=u%p,u//p;z,w=v%p,v//p
   assert min((x-z)%p,(z-x)%p)+min((y-w)%m,(w-y)%m)==1
   K[u]=K[v]=K[u]|K[v]
 return sum(N-x.bit_count() for x in K)
if __name__=='__main__':
 for p in range(5,24,2):
  for m in range(5,24,2):
   S=construct(p,m);d=verify(p,m,S)
   if d:raise AssertionError((p,m,d))
 print('all 100 odd torus sizes 5..23 pass')
