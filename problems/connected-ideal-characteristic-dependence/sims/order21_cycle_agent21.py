#!/usr/bin/env python3
from itertools import combinations,product
from collections import Counter
from functools import lru_cache
import sys,time

def bits(x):
 while x:
  a=x&-x;yield a.bit_length()-1;x^=a

def add(a,u,v):
 a[u]|=1<<v;a[v]|=1<<u

def defect(d):return (d-5)*(d-6)//2
def singular(u,v,L):return u<L and v<L and (u-v)%L in (1,L-1)

def valid(a, L=0,partial=False):
 for u in range(len(a)):
  for v in range(u):
   common=a[u]&a[v]
   if a[u]>>v&1:
    if common.bit_count()>(3 if singular(u,v,L) else 2) or any(a[x]&common for x in bits(common)):return False
   elif common.bit_count()>2:
    # three common neighbors would require a K4 (whether uv is edge or not)
    return False
   elif common.bit_count()==2 and any(not a[x]&common for x in bits(common)):
    if not partial or u<L or v<L or common&((1<<L)-1):return False
 return True

def choices(L,budget):
 # each original C-label has three boundary visits; skip one at most.
 # (d, tuple per visit; -1 no break, >=0 break with singleton count)
 by=[]
 for a in range(2):
  for skipped in (range(3) if a else [-1]):
   for z in product(range(3),repeat=3):
    if skipped>=0 and z[skipped]:continue
    s=sum(z); d=8-a+s
    if not 7<=d<=9:continue
    w=list(z)
    if a:w[skipped]=-1
    by.append((d,tuple(w)))
 assert len(set(by))==len(by)
 seen=set();seq=[0]*(3*L)
 def rec(i,left):
  if i==L:
   # Circular runs of triangle-witness labels; at each break insert singleton arcs.
   br=[j for j,x in enumerate(seq) if x>=0]
   w=[]
   for j,k in enumerate(br):
    w.extend([0]*seq[k]);w.append((br[(j+1)%len(br)]-k)%(3*L))
   if any(x>L-3 for x in w):return
   w=tuple(w);r=w[::-1]
   can=min([w[j:]+w[:j] for j in range(len(w))]+[r[j:]+r[:j] for j in range(len(w))])
   if can not in seen:
    seen.add(can);yield can
   return
  for d,t in by:
   c=defect(d)
   if c+(L-i-1)>left:continue
   for j in range(3):seq[i+j*L]=t[j]
   yield from rec(i+1,left-c)
 yield from rec(0,budget)

def arc_masks(w,L):
 start=0; masks=[]
 for k in w:
  masks.append(sum(1<<((start+j)%L) for j in range(k+1)))
  start+=k
 return masks

def rotate(m,k,L):return ((m<<k)|(m>>(L-k)))&((1<<L)-1)

def merged_partitions(masks,L,m):
 B=len(masks)
 opt=[]
 for i,j in combinations(range(B),2):
  a,b=masks[i],masks[j]
  if a&(b|rotate(b,1,L)|rotate(b,L-1,L)|rotate(b,2,L)|rotate(b,L-2,L)):continue
  # closure distance two; combined neighbor set cannot include two adjacent components.
  opt.append((i,j))
 p=list(range(B))
 def rec(k,used,nmerge):
  if k==len(opt):
   if B-nmerge<=m:yield tuple(p)
   return
  if B-nmerge-(len(opt)-k)>m:return
  yield from rec(k+1,used,nmerge)
  u,v=opt[k]
  if not used>>u&1 and not used>>v&1:
   p[v]=u
   yield from rec(k+1,used|(1<<u)|(1<<v),nmerge+1)
   p[v]=v
 yield from rec(0,0,0)

def make_base(w,p,L):
 masks=arc_masks(w,L);roots=sorted(set(p));lab={r:L+i for i,r in enumerate(roots)};q=[lab[r] for r in p]
 a=[0]*(L+len(roots))
 for i in range(L):add(a,i,(i+1)%L)
 for i,U in enumerate(masks):
  for j in bits(U):add(a,q[i],j)
  if q[i]==q[(i+1)%len(q)]:return
  add(a,q[i],q[(i+1)%len(q)])
 # A C-neighbor has exactly one occurrence at each original label.
 for i in range(L):
  for j in bits(a[i]):
   if (a[i]&a[j]).bit_count() != (3 if singular(i,j,L) else 2):return
 if not valid(a,L,True):return
 return a

def chord_options(a,L):
 cm=(1<<L)-1
 ret=[]
 for u,v in combinations(range(L,len(a)),2):
  if a[u]>>v&1:continue
  A,B=a[u]&cm,a[v]&cm
  if A&B or any(a[x]&B for x in bits(A)):continue
  ret.append((u,v))
 return ret

def final(a,L,n):
 if len(a)!=n or min(x.bit_count() for x in a)<5 or max(x.bit_count() for x in a)>10:return False
 if not valid(a,L):return False
 if any((a[u]&a[v]).bit_count()!=(3 if singular(u,v,L) else 2) for u in range(len(a)) for v in bits(a[u]) if v>u):return False
 E=sum(x.bit_count() for x in a)//2
 F=sum((a[u]&a[v]).bit_count() for u in range(len(a)) for v in bits(a[u]) if v>u)//3
 return n-E+F==1

