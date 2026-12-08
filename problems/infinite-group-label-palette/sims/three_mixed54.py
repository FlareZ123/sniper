"""Exact local/root certificates and literal diagnostic for three mixed pieces.
No external dependencies. Root codes use cyclic edge order 01,12,20.
"""
from itertools import product
from math import gcd
from random import Random
ROOT3=[112126567,111267567,112226567,112256567,112227567,112257567,122225567,122255567,112116567,111167567,112126567,111267567,112127567,111277567,112227567,112257567,112116123,111166135,112116126,111166156,112116156,111166357,112116267,111166567,122126567,112267567,122226567,122256567,122227567,122257567,222225567,222255567,122116567,112167567,122126567,112267567,122127567,112277567,122227567,122257567,122116123,112166135,122116126,112166156,122116156,112166357,122116267,112166567]
ROOT2=[225556,125756,117715,127767,225756,127715]
DIRECT2=[1,1,0,2,1,0]

def quotas(b,d):
 if b==0:return (1,1)
 if b==1:return (2+d%2,2)
 return (1,2) if d%2 else ((3,3) if d%3==2 else (1,3))

def profile(b,d):
 a,c=quotas(b,d);p=[0]*3;p[b]=d-a-c;p[(b+1)%3]=a;p[(b+2)%3]=c;return p

def mid(*cs):return [cs.count(i) for i in range(3)]
def primitive(p,q):return gcd(*(a-b for a,b in zip(p,q)))==1

def cert(b,d,q):
 z=[a-c for a,c in zip(profile(b,d),q)]
 return any(0<abs(z[i])<=3 for i in range(3) if i!=b) and any(x%2 for x in z) and any(x%3 for x in z)

def leaf_choice(b,c,d,e,a,z):
 assert b!=c and a!=z
 return next(l for l in range(3) if cert(b,d%6,mid(a,z,l)) and cert(c,e%6,mid(a,z,l)))

def root(t,d,mask):
 k=3*(d[1]%2)+(0 if d[2]%2 else 2 if d[2]%3==2 else 1)
 if t==3:
  ds=[(0,1,0)[i] if mask>>i&1 else 3 for i in range(3)];code=ROOT3[8*k+mask]
 else:
  assert t==2 and mask==7;ds=list(map(int,str(DIRECT2[k]).zfill(3)));code=ROOT2[k]
 pairs=[divmod(int(x),3) for x in str(code).zfill(3*t)]
 assert all(a!=z and a<3 and z<3 for a,z in pairs)
 cnt=[[0]*3 for _ in range(3)]
 for i,c in enumerate(ds):
  assert (c<3)==bool(mask>>i&1)
  if c<3:cnt[i][c]+=1;cnt[(i+1)%3][c]+=1
 for j,(a,z) in enumerate(pairs):
  i=j//t;cnt[i][a]+=1;cnt[(i+1)%3][z]+=1
 for b in range(3):assert tuple(cnt[b][(b+i)%3] for i in (1,2))==quotas(b,d[b])
 return ds,pairs

def local_check():
 n=0
 for b,c,d,e,a,z in product(range(3),range(3),range(6),range(6),range(3),range(3)):
  if b==c or a==z:continue
  l=leaf_choice(b,c,d,e,a,z)
  assert primitive(mid(a,z,l),mid(l));n+=1
 for r,s in product(range(6),repeat=2):
  for m in range(8):root(3,[0,r,s],m)
  root(2,[0,r,s],7)
 return n

def literal(n,t,seed):
 rng=Random(seed);bulk=[0,1,2];parents=[None]*3;E=[(0,1),(1,2),(0,2)]
 for v in range(3,n):
  u,w=rng.choice(E);parents.append((u,w));bulk.append(3-bulk[u]-bulk[w]);E.extend([(u,v),(w,v)])
 direct=set(E) if t==2 else {e for e in E if rng.randrange(2)}
 # path record [u,v,length/"D", endpoint colors]. v=None denotes a pendant.
 pieces=[];bundles={};d=[0]*n
 def add(u,v,L):
  p=[u,v,L,bulk[u],None if v is None else bulk[v]];pieces.append(p);d[u]+=1
  if v is not None:d[v]+=1
  return p
 for u,v in E:
  m=t if v<3 else (2 if all(tuple(sorted((w,v))) in direct for w in parents[v]) else 3)
  m+=rng.randrange(3)
  bundles[(u,v)]=[add(u,v,rng.choice(('D',3))) for _ in range(m)]
  for _ in range(rng.randrange(5)):add(u,v,2)
  for _ in range(rng.randrange(3)):add(u,v,rng.randrange(4,9))
 for u,v in direct:d[u]+=1;d[v]+=1
 for u in range(n):
  for _ in range(rng.randrange(5)):add(u,None,rng.randrange(1,8))
  for _ in range(rng.randrange(3)):add(u,u,rng.randrange(4,9))
 mask=sum((tuple(sorted((b,(b+1)%3))) in direct)<<b for b in range(3))
 ds,wp=root(t,d,mask);dc={}
 for i,c in enumerate(ds):
  j=(i+1)%3;e=tuple(sorted((i,j)))
  if c<3:dc[e]=c
  for p,(a,z) in zip(bundles[e],wp[i*t:(i+1)*t]):
   p[3:]=[a,z] if i<j else [z,a]
 for v in range(3,n):
  u,w=parents[v]
  for p,q in ((u,w),(w,u)):
   ep=tuple(sorted((p,v)));eq=tuple(sorted((q,v)));marker=bulk[q]
   if ep in direct:dc[ep]=bulk[p]
   r=quotas(bulk[v],d[v])[(marker-bulk[v])%3-1]-(eq in direct)
   assert 0<=r<=len(bundles[ep])
   for path in bundles[ep][:r]:path[4]=marker # child is newer, hence second endpoint
 P=[profile(bulk[u],d[u]) for u in range(n)];actual=[[0,0,0] for _ in range(n)];edges=[]
 def fresh():actual.append([0,0,0]);return len(actual)-1
 def edge(u,v,c):actual[u][c]+=1;actual[v][c]+=1;edges.append((u,v))
 for (u,v),c in dc.items():edge(u,v,c)
 assert set(dc)==direct
 for u,v,L,a,z in pieces:
  if L=='D':
   w=fresh();l=fresh();c=leaf_choice(bulk[u],bulk[v],d[u],d[v],a,z);edge(u,w,a);edge(v,w,z);edge(w,l,c);continue
  if v is None:
   if L==1:word=[a]
   else:
    word=[a,next(c for c in range(3) if primitive(P[u],mid(a,c)))]
    while len(word)<L:word.append(next(c for c in range(3) if c!=word[-2]))
   v=fresh()
  else:
   if L==2:word=[a,z]
   else:
    word=next([a,*w,z] for w in product(range(3),repeat=L-2)
      if primitive(P[u],mid(a,w[0])) and primitive(P[v],mid(w[-1],z)) and
      all(x!=y for x,y in zip([a,*w,z],[a,*w,z][2:])))
  prev=u
  for i,c in enumerate(word):
   nxt=v if i==len(word)-1 else fresh();edge(prev,nxt,c);prev=nxt
 assert actual[:n]==P
 assert all(primitive(actual[u],actual[v]) for u,v in edges)
 return len(edges)

if __name__=='__main__':
 print('decorated local obligations',local_check(),'root residue/mask checks',36*9)
 total=0
 for i in range(600):total+=literal(3+i%28,2+i%2,2026120800+i)
 print('PASS literal networks=600 edges='+str(total))
