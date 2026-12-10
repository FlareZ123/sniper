"""Exact diagnostics for bounded-core Kraft gap, reserve stocks and lane construction."""
from fractions import Fraction as Q
from itertools import product, combinations
from math import comb
from collections import defaultdict, Counter
import random
P=Q(2,3);q=1-P

def ud(C):
 C=set(C); S={y[len(x):] for x in C for y in C if x!=y and y.startswith(x)};seen=set()
 while S:
  if '' in S or S&C:return False
  k=frozenset(S)
  if k in seen:return True
  seen.add(k)
  S={x[len(y):] for x in S for y in C if x.startswith(y)}|{y[len(x):] for x in S for y in C if y.startswith(x)}
 return True

def mu(w):return P**w.count('a')*q**w.count('b')
def gap(C):
 cores=defaultdict(list)
 for w in C:
  assert 'a' in w
  if 'b' in w:cores[w.strip('a')].append(w)
 m=len(cores); s=1
 while 3**s<2*max(1,m):s+=1
 c=s+2; d=0
 for u,ws in cores.items():
  assert sum(map(mu,ws))<=mu(u)/q
 for _ in range(m+1):
  d1=2*d+c-1
  if not any(d<u.count('b')<=d1 for u in cores):break
  d=d1
 else:raise AssertionError('no empty rank interval')
 F=sum(map(mu,C),Q(0));lo=[w for w in C if w.count('b')<=d]
 assert sum(map(mu,lo),Q(0))+q**(2*d+1)<=1
 assert F-sum(map(mu,lo),Q(0))<=q**(2*d+1)/2
 assert 1-F>=q**(2*d+1)/2
 if d<=20:assert ud(lo+['b'*(2*d+1)])
 return d,1-F

