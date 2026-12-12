#!/usr/bin/env python3
"""Exhaustive small-grid, aligned one-extra, and marginal table certificates."""
from DirectionGap1315Agent28 import orbits, cover
from itertools import product
import sys
Q=17
C=(1,4,13,16)
A0=(0,1,3,15)
B0=(0,1,2,3,5,15)

def covers(A,B):
 r,s=len(A),len(B);pos={x:i for i,x in enumerate(B)}
 rows=[]
 for a in range(1,17):
  for b in range(17):
   v=[(a*x+b)%17 for x in A]
   if all(y in pos for y in v):
    rows.append((sum(1<<(i*s+pos[y]) for i,y in enumerate(v)),(a,b)))
 inc=[[i for i,(m,ab) in enumerate(rows) if m>>j&1] for j in range(r*s)]
 def dfs(rem,chosen):
  if not rem:
   yield tuple(sorted(rows[i][1] for i in chosen));return
  best=None;t=rem
  while t:
   l=t&-t;t-=l
   cs=[i for i in inc[l.bit_length()-1] if rows[i][0]&rem==rows[i][0]]
   if not cs:return
   if best is None or len(cs)<len(best):best=cs
   if len(cs)==1:break
  for i in best:yield from dfs(rem^rows[i][0],chosen+[i])
 yield from dfs((1<<(r*s))-1,[])

def align5(A,B):
 r=len(A);n=len(B)+1
 maps=[(a,b,tuple((a*x+b)%17 for x in A)) for a in range(1,17) for b in range(17)]
 hits=[]
 for c,d in product(range(17),repeat=2):
  H=[(c*x+d)%17 for x in A]
  need=[[int(y in B)+int(y==h) for y in range(17)] for h in H]
  cand=[(a,b,v) for a,b,v in maps if all(need[i][y] for i,y in enumerate(v))]
  if len(cand)<n:continue
  inc=[[sum(1<<j for j,(_,_,v) in enumerate(cand) if v[i]==y)
        for y in range(17)] for i in range(r)]
  def dfs(mask,chosen):
   if len(chosen)==n:
    assert all(not x for row in need for x in row)
    hits.append((c,d,tuple(sorted(cand[i][:2] for i in chosen))));return
   best=None;kbest=0
   for i in range(r):
    for y,k in enumerate(need[i]):
     if not k:continue
     av=mask&inc[i][y]
     if av.bit_count()<k:return
     if best is None or av.bit_count()<best.bit_count():best=av;kbest=k
   while best.bit_count()>=kbest:
    l=best&-best;best^=l;mask^=l;j=l.bit_length()-1
    v=cand[j][2];m2=mask
    for i,y in enumerate(v):
     need[i][y]-=1
     if not need[i][y]:m2&=~inc[i][y]
    dfs(m2,chosen+[j])
    for i,y in enumerate(v):need[i][y]+=1
  dfs((1<<len(cand))-1,[])
 return hits

def main():
 O={n:orbits(n) for n in range(4,12)}
 for n,expected in [(4,1),(5,0),(6,1),(7,0),(8,15),(9,1),(10,12),(11,7)]:
  h=[(A,B) for A in O[4] for B in O[n] if cover(A,B,n)]
  print("4x",n,"pairs",len(h),file=sys.stderr)
  assert len(h)==expected,(n,h)
  if n in (10,11):assert all(A!=(0,1,4,5) for A,B in h)
  if n==9:assert h[0][0]==(0,1,4,5)
  if n==6:assert h==[(A0,B0)]
 assert not any(cover(A,B,7) for A in O[5] for B in O[6])
 assert not any(cover(A,B,7) for A in O[5] for B in O[7])
 Qs={frozenset((a*x+b)%17 for x in range(1,17) if pow(x,8,17)==1)
     for a in range(1,17) for b in range(17)}
 assert len(Qs)==34
 assert max(len(S&T) for S in Qs for T in Qs if S!=T)==4
 pairs=0
 for A in O[5]:
  for B in O[7]:
   if not cover(A,B,8):continue
   pairs+=1
   assert B==(0,1,2,4,10,12,13)
   h=align5(A,B);assert len(h)==1,(A,B,h)
   c,d,fs=h[0];assert (c,d)==(0,14)
   KB=frozenset(B)|{d};assert KB in Qs
   KA=frozenset(x for x in range(17) if sorted((a*x+b)%17 for a,b in fs)==sorted(KB))
   assert KA in Qs and set(A)<=KA
   assert len({a for a,b in fs})==8
   assert any(len({(a*x+b)%17 for a,b in fs})==1 for x in range(17))
   print("5x7",A,B,h[0],"good times",sorted(KA),file=sys.stderr)
 assert pairs==7
 # Reverse of the unique 4x6 exact cover has no affine root across all six lows.
 ab=list(covers(A0,B0));assert len(ab)==1
 roots={y:[(pow(a,-1,17)*(y-b))%17 for a,b in ab[0]
           if (pow(a,-1,17)*(y-b))%17 not in A0] for y in B0}
 assert all(len(v)==2 for v in roots.values())
 assert not any(all((a*y+b)%17 in roots[y] for y in B0) for a,b in product(range(17),repeat=2))
 cases=[]
 for s in (8,9):
  for D in O[s]:
   for ac in covers(C,D):cases.append((C,C,D,tuple((a,0) for a in C),ac))
 for fs in ab:
  for s in (6,8):
   for D in O[s]:
    for ac in covers(A0,D):cases.append((A0,B0,D,fs,ac))
 assert len(cases)==13
 print(len(cases))
 for A,B,D,ab,ad in cases:
  print(len(B),len(D))
  for x in range(17):
   if x in A:continue
   def marg(S,fs):
    return [int(y not in S)+sum((a*x+b)%17==y for a,b in fs) for y in range(17)]
   print(x,*marg(B,ab),*marg(D,ad))

if __name__=="__main__":main()
