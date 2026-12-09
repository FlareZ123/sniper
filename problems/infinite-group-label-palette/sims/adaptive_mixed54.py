"""Exact adaptive two-piece certificate and literal graph construction.
Run with Python 3 (stdlib only). Degrees in predicates are residues mod 6.
"""
from itertools import product
from functools import lru_cache
from math import gcd
from random import Random
ROOT_WORD=[112657,121216,111315,111216,111656,121137,111313,111137,111327,111637,121167,111323,111167,111613,121116,111713,111667,111313,111636,111337,111316,111666,111635,111637]
ROOT_DIR=[333,233,323,223,331,230,322,220,323,332,230,321,220,332,230,200,233,223,231,220,223,231,120,230]
ROOT_Q=[111111,112211,111122,112211,111113,112213,111122,112213,111121,111112,112212,111123,112212,111122,112222,112233,112111,112122,112113,112122,112121,112112,112123,112122]
ROOT_LOOK=[0,1,2,3,4,5,6,7,0,1,8,3,9,10,11,12,0,1,2,3,13,14,6,15,0,16,2,17,4,18,6,19,0,16,8,20,9,21,11,22,0,16,2,17,13,23,6,19]

def mid(*cs):return tuple(cs.count(i) for i in range(3))
def prof(s,b=0,d=None):
 r,A,B=s;p=[0]*3;p[b]=(r if d is None else d)-A-B;p[(b+1)%3]=A;p[(b+2)%3]=B;return tuple(p)
def primitive(p,q):return gcd(*(a-b for a,b in zip(p,q)))==1
def cert(p,q,ids):
 z=tuple(a-b for a,b in zip(p,q));return any(0<abs(z[i])<=3 for i in ids) and any(x%2 for x in z) and any(x%3 for x in z)
def local(s,q,b=0):return cert(prof(s,b),q,tuple(i for i in range(3) if i!=b))
def good(s):
 r,A,B=s
 return not(r==3 and (A,B) in ((1,3),(3,1))) and local(s,mid(0)) and all(local(s,mid(0,c)) for c in (1,2)) and all(sum(local(s,mid(a,z)) for z in range(3))>=2 for a in range(3))
STATES=[s for s in product(range(6),range(1,4),range(1,4)) if good(s)]
BY_R=[[s for s in STATES if s[0]==r] for r in range(6)]
@lru_cache(None)
def rel(p,q,d):
 if not good(p) or not good(q):return False
 if d and not cert(prof(p),prof(q,1),[2]):return False
 if not all(any(local(p,mid(a,z,l)) and local(q,mid(a,z,l),1) for l in range(3)) for a,z in product(range(3),repeat=2) if a!=z):return False
 r,A,B=p;s,C,D=q
 return not(not d and r%2==s%2==1 and B==C==2 and A%2==D%2==1 and (A==1 or D==1))
def pair_rel(p,q,b,c,flag):return rel(p,q,flag) if (c-b)%3==1 else rel(q,p,flag)
@lru_cache(None)
def extend(p,q,r,h0,h1):
 return next((z for z in BY_R[r] if z[1]<=2+h0 and z[2]<=2+h1 and rel(q,z,h1) and rel(z,p,h0)),None)
def root(r,s,t,mask):
 k=ROOT_LOOK[24*(s%2)+8*(1 if t%2 else 2 if t==2 else 0)+mask]
 ds=list(map(int,str(ROOT_DIR[k]).zfill(3)));wp=[divmod(int(x),3) for x in str(ROOT_WORD[k]).zfill(6)]
 qs=list(map(int,str(ROOT_Q[k]).zfill(6)));ss=[(j,qs[2*i],qs[2*i+1]) for i,j in enumerate((r,s,t))]
 assert all(a<3 and z<3 and a!=z for a,z in wp)
 cnt=[[0]*3 for _ in range(3)]
 for i,c in enumerate(ds):
  assert (c<3)==bool(mask>>i&1)
  if c<3:cnt[i][c]+=1;cnt[(i+1)%3][c]+=1
 for j,(a,z) in enumerate(wp):
  i=j//2;cnt[i][a]+=1;cnt[(i+1)%3][z]+=1
 for b in range(3):
  assert tuple(cnt[b][(b+j)%3] for j in (1,2))==ss[b][1:]
  assert rel(ss[b],ss[(b+1)%3],bool(mask>>b&1))
 return ss,ds,wp

