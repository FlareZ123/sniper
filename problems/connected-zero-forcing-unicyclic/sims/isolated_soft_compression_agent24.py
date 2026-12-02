"""Literal gap-mask check of mixed-root concentration, no dependencies."""
from itertools import product
from functools import lru_cache
from random import Random

def add(a,b):
 return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def mul(a,b):
 z=[0]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  for j,w in enumerate(b):z[i+j]+=v*w
 return z
def dominates(a,b):
 return all((a[i] if i<len(a) else 0)>=(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))

@lru_cache(maxsize=16384)
def gaps(bs,hard,mask):
 k=len(bs);c=k+sum(bs);r=[];t=0
 for b in bs:r.append(t);t+=b+1
 marks={r[i] for i in range(k) if mask>>i&1}
 must={r[i] for i in range(k) if hard[i] or not mask>>i&1}
 z=[1]+[0]*(c-2)
 for m in range(1,c-1):
  for s in range(c):
   if any((v-s)%c<m for v in must):continue
   q=[(v-s+1)%c for v in marks if (v-s+1)%c<=m+1]
   if not q or max(q)-min(q)<=1:z[m]+=1
 return tuple(z)

def subsets(mask):
 s=mask
 while True:
  yield s
  if not s:break
  s=(s-1)&mask

def cone_check(bs,ts,hard):
 # Fix hard marks. Substitute x A_i=B_i+H_i for every soft i;
 # coefficient of each squarefree B/H monomial is a subset sum.
 k=len(bs);soft=sum((not h)<<i for i,h in enumerate(hard));hm=((1<<k)-1)^soft
 count=0
 for h in subsets(hm):
  d={s:(gaps(ts,hard,h|s),gaps(bs,hard,h|s)) for s in subsets(soft)}
  for K in subsets(soft):
   a=b=[0]
   for s in subsets(K):
    z=[0]*s.bit_count();a=add(a,z+list(d[s][0]));b=add(b,z+list(d[s][1]))
   assert dominates(a,b),(bs,ts,hard,h,K,a,b)
   count+=1
 return count

def isolated(h):return all(h[i] or h[(i+1)%len(h)] for i in range(len(h)))
def concentration_targets(bs,hard):
 positive=[i for i,b in enumerate(bs) if b];k=len(bs)
 soft=[i for i in positive if not (hard[i] and hard[(i+1)%k])]
 for i in soft or positive:yield tuple(sum(bs) if i==j else 0 for j in range(k))

def local_moves(bs,hard):
 k=len(bs);pos=[i for i,b in enumerate(bs) if b]
 for i in pos:
  if hard[i] and hard[(i+1)%k]:
   for j in pos:
    if i!=j:
     t=list(bs);t[j]+=t[i];t[i]=0;yield tuple(t)
 for r in range(k):
  a=(r-1)%k;b=r
  if not hard[r] and hard[a] and hard[(r+1)%k] and bs[a] and bs[b]:
   for i,j in [(a,b),(b,a)]:
    t=list(bs);t[j]+=t[i];t[i]=0;yield tuple(t)

def main():
 rng=Random(20261202);ct=cc=lt=lc=0
 for k in range(3,6):
  for hard in product((False,True),repeat=k):
   if not isolated(hard):continue
   for bs in product(range(3),repeat=k):
    if sum(b>0 for b in bs)<2:continue
    for ts in concentration_targets(bs,hard):
     cc+=cone_check(bs,ts,hard);ct+=1
 print('exhaustive isolated targets',ct,'cone coefficients',cc,flush=True)
 for _ in range(500):
  k=rng.randrange(3,8);hard=tuple(bool(rng.randrange(2)) for _ in range(k));bs=tuple(rng.randrange(4) for _ in range(k))
  for ts in local_moves(bs,hard):
   lc+=cone_check(bs,ts,hard);lt+=1
  if isolated(hard) and sum(b>0 for b in bs)>=2:
   for ts in concentration_targets(bs,hard):
    cc+=cone_check(bs,ts,hard);ct+=1
 print('total isolated targets',ct,'cone coefficients',cc,flush=True)
 print('arbitrary-pattern local moves',lt,'cone coefficients',lc,flush=True)
if __name__=='__main__':main()
