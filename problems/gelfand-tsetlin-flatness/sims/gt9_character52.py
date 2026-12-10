import itertools as it,math,functools as ft,collections as co
import numpy as np
from fractions import Fraction as Q
K=9;N=math.factorial(K)
P=np.array(list(it.permutations(range(K))),dtype=np.int16);INV=np.argsort(P,axis=1).astype(np.int16)
WEIGHTS=[math.factorial(K-i-1) for i in range(K)]
def cycles(p):
 seen=0;out=[]
 for i in range(K):
  if seen>>i&1:continue
  c=0;j=i
  while not(c>>j&1):c|=1<<j;j=int(p[j])
  seen|=c;out.append(c)
 return tuple(out)
C=[cycles(p) for p in P];CTS=[tuple(sorted(m.bit_count() for m in c)) for c in C]
SP=sorted(set(C));SID={c:i for i,c in enumerate(SP)};IDX=np.array([SID[c] for c in C],np.int64)
assert len(SP)==21147

def sign(p):return (-1)**sum(x>y for i,x in enumerate(p) for y in p[i+1:])
@ft.lru_cache(None)
def powercoeff(ct,t):
 if min(t,default=0)<0:return 0
 if not ct:return int(not any(t))
 z=ct[-1]
 return sum(powercoeff(ct[:-1],t[:i]+(v-z,)+t[i+1:]) for i,v in enumerate(t) if v>=z)
@ft.lru_cache(None)
def chi(mu,ct):return sum(sign(p)*powercoeff(ct,tuple(mu[i]+p[i]-i for i in range(len(mu)))) for p in it.permutations(range(len(mu))))
def hookdim(mu):return N//math.prod(a-j+sum(b>j for b in mu[i+1:]) for i,a in enumerate(mu) for j in range(a))
@ft.lru_cache(None)
def compose(t):
 a=P[t][INV];z=np.zeros(N,np.int64)
 for i in range(K-1):z+=np.sum(a[:,i:i+1]>a[:,i+1:],axis=1,dtype=np.int64)*WEIGHTS[i]
 assert np.min(z)==0 and np.max(z)==N-1
 return z

def character_rows(mu,taus):
 ch=np.array([chi(mu,ct) for ct in CTS],np.int64)
 assert ch[0]==hookdim(mu) and int(ch@ch)==N and np.max(np.abs(ch))<=N
 rows={}
 for t in taus:
  a=np.zeros(len(SP),np.int64);np.add.at(a,IDX,ch[compose(t)]);rows[t]=a
 return rows

def full_groups(arcs):
 q=len(arcs[0]);s=[(0,)*q]*512
 for a in range(1,512):
  bit=a&-a;s[a]=tuple(x+y for x,y in zip(s[a^bit],arcs[bit.bit_length()-1]))
 keys=[];ids={};g=[]
 for cs in SP:
  v=tuple(sorted(s[a] for a in cs));j=ids.setdefault(v,len(keys))
  if j==len(keys):keys.append(v)
  g.append(j)
 return keys,np.array(g,np.int64)

def add(a,b,c=1):
 for u,v in b.items():
  x=a.get(u,0)+c*v
  if x:a[u]=x
  else:a.pop(u,None)

def localpart(c):
 c=abs(c)
 for p in (2,3,5,7):
  while c and c%p==0:c//=p
 return c
