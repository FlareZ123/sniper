"""Exact odd=11, even=15 packing certificate. Python 3 standard library.
Input: stdout of cluster_four_odd11_anchor_agent8.cpp.
"""
from itertools import combinations
from functools import reduce
from math import gcd
import sys

def norm(P):
 a=tuple(x-P[0] for x in P); g=reduce(gcd,a);return tuple(x//g for x in a)

def fits(Q,p):
 q=set(Q); L=p[-1]
 return any((b-a)%L==0 and all(a+(b-a)//L*x in q for x in p) for a,b in combinations(Q,2))

def scalar_palettes(path):
 rows=[]
 for ln in open(path):
  n,d,*a=map(int,ln.split());rows.append((n,d,tuple(tuple(a[j*d:(j+1)*d]) for j in range(n))))
 assert len(rows)==53
 patterns={tuple(x[0] for x in P) for n,d,P in rows if d==1}
 ratios={(r//gcd(r,p[-1]),p[-1]//gcd(r,p[-1])) for p in patterns for r in p[1:-1]}
 reps=set(); raw=0; ratio_count=0; per=[]
 for n,d,P in rows:
  if n!=11:continue
  if d==1:
   reps.add(norm([p[0] for p in P]));continue
  assert d==2
  assert max(sum((x[0]-p[0])*(q[1]-p[1])==(x[1]-p[1])*(q[0]-p[0]) for x in P) for p,q in combinations(P,2))<=8
  cand=set()
  for p,m,q in combinations(P,3):
   for r,L in ratios:
    a=L*(m[0]-p[0])-r*(q[0]-p[0]); b=L*(m[1]-p[1])-r*(q[1]-p[1])
    if a*b>=0:continue
    g=gcd(a,b);cand.add((abs(b)//g,abs(a)//g))
  ratio_count+=len(cand)
  local=set()
  for x,y in cand:
   Q=[a*x+b*y for a,b in P]
   if any(a>=b for a,b in zip(Q,Q[1:])):continue
   q=norm(Q)
   if not any(fits(q,p) for p in patterns):continue
   local.add(q);reps.add(q)
  raw+=len(local);per.append(len(local))
 print('PATTERNS',len(patterns),'TRIPLE RATIOS',len(ratios),'CANDIDATE RAYS',ratio_count,'SPECIALIZATIONS',raw,'DISTINCT',len(reps),'PER',per)
 assert (len(patterns),len(ratios),ratio_count,raw,len(reps))==(20,51,7637,12,16)
 large=sorted(q for q in reps if q[-1]>=12)
 print('AFTER HULL FILTER',len(large),'MAX DIAMETER',max(q[-1] for q in large))
 assert len(large)==11 and max(q[-1] for q in large)==13
 return large

def restricted(A):return frozenset(a+b for a,b in combinations(A,2))

def shapes(Q,Emax):
 ans=set()
 for p in Q[:-8]:
  D=sorted(q-p for q in Q if q>=p); Dset=set(D)
  for a in range(3,6):
   b=10-a
   for tail in combinations(D[1:],a-1):
    A=(0,)+tail
    Y=[y for y in D[1:] if all(x+y in Dset for x in A)]
    if len(Y)<b-1:continue
    RA=restricted(A)
    if len(RA)>Emax:continue
    for t in combinations(Y,b-1):
     B=(0,)+t
     if a==b and A>B:continue
     RB=restricted(B)
     if len(RB)>Emax:continue
     H=(tuple(sorted(p+x for x in RA)),tuple(sorted(p+x for x in RB)))
     L=(tuple(p+2*x for x in A),tuple(p+2*x for x in B))
     ans.add((L,H))
 return sorted(ans)

def candidate(shape,w,Q2,Emax):
 L,H=shape
 la=frozenset(2*x+w for x in L[0]);lb=frozenset(2*x-w for x in L[1])
 if la&lb:return None
 ea=frozenset(2*x+w for x in H[0]);eb=frozenset(2*x-w for x in H[1])
 E=ea|eb
 if len(E)>Emax or E&Q2:return None
 return la|lb,E

def search(cs,L,E,k,Emax):
 global nodes
 nodes+=1
 if k==0:return []
 cs=[(l,e) for l,e in cs if not(l&L) and len(e|E)<=Emax]
 if len(cs)<k:return None
 for i,(l,e) in enumerate(cs[:len(cs)-k+1]):
  result=search(cs[i+1:],L|l,E|e,k-1,Emax)
  if result is not None:return [(l,e)]+result
 return None

def solve(Q,Emax):
 global nodes
 nodes=0
 Q2=frozenset(2*x for x in Q); S=shapes(Q,Emax)
 internal=set()
 for sh in S:
  H=sh[1]
  for a in H[0]:
   for b in H[1]:
    c=candidate(sh,b-a,Q2,Emax)
    if c is not None:internal.add(c)
 def order(cs):return sorted(cs,key=lambda c:(len(c[1]),tuple(sorted(c[1])),tuple(sorted(c[0]))))
 v=search(order(internal),frozenset(),frozenset(),4,Emax)
 if v is not None:return v
 anchors=set(); shift_count=0; aligned_count=0
 for sh0 in S:
  H0=sh0[1]
  if sum(map(len,H0))>Emax:continue
  w0set=set()
  for sh in S:
   H=sh[1]
   plus={x-y for x in H0[0] for y in H[0]}|{y-x for x in H0[1] for y in H[1]}
   minus={x-y for x in H0[0] for y in H[1]}|{y-x for x in H0[1] for y in H[0]}
   # w_i=+w0+2*plus or w_i=-w0-2*minus, hence w0=-plus-minus.
   w0set.update(-a-b for a in plus for b in minus)
  shift_count+=len(w0set)
  for w0 in w0set:
   c0=candidate(sh0,w0,Q2,Emax)
   if c0 is None or len(c0[1])!=sum(map(len,H0)):continue
   anchors.add(c0)
 for L0,E0 in anchors:
  cs=set()
  for sh in S:
   H=sh[1]
   ws={e-2*x for e in E0 for x in H[0]}|{2*x-e for e in E0 for x in H[1]}
   for w in ws:
    c=candidate(sh,w,Q2,Emax)
    if c is not None and not(c[0]&L0) and len(c[1]|E0)<=Emax:cs.add(c)
  aligned_count+=len(cs)
  v=search(order(cs),L0,E0,3,Emax)
  if v is not None:return [(L0,E0)]+v
 print('NO',Q,'shapes',len(S),'internal',len(internal),'anchor_shifts',shift_count,'anchors',len(anchors),'aligned',aligned_count,'nodes',nodes,flush=True)
 return None

if __name__=='__main__':
 for Q in scalar_palettes(sys.argv[1]):
  result=solve(Q,15)
  if result is not None:print('FOUND',Q,result);sys.exit(1)
 print('COMPLETE NO')
