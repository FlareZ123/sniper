#!/usr/bin/env python3
"""Exhaustive exact Young-lattice joint-tier check through n=13."""
from collections import defaultdict

def complement(w,M):return w^((1<<M)-1)
def addable(p):
 for r in range(len(p)+1):
  if r==0 or r==len(p) or p[r-1]>p[r]:
   yield r, p[:r]+(p[r]+1,)+p[r+1:] if r<len(p) else p+(1,)
def extend(v,bit):
 w=defaultdict(int)
 for (p,last),a in v.items():
  for r,q in addable(p):
   if (r>last)==bit:w[q,r]+=a
 return w

def shape_vec(v):
 ans=defaultdict(int)
 for (p,last),a in v.items():ans[p]+=a
 return ans

def dot(x,y):return sum(a*y.get(p,0) for p,a in x.items())

def check(n,states):
 M=n-1;A=sum(1<<j for j in range(0,M,2));B=complement(A,M)
 vectors={w:shape_vec(v) for w,v in states.items()}
 assert len(vectors)==1<<M
 g=dot(vectors[A],vectors[A]);ab=dot(vectors[A],vectors[B])
 non=[w for w in vectors if w not in (A,B)]
 if not non:return
 diag=max(dot(vectors[w],vectors[w]) for w in non)
 h=max(dot(vectors[a],vectors[w]) for a in (A,B) for w in non)
 winners={(a,w) for a in (A,B) for w in non if dot(vectors[a],vectors[w])==h}
 if n>=8:
  def isD(w):
   gaps=[j+1 for j in range(M-1) if ((w>>j)&1)==((w>>(j+1))&1)]
   return gaps in ([2],[M-2])
  expected={(a,w) for a in (A,B) for w in non if isD(w) and (n%2 or a.bit_count()==w.bit_count())}
  assert winners==expected and len(winners)==(8 if n%2 else 4)
  assert diag<h<ab<=g and (ab==g)==bool(n%2)
  print(n,'patterns',len(vectors),'h',h,'nonalt_diag_max',diag,'alt_cross_winners',len(winners),'PASS')
 else:
  # For small n, enumerate all ordered pairs, not just the alternating side.
  best=max(dot(vectors[u],vectors[v]) for u in vectors for v in vectors if u in non or v in non)
  win=[(u,v) for u in vectors for v in vectors if (u in non or v in non) and dot(vectors[u],vectors[v])==best]
  print(n,'patterns',len(vectors),'h',best,'diag',diag,'joint_winners',len(win),'both_nonalt',sum(u in non and v in non for u,v in win))

states={0:{((1,),0):1}}
for n in range(2,14):
 states={w|(b<<(n-2)):extend(v,b) for w,v in states.items() for b in (0,1)}
 assert all(states.values())
 check(n,states)