def reserve_stock(W,delta,L):
 # counts of free depth-k prefixes by a-count, no literal tree needed
 assert P**L<=delta/2 and delta*3**L>1
 C=[1];R=None;total=0
 for k in range(1,max([L,*W])+1):
  new=[0]*(len(C)+1)
  for a,n in enumerate(C):new[a]+=n;new[a+1]+=n
  C=new;t=W.get(k,0);assert t%2==0
  assert t<=sum(n*2**a for a,n in enumerate(C))
  for a in range(len(C)-1,0,-1):
   z=min(C[a],t//2**a);C[a]-=z;t-=z*2**a;total+=z
  assert t==0
  if k==L:
   a=max(i for i,v in enumerate(C) if v);assert a>=1
   C[a]-=1;R=a
  while len(C)>1 and C[-1]==0:C.pop()
  assert C[0]==1 and min(C)>0
 return R,total

def lane(header,B,As):
 H=len(header);e=header.count('b')+2;rank=B+2;used=0;out=[]
 As=sorted(As);limit=max(As)-H-2
 def gen():
  for a in range(limit+1):
   for pos in combinations(range(a+rank-1),rank-1):
    p=set(pos);yield a,''.join('b' if i in p else 'a' for i in range(a+rank-1))+'b'
 G=gen()
 for A in As:
  for _ in range(2**e):
   a,w=next(G);assert a<=A-H-2
   out.append(header+w+'a'*(A-H-2-a));used+=1
 assert len(out)==len(set(out))
 assert all(not y.startswith(x) for x,y in zip(sorted(out),sorted(out)[1:]))
 assert Counter({k:v for k,v in profile(out).items()})==Counter({a+B:2**a*As.count(a) for a in set(As)})
 return out

def rank_lanes(header,groups,R):
 H=len(header);e=header.count('b')+R;out=[];target=Counter()
 for B,As in groups.items():
  As=sorted(As);limit=max(As)-H-R-1
  def gen():
   for a in range(limit+1):
    for pos in combinations(range(a+R-1),R-1):
     p=set(pos);yield a,''.join('b' if i in p else 'a' for i in range(a+R-1))+'b'
  G=gen()
  for A in As:
   target[A+B]+=2**A
   for _ in range(2**e):
    a,w=next(G);assert a<=A-H-R-1
    out.append(header+'b'*B+'a'+w+'a'*(A-H-R-1-a))
 assert len(out)==len(set(out))
 assert all(not y.startswith(x) for x,y in zip(sorted(out),sorted(out)[1:]))
 assert profile(out)==target
 return out

def marker_reserve_stock(W,delta,L,h):
 # Uniform gap delta for the non-marker subcode. The long-marker
 # theorem preserves one a-containing free subtree and b^h.
 T=sum(W.values());assert h>max(L,T+1) and q**h<=delta/4
 C=[1];R=None;total=0
 for k in range(1,max([L,h,*W])+1):
  new=[0]*(len(C)+1)
  for a,n in enumerate(C):new[a]+=n;new[a+1]+=n
  C=new
  if k==h:
   assert C[0]==1;C[0]=0
  t=W.get(k,0);assert t%2==0
  assert t<=sum(n*2**a for a,n in enumerate(C))
  for a in range(len(C)-1,0,-1):
   z=min(C[a],t//2**a);C[a]-=z;t-=z*2**a;total+=z
  assert t==0
  if k==L:
   a=max(i for i,v in enumerate(C) if v);assert a>=1
   C[a]-=1;R=a
  while len(C)>1 and C[-1]==0:C.pop()
  r=0 if k<h else 1
  assert len(C)>r and C[r]>0 and min(C[r:])>0
  if k>=h:assert C[0]==0 and C[1]>=h-T-1
 return R,total

def profile(C):
 W=Counter()
 for w in C:W[len(w)]+=2**w.count('a')
 return W

def main():
 rng=random.Random(33);codes=0;reserves=0
 for K in range(2,8):
  pool=[''.join(x) for k in range(1,K+1) for x in product('ab',repeat=k) if 'a' in x]
  for _ in range(1500):
   C=rng.sample(pool,rng.randrange(1,min(11,len(pool))+1))
   if not ud(C):continue
   d,delta=gap(C);codes+=1
   # Actual (larger) gap allows tractable symbolic reserve tests.
   L=1
   while P**L>delta/2 or delta*3**L<=1:L+=1
   for cutoff in [1,3,7]:
    W=profile(w for w in C if w.count('a')<=cutoff)
    R,n=reserve_stock(W,delta,L)
    assert R>=1 and n<=sum(W.values())
    reserves+=1
 # Test huge uniform analytic cutoff without materializing enormous dictionaries.
 for _ in range(2000):
  H=rng.randrange(1,20);S=2**(H+2);A=max(2*H+4,128*S)+rng.randrange(1000);B=rng.randrange(1,101)
  assert 2*comb(A+B-H,B+2)>=S*(A+1)*(A+2)
  assert comb(A-H,2)>=S
 # Literal small lane constructors: arbitrary B and repeated deadlines.
 lanes=0
 for _ in range(400):
  H=rng.randrange(1,5);head=''.join(rng.choices('ab',k=H));B=rng.randrange(0,8)
  As=[H+7+rng.randrange(12) for _ in range(rng.randrange(1,8) if B else 1)]
  As.sort();e=head.count('b')+2
  if any(2**e*(i+1)>comb(A+B-H,B+2) for i,A in enumerate(As)):continue
  lane(head,B,As);lanes+=1
 ranktests=0;markertests=0
 for _ in range(1000):
  H=rng.randrange(1,5);head=''.join(rng.choices('ab',k=H));R=rng.randrange(1,5);e=head.count('b')+R
  groups={B:[H+R+2+rng.randrange(25) for _ in range(rng.randrange(1,5))] for B in rng.sample(range(16),rng.randrange(1,6))}
  if any(2**e*(i+1)>comb(A-H-1,R) for As in groups.values() for i,A in enumerate(sorted(As))):continue
  rank_lanes(head,groups,R);ranktests+=1
 for _ in range(200):
  pool=[''.join(x) for k in range(1,6) for x in product('ab',repeat=k) if 'a' in x]
  C=rng.sample(pool,rng.randrange(1,5))
  if not ud(C):continue
  _,delta=gap(C);L=1
  while P**L>delta/2 or delta*3**L<=1:L+=1
  # use a delayed low-A word (synthetic profile permitted) to exercise post-marker stock;
  # retain slack by using only half the available slack in the delayed addition.
  W=profile(C);h=max(L,sum(W.values())+3)+2
  while q**h>delta/8:h+=1
  W[h+3]+=2
  marker_reserve_stock(W,delta/2,L+2,h+5);markertests+=1
 print('PASS',ranktests,'cross-rank literal constructions;',markertests,'post-marker stocks')
 print('PASS',codes,'UD bounded-core gap tests;',reserves,'symbolic reserve tests; 2000 large-rank capacity checks;',lanes,'literal lanes')
if __name__=='__main__':main()