def complete(a,L,n,stats):
 m=len(a);K=n-m;B=m-L
 # Existing vertices already induce their final graph.
 if not valid(a,L):return
 stats['valid_base']+=1
 E=[(u,v) for u in range(L,m) for v in bits(a[u]) if v>u]
 need=[2-(a[u]&a[v]).bit_count() for u,v in E]
 if any(x<0 for x in need):return
 if K==0:
  if not any(need) and final(a,L,n):return a
  return
 if K==1:
  if any(x>1 for x in need):return
  U=0
  for (u,v),k in zip(E,need):
   if k:U|=(1<<u)|(1<<v)
  if not 5<=U.bit_count()<=10:return
  b=a+[U]
  for v in bits(U):b[v]|=1<<m
  if final(b,L,n):return b
  return
 # enumerate every possible interior boundary-neighbor set
 cand=[]
 for mask in range(1<<B):
  if not 6-K<=mask.bit_count()<=10:continue
  U=mask<<L;b=a+[U]
  for v in bits(U):b[v]|=1<<m
  if not valid(b,L):continue
  em=0
  for j,(u,v) in enumerate(E):
   if U>>u&1 and U>>v&1:
    if not need[j]:break
    em|=1<<j
  else:cand.append((U,em))
 ix=[[i for i,(U,em) in enumerate(cand) if em>>j&1] for j in range(len(E))]
 stats['masks']+=len(cand)
 def finish(chosen):
  b=a+[0]*K
  for j,i in enumerate(chosen):
   U=cand[i][0];b[m+j]=U
   for v in bits(U):b[v]|=1<<(m+j)
  P=list(combinations(range(m,n),2))
  for z in range(1<<len(P)):
   c=b.copy()
   for j,(u,v) in enumerate(P):
    if z>>j&1:add(c,u,v)
   if final(c,L,n):return c
 def rec(chosen,rem):
  if len(chosen)==K:
   if not any(rem):return finish(chosen)
   return
  positive=[j for j,x in enumerate(rem) if x]
  if not positive:
   zero=[j for j,(U,em) in enumerate(cand) if not em]
   for extra in product(zero,repeat=K-len(chosen)):
    x=finish(chosen+list(extra))
    if x:return x
   return
  opts=None
  for j in positive:
   q=[i for i in ix[j] if all(rem[h]>0 for h in bits(cand[i][1]))]
   if not q:return
   if opts is None or len(q)<len(opts):opts=q
  for i in opts:
   U,em=cand[i]
   if any((U&cand[z][0]).bit_count()>2 for z in chosen):continue
   rr=rem.copy()
   for h in bits(em):rr[h]-=1
   x=rec(chosen+[i],rr)
   if x:return x
 return rec([],need)

def run(n,L):
 budget=n*(n-1)//2-9*n+24-5*L
 print('start',n,L,budget,flush=True)
 stats=Counter();t=time.monotonic();m=n-L
 for w in choices(L,budget):
  stats['words']+=1
  masks=arc_masks(w,L)
  for p in merged_partitions(masks,L,m):
   stats['partitions']+=1
   a=make_base(w,p,L)
   if a is None:continue
   stats['forced_base']+=1
   B=len(a)-L;K=n-len(a);opt=chord_options(a,L)
   # number of outside edges from chi=1 and singular incidence
   ex=n*3-3-sum(a[i].bit_count()-2 for i in range(L))
   # total edges of Y=3n+L-3. subtract L C edges and cross edges.
   e0=sum((a[i]&~((1<<L)-1)).bit_count() for i in range(L,len(a)))//2
   remain=ex-e0
   # K interior degree sum between 5K and 10K, with <=K(K-1)/2 internal edges.
   lo=max(0,remain-10*K)
   hi=remain-max(0,5*K-K*(K-1)//2)
   if K==0:lo=hi=remain
   if hi<lo or len(opt)<lo:continue
   for h in range(lo,min(hi,len(opt))+1):
    for chords in combinations(opt,h):
     stats['chord_sets']+=1
     b=a.copy()
     for u,v in chords:add(b,u,v)
     # min-degree and defect bound; actual degrees of C fixed; outside max after K additions
     if any(x.bit_count()>10 or x.bit_count()+K<5 for x in b):continue
     if sum(defect(max(5,x.bit_count())) for x in b)>budget:continue
     # at K=0 all degrees complete; at K>=1 extra interior edges cannot reduce defect (d>=5)
     v=complete(b,L,n,stats)
     if v:
      print('FOUND',n,L,v,stats,flush=True);return v
  if stats['words']%10000==0:print('progress',stats,round(time.monotonic()-t,2),flush=True)
 print('DONE',n,L,dict(stats),round(time.monotonic()-t,2),flush=True)
if __name__=='__main__':
 n=int(sys.argv[1]);L=int(sys.argv[2]);run(n,L)
