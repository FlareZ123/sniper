#!/usr/bin/env python3
"""Exact rational diagnostics for local null-collision orbit amplification."""
from fractions import Fraction as F
from math import comb
import random

def moments(l,delta):
 h=l//2; base=F(4,3)**h
 mass=[F(comb(l,k),2**l)*(1-delta+delta*F((-1)**k*(3**(l-k)+3**k),2)) for k in range(l+1)]
 assert all(x>=0 for x in mass) and sum(mass)==1 and mass==mass[::-1]
 for q in range(l+1):
  value=F(0)
  for k,w in enumerate(mass):
   value+=w*sum(F(comb(q,j)*comb(l-q,k-j),comb(l,k))*F(3)**(h-q-k+2*j) for j in range(max(0,k-l+q),min(q,k)+1))
  assert value==base*(1-delta+delta*(2**(l-1) if q in (0,l) else 0))
 toggle=sum(w*F(3)**abs(h-k) for k,w in enumerate(mass))/2
 assert toggle<=base*(1-delta)
 return toggle,base*(1-delta)

def shell_test():
 cases=0
 for l in range(2,26,2):
  moments(l,F(1,4**l));cases+=1
 for l,d in [(2,F(1,10)),(4,F(5,248)),(6,F(53,16820)),(8,F(289,518608)),(10,F(6413,67499420))]:
  t,m=moments(l,d);assert t==m;cases+=1
 return cases

def evalrow(x,cols):return sum(((x&c).bit_count()&1)<<i for i,c in enumerate(cols))
def Q(x):return (x.bit_count()//2)&1

def sample_family(k,d,seed):
 r=2*d+1; f=1<<(r-1); e=1; core=[]
 for i in range(d):
  a,b=1<<(2*i),1<<(2*i+1);core.extend((a,b,a^b))
 def rep(h):return min(h,h^f,h^e,h^f^e)
 excluded={rep(c) for c in core}; rng=random.Random(seed)
 choices=[h for h in range(1<<r) if rep(h)==h and h not in excluded]
 hs=rng.sample(choices,k)
 cols=[c for h in hs for c in (h,h^f,h^e,h^f^e)]+core
 n=len(cols);m=n//2-1;S=rng.sample(range(f,2*f),m-1)+[e]
 assert len(set(cols))==n
 rows=[evalrow(x,cols) for x in S]
 assert len(set(rows))==m and all(z.bit_count()%2==0 for z in rows)
 for z in rows:assert all(((z>>(4*j))&15).bit_count()==2 for j in range(k))
 for x,z in zip(S,rows):
  qc=sum(((x>>(2*i))&3)!=0 for i in range(d))&1
  assert Q(z)==((k&1)^qc)
 for v in range(f):
  s=sum((-1)**((sum(((x>>(2*i))&3)!=0 for i in range(d))+(x&v).bit_count())&1) for x in range(f))
  assert abs(s)==2**d
 mismatch=min(sum((Q(z)^((x&v).bit_count()&1)^a) for x,z in zip(S,rows)) for v in range(1<<r) for a in (0,1))
 return n,m,mismatch

def collision_test():
 rng=random.Random(301165);checked=0
 for _ in range(50):
  k=2;tail=4;n=4*k+tail;rows=[]
  for _ in range(5):
   x=0
   for j in range(k):x|=rng.choice([i for i in range(16) if i.bit_count()==2])<<(4*j)
   x|=rng.choice([i for i in range(16) if i.bit_count()%2==0])<<(4*k);rows.append(x)
  for y in range(1<<n):
   for j in range(k):
    z=(y>>(4*j))&15
    if z not in (0,15):continue
    yp=y^(15<<(4*j))
    assert (y.bit_count()^yp.bit_count())&1==0
    assert all((y^b).bit_count()==(yp^b).bit_count() for b in rows)
    checked+=1
 return checked

if __name__=='__main__':
 print({'rational_block_cases':shell_test(),'toggle_identities':collision_test(),'construction':sample_family(24,4,30)})
