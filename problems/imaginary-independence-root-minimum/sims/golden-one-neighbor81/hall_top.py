#!/usr/bin/env python3
"""Hall-ideal top clique lattice, colored exact lower shadow profile.
Special orientation: q in maximum K13, Q9 opposite, z one K neighbor q.
"""
from colored import C
from itertools import product,combinations
from functools import lru_cache
from collections import Counter

@lru_cache(None)
def libraries(k,t):
 # Topological labeling of at most t-1 free SCC blocks.
 # enumerate implications i -> j for i < j; closed sets give maximum cliques.
 result=set()
 for m in range(t):
  pairs=list(combinations(range(m),2))
  for mask in range(1<<len(pairs)):
   arcs=[pair for i,pair in enumerate(pairs) if mask>>i&1]
   ideals=tuple(s for s in range(1<<m) if all(not(s>>i&1) or s>>j&1 for i,j in arcs))
   if len(ideals)!=t:continue
   def walk(i,l1,l0,blocks):
    if i==m:
     # If any color-0 (nonneighbor of q) is free, the column matched to q
     # is in a free block, and every ideal containing any color-0 contains it.
     zeros=[i for i,(p,q) in enumerate(blocks) if q]
     if zeros and not any(all(not any(s>>i&1 for i in zeros) or s>>j&1 for s in ideals) for j in zeros):return
     result.add((tuple(blocks),ideals));return
    for p in range(l1+1):
     for q in range(l0+1):
      if p+q:walk(i+1,l1-p,l0-q,blocks+[(p,q)])
   walk(0,k,9-k,[])
 return tuple(sorted(result))

@lru_cache(None)
def intersection_signature(blocks,ideals):
 # IE grouped by four color-class sizes of intersections.
 # B=K\{q}, Q1=N(q) in Q, Q0=Q\N(q), q singled out.
 cnt=Counter();m=len(blocks)
 def color(s):return tuple(sum(blocks[i][j] for i in range(m) if s>>i&1) for j in range(2))
 for nonempty in range(1,1<<len(ideals)):
  inter=(1<<m)-1;union=0
  for l,s in enumerate(ideals):
   if nonempty>>l&1:inter&=s;union|=s
  i,j=color(inter);u,v=color(union);q=int(v==0);b=13-u-v-q
  cnt[b,i,j,q]+=(-1)**(nonempty.bit_count()+1)
 return tuple(sorted((sig,n)for sig,n in cnt.items()if n))

@lru_cache(None)
def signatures(k,t):
 return tuple(sorted(set(intersection_signature(bs,ids)for bs,ids in libraries(k,t))))

@lru_cache(None)
def shadow(sig,s,i,j,q):
 return sum(n*C(b,s)*C(c,i)*C(d,j)*C(e,q)for (b,c,d,e),n in sig)

def add_hall_top(M,k,t):
 assert M.forms['H-z']==(22,13) and M.forms['q-link']==(12+k,12)
 lib=signatures(k,t)
 print('HALL library',k,t,len(libraries(k,t)),len(lib),flush=True)
 vs=[M.var(('hall-top',j),1) for j in range(len(lib))]
 M.eq([(v,1) for v in vs],1,'hall top mass')
 x=[(nm[1],nm[2],nm[3],v)for v,nm in enumerate(M.names)if nm[0]=='X']
 # The shadow count is a lower bound for each exact color composition;
 # at rank 13 it is equal to the full count by construction of library.
 nrows=0
 for s in range(13):
  for i in range(k+1):
   for j in range(9-k+1):
    for q in range(2):
     h=s+i+j+q
     if h<2 or h>13 or q and j:continue
     vals=[shadow(sig,s,i,j,q) for sig in lib]
     if not any(vals) and h!=13:continue
     terms=[(v,C(a,i)*C(b,j))for z,a,b,v in x if z==s and a>=i and b>=j]
     row=[(v,val)for v,val in zip(vs,vals)if val]+[(v,-val)for v,val in terms if val]
     M.le(row,0,'hall colored shadow');nrows+=1
     if h==13:M.le([(v,-val)for v,val in row],0,'hall exact top')
 print('HALL rows',nrows,flush=True)

def add_unique_mixed_cap(M,k):
 """Unique maximum K13: every clique meeting Q has order <=12.
 Stronger conditional matching caps, using the proof's exact formula.
 """
 from colored import match_cap
 from collections import defaultdict
 a,b,R=12,9,13;b1=k;b0=b-k
 X=defaultdict(list);Y=defaultdict(list)
 for v,nm in enumerate(M.names):
  if nm[0]=='X':X[nm[1]].append((nm[2],nm[3],v))
  if nm[0]=='Y':Y[nm[1],nm[2]].append((nm[3],v))
 # A parent set on Q is nonempty, hence all of its extensions are bounded by 12.
 for i in range(b1+1):
  for j in range(b0+1):
   if i+j==0:continue
   for l,v in Y[i,j]:
    if i+j+l+int(j==0)>12:M.le([(v,1)],0,'unique no mixed top')
   for h1 in range(b1-i+1):
    for h0 in range(b0-j+1):
     if not h1+h0:continue
     for s in range(1,a+1):
      if i+j+h1+h0+s>12 or (j+h0==0 and i+h1+s+1>12):continue
      lhs=[(v,C(i+h1,i)*C(j+h0,j)*C(l,s))for l,v in Y[i+h1,j+h0]if l>=s]
      if not lhs:continue
      rhs=[]
      for l,v in Y[i,j]:
       if l<s or i+j+l+int(j==0)>12:continue
       cap=match_cap(l,b1-i,b0-j,b+l-12,b1+l-12+int(j==0),s,h1,h0)
       if cap<0:M.le([(v,1)],0,'unique impossible parent');continue
       if cap:rhs.append((v,-cap))
      M.le(lhs+rhs,0,'unique stricter matching')
 # Conditional count on B-subsets, every residual rectangle of positive Q rank
 # may not form a maximum clique. A maximum clique in residual graph can be pure B;
 # if a-s=12-s and clique cap 12-s it is harmless. (Original B excludes q.)
 # Any clique of base containing Q has order <=12; base itself cap12 since
 # unique 13-clique includes q. Link of q with Q positive has cap11;
 # pure B clique size 12, so use the positive Q parent cap above for link.
 for s in range(1,a):
  for h in range(1,a-s+1):
   for j1 in range(b1+1):
    for j0 in range(b0+1):
     if not j1+j0 or s+h+j1+j0>12 or (j0==0 and s+h+j1+1>12):continue
     lhs=[(v,C(s+h,s)*C(i,j1)*C(j,j0))for i,j,v in X[s+h]if i>=j1 and j>=j0]
     if not lhs:continue
     rhs=[]
     for i,j,v in X[s]:
      if i<j1 or j<j0:continue
      if s+i+j>12 or (i>0 and s+i+1>12):M.le([(v,1)],0,'unique impossible X parent');continue
      cap=match_cap(a-s,i,j,a+i+j-12,a+i-12,h,j1,j0)
      if cap<0:M.le([(v,1)],0,'unique impossible X matching');continue
      if cap:rhs.append((v,-cap))
     M.le(lhs+rhs,0,'unique X stricter matching')
