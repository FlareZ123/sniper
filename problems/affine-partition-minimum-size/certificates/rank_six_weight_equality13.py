"""Finite normal-space search for W=3/2, (0,2,8,0), classes QEE,QEE,EEEE,
with the two E normals distinct in each QEE class.
Uses rank-five type-Q seeds, exact mask parity, intersection and subdirection capacities.
"""
from itertools import combinations,combinations_with_replacement
from collections import defaultdict,Counter
from functools import lru_cache
import time
CAP=(0,1,2,4,5,7,10)
ALL64=(1<<64)-1
W5=(1<<32)-1
# Bit i represents the vector with binary coordinates i. XOR translation
# permutes the bits; no external solver or floating-point arithmetic.
MASK=[sum(1<<x for x in range(64) if x>>j&1) for j in range(6)]
def translate(m,x):
 for j in range(6):
  if x>>j&1:m=((m&~MASK[j])<<(1<<j))|((m&MASK[j])>>(1<<j))
 return m
@lru_cache(None)
def subs(d):
 if not d:return (1,)
 return tuple(sorted({m|translate(m,x) for m in subs(d-1) for x in range(1,64) if not m>>x&1}))

def dim(s):return s.bit_count().bit_length()-1
@lru_cache(None)
def join(a,b):
 for x in range(1,64):
  if b>>x&1 and not a>>x&1:a|=translate(a,x)
 return a

def span(xs):
 r=1
 for x in xs:r=join(r,x)
 return r

def extend(m,x):return m|translate(m,x)

def seeds():
 base=[(15,15,51,51),(15,51,85,105)]
 result=set()
 for it,t in enumerate(base):
  for i,j in ([(0,1),(0,2)] if it==0 else [(0,1)]):
   low=[v for z,v in enumerate(t) if z not in (i,j)]
   h1,h2=extend(t[i],8),extend(t[j],16)
   a,b=(low[0],h1,h2),(low[1],h1,h2)
   result.add(tuple(sorted((a,b))))
 # Exceptional distinct type Q: lift nonsunflower by e3, low plane on e3,e4.
 hs=[extend(x,8) for x in base[1]]; q=(1<<0)|(1<<8)|(1<<16)|(1<<24)
 for i in range(1,4):
  a=(q,hs[0],hs[i]); b=(q,*[hs[j] for j in range(1,4) if j!=i])
  result.add(tuple(sorted((a,b))))
 assert len(result)==6
 for a,b in result:
  assert span(a)==span(b)==W5
 return sorted(result)

@lru_cache(None)
def supermask(n):
 return tuple(s for d in range(dim(n),6) for s in subs(d) if n&s==n)

def cut_ok(ss):
 counts=Counter()
 for n in ss:
  for s in supermask(n):
   counts[s]+=1
   if counts[s]>CAP[dim(s)]:return False
 return True

def check_seed(a,b,verbose=False):
 ss=a+b;target=a[1]^a[2]
 assert target==b[1]^b[2]
 # Coactive every C block with all A and B blocks; single cut also necessary.
 allowed=[n for n in subs(3) if all(n&s!=1 for s in ss) and cut_ok(ss+(n,))]
 by=defaultdict(list)
 for i,x in enumerate(allowed):
  for j in range(i,len(allowed)):
   y=allowed[j]
   if x&y==1 or (x&W5==x and y&W5==y):continue
   by[x^y].append((i,j))
 print('seed',a,b,'allowed',len(allowed),'pair xor keys',len(by),flush=True)
 checked=set();counts=Counter(); survivors=[]
 for key,ps in by.items():
  qkey=key^target
  if key>qkey or qkey not in by:continue
  for i,j in ps:
   for k,l in by[qkey]:
    inds=tuple(sorted((i,j,k,l)))
    if inds in checked:continue
    checked.add(inds);counts['xor']+=1
    c=tuple(allowed[x] for x in inds)
    if sum(n&W5==n for n in c)>1 or span(c)!=ALL64:continue
    if any(x&y==1 for x,y in combinations(c,2)):continue
    counts['rank-intersection']+=1
    if not cut_ok(ss+c):continue
    counts['cut']+=1
    survivors.append(c)
    if verbose and len(survivors)<=5:print('SURVIVOR',c,flush=True)
 print('counts',dict(counts),flush=True)
 return survivors,counts

if __name__=='__main__':
 import sys
 start=time.monotonic()
 total=Counter()
 for i,(a,b) in enumerate(seeds()):
  if len(sys.argv)>1 and i!=int(sys.argv[1]):continue
  z,c=check_seed(a,b,True)
  print('seed',i,'time',time.monotonic()-start,'survivors',len(z),flush=True)
  assert not z
  total.update(c)
 if len(sys.argv)==1:
  assert total=={'xor':2288,'rank-intersection':32},total
  print('PASS: all six rank-five seeds excluded',dict(total),flush=True)