def exact_checks():
 assert len(STATES)==31
 counts=[0,0];checks=0
 for p,q,d in product(STATES,STATES,range(2)):
  if not rel(p,q,d):continue
  counts[d]+=1
  for r,h0,h1 in product(range(6),range(2),range(2)):
   assert extend(p,q,r,h0,h1) is not None;checks+=1
 assert counts==[934,594] and checks==36672
 for r,s,t,m in product(range(6),range(6),range(6),range(8)):root(r,s,t,m)
 print('PASS 31 states, 1528 oriented edge pairs, 36672 extensions, 1728 roots')

def literal(n,seed):
 rng=Random(seed);bulk=[0,1,2];parents=[None]*3;E=[(0,1),(1,2),(0,2)]
 for v in range(3,n):
  u,w=rng.choice(E);parents.append((u,w));bulk.append(3-bulk[u]-bulk[w]);E.extend([(u,v),(w,v)])
 direct={e for e in E if rng.randrange(2)}
 pieces=[];bundles={};d=[0]*n
 def add(u,v,L):
  p=[u,v,L,bulk[u],None if v is None else bulk[v]];pieces.append(p);d[u]+=1
  if v is not None:d[v]+=1
  return p
 for u,v in E:
  bundles[(u,v)]=[add(u,v,rng.choice(('D',3))) for _ in range(2+rng.randrange(3))]
  for _ in range(rng.randrange(6)):add(u,v,2)
  for _ in range(rng.randrange(3)):add(u,v,rng.randrange(4,9))
 for u,v in direct:d[u]+=1;d[v]+=1
 for u in range(n):
  for _ in range(rng.randrange(5)):add(u,None,rng.randrange(1,8))
  for _ in range(rng.randrange(3)):add(u,u,rng.randrange(4,9))
 mask=sum((tuple(sorted((b,(b+1)%3))) in direct)<<b for b in range(3))
 ss,ds,wp=root(*(x%6 for x in d[:3]),mask);dc={}
 for i,c in enumerate(ds):
  j=(i+1)%3;e=tuple(sorted((i,j)))
  if c<3:dc[e]=c
  for p,(a,z) in zip(bundles[e],wp[i*2:(i+1)*2]):p[3:]=[a,z] if i<j else [z,a]
 for v in range(3,n):
  u,w=parents[v]
  # The first parent is cyclic forward from child, then the second backward.
  if (bulk[u]-bulk[v])%3!=1:u,w=w,u
  eu=(u,v);ew=(w,v);h0=eu in direct;h1=ew in direct
  z=extend(ss[u],ss[w],d[v]%6,h0,h1);assert z is not None;ss.append(z)
  for p,q in ((u,w),(w,u)):
   ep=(p,v);eq=(q,v);marker=bulk[q]
   if ep in direct:dc[ep]=bulk[p]
   k=z[(marker-bulk[v])%3]-(eq in direct)
   assert 0<=k<=2
   for path in bundles[ep][:k]:path[4]=marker
 assert all(pair_rel(ss[u],ss[v],bulk[u],bulk[v],(u,v) in direct) for u,v in E)
 P=[prof(ss[u],bulk[u],d[u]) for u in range(n)];actual=[[0,0,0] for _ in range(n)];edges=[]
 assert all(min(p)>=0 for p in P)
 def fresh():actual.append([0,0,0]);return len(actual)-1
 def edge(u,v,c):actual[u][c]+=1;actual[v][c]+=1;edges.append((u,v))
 for (u,v),c in dc.items():edge(u,v,c)
 assert set(dc)==direct
 for u,v,L,a,z in pieces:
  if L=='D':
   assert a!=z
   w=fresh();l=fresh();c=next(c for c in range(3) if primitive(P[u],mid(a,z,c)) and primitive(P[v],mid(a,z,c)));edge(u,w,a);edge(v,w,z);edge(w,l,c);continue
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
 assert [tuple(p) for p in actual[:n]]==P
 assert all(primitive(actual[u],actual[v]) for u,v in edges)
 return len(edges)

if __name__=='__main__':
 exact_checks();total=sum(literal(3+i%35,2026120800+i) for i in range(1000))
 print('PASS literal networks=1000 edges='+str(total))
