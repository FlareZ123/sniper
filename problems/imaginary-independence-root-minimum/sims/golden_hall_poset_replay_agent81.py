#!/usr/bin/env python3
"""Independent literal test of the Hall-SCC saturation and exact maximum-top formula."""
from math import comb
from functools import lru_cache
from itertools import product

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def bits(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x-=b

def top_cap(q,r,M):
 best=0
 for k in range(q+1):
  B=(q-k)*r+k*(k+1)//2
  if not 2*q-k<=M<=B:continue
  e=min(k*(k-1)//2,B-M)
  if k==0:z=1
  else:
   a=max(i for i in range(1,k+1) if i*(i-1)//2<=e); b=e-a*(a-1)//2
   z=2**a+2**b-1+k-a
  best=max(best,z)
 return best

def counts(rows,q,r):
 N=[0]*(1<<q); c=[0]*(q+r+1);cl=[]
 for S in range(1<<q):
  if S:
   b=S&-S;N[S]=N[S^b]|rows[b.bit_length()-1]
  s=S.bit_count();u=r-N[S].bit_count()
  for j in range(u+1):c[s+j]+=C(u,j)
  if s+u==r:cl.append(S)
 return c,cl,N

def mul(p,q):
 z=[0]*(len(p)+len(q)-1)
 for i,a in enumerate(p):
  for j,b in enumerate(q):z[i+j]+=a*b
 return z

def y(n):return [C(n,k) for k in range(n+1)]

@lru_cache(None)
def saturation_poly(q,r,W,comp):
 m=sum(W);c=[C(q,k)-C(m,k) for k in range(r+1)]
 for A in range(1<<len(W)):
  J=list(bits(A))
  if any(comp[i]&(A^(1<<i)) for i in J):continue
  p=y(r-sum(W[i] for i in J))
  for i in J:p=mul(p,[0]+y(W[i])[1:])
  c=[a+b for a,b in zip(c,p)]
 return c

def check(rows,q,r):
 R=list(rows)
 for j in range(q):
  for i in range(q):
   if R[i]>>j&1:R[i]|=R[j]
 allK=(1<<r)-1
 free=[i for i in range(q) if R[i]>>q==0];forced=((1<<q)-1)^sum(1<<i for i in free)
 blocks=[];used=0
 for i in free:
  if used>>i&1:continue
  b=sum(1<<j for j in free if R[i]>>j&1 and R[j]>>i&1)
  blocks.append(b);used|=b
 W=tuple(b.bit_count() for b in blocks);k=len(W);m=sum(W)
 rel=tuple(sum(1<<j for j,b in enumerate(blocks) if R[next(bits(a))]&b) for a in blocks)
 covers=[0]*k
 for i in range(k):
  for j in bits(rel[i]^(1<<i)):
   if not any((rel[i]>>h&1) and (rel[h]>>j&1) for h in range(k) if h not in (i,j)):covers[i]|=1<<j
 sat=tuple(allK if forced>>i&1 else R[i] for i in range(q))
 c,cl,N=counts(rows,q,r);cs,cls,NS=counts(sat,q,r)
 assert len(c)>r and not any(c[r+1:]) and cl==cls
 assert cs[:r+1]==saturation_poly(q,r,W,rel)
 assert all(a<=b for a,b in zip(saturation_poly(q,r,(1,)*k,rel),cs))
 M=sum(x.bit_count() for x in rows);Mmax=sum(x.bit_count() for x in sat)
 Mmin=q+forced.bit_count()+sum(w for w in W if w>1)+sum(x.bit_count() for x in covers)
 assert Mmin<=M<=Mmax
 assert Mmax==forced.bit_count()*r+sum(W[i]*W[j] for i in range(k) for j in bits(rel[i]))
 assert Mmin>=2*q-k
 tops=0
 for S in range(1<<q):
  full=sum(1<<i for i,b in enumerate(blocks) if S&b==b)
  active=sum(1<<i for i,b in enumerate(blocks) if S&b)
  partial=active^full
  targets=0
  for i in bits(full):targets|=covers[i]
  delta=partial.bit_count()+(targets&~active).bit_count()+bool(S&forced)
  s=S.bit_count();d=N[S].bit_count()-s
  assert d>=delta>=0
  assert N[S]&~NS[S]==0
  if delta==0:tops+=1
 assert tops==len(cl)
 assert len(cl)<=top_cap(q,r,M)
 return M,len(cl)

def main():
 total=0
 for r in range(2,7):
  for q in range(1,min(4,r-1)+1):
   if q*(r-1)>16:continue
   best={};opts=[[a for a in range(1<<r) if a>>i&1] for i in range(q)]
   for rows in product(*opts):
    m,t=check(rows,q,r);best[m]=max(best.get(m,0),t);total+=1
   assert set(best)==set(range(q,q*r+1))
   assert all(t==top_cap(q,r,m) for m,t in best.items())
   print(q,r,'graphs',2**(q*(r-1)),'PASS',flush=True)
 print('PASS total',total)
if __name__=='__main__':main()
