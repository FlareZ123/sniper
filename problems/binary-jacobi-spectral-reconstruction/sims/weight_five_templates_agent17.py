#!/usr/bin/env python3
"""Complete affine templates for weight-five binary Jacobi classification."""
from itertools import combinations, permutations, product
import argparse
def add(*vs):return tuple(sum(xs) for xs in zip(*vs))
E=(0,5);I=(1,2,3,4)
def matching(r):
 for re in range(3):
  ri=r-re
  if not 0<=ri<=4:continue
  for ge in combinations(E,re):
   for he in permutations(E,re):
    for gi in combinations(I,ri):
     for hi in permutations(I,ri):yield ge+gi,he+hi,re

def canonical(g,h,keep):
 # The first `keep` parameters encode ordered common values (or labeled matched
 # values in r=4); relabel the other parameters by first occurrence, preserving
 # their role as independent positive increments. Independent reversals/exchange.
 cand=[];n=len(g[0])-1
 for U,W in [(g,h),(h,g)]:
  for u in [U,U[::-1]]:
   for w in [W,W[::-1]]:
    arr=u+w;perm=list(range(keep));perm+=sorted(range(keep,n),key=lambda j:tuple(-v[j] for v in arr));perm+=[n]
    z=tuple(tuple(v[j] for j in perm) for v in arr);cand.append(z)
 return min(cand)

def low_templates(r):
 result=set()
 for gpos,hpos,re in matching(r):
  for ranks in product(range(r),repeat=r):
   t=max(ranks)+1
   if set(ranks)!=set(range(t)):continue
   # Pair-sum order for <=3 labels: all pairs share one label, so compare
   # by sorted rank pairs (equivalent to comparing missing label for r=3).
   pairs=list(combinations(range(r),2));groups={}
   for i,j in pairs:
    key=tuple(sorted((ranks[i],ranks[j])));groups.setdefault(key,[]).append((i,j))
   first=None
   for key,ps in sorted(groups.items()):
    d=[0,0]
    for i,j in ps:
     e=int(i<re)+int(j<re)
     if e==2:continue
     d[e]+=int(abs(gpos[i]-gpos[j])==1)-int(abs(hpos[i]-hpos[j])==1)
    if d!=[0,0]:first=(key,d);break
   if first is None:continue
   (p,q),(d0,d1)=first;S1=-d1;S0=2*d1-d0
   gu=[i for i in range(6) if i not in gpos];hu=[i for i in range(6) if i not in hpos]
   for gm in range(1<<len(gu)):
    for hm in range(1<<len(hu)):
     ga={i for j,i in enumerate(gu) if gm>>j&1};ha={i for j,i in enumerate(hu) if hm>>j&1}
     if len(ga&set(E))-len(ha&set(E))!=S1 or len(ga&set(I))-len(ha&set(I))!=S0:continue
     # Base s common on all unmatched, then individual positive increments
     # on those strictly greater than s. Total equality then only involves
     # these extra increments.
     gn=[i for i in gu if i not in ga];hn=[i for i in hu if i not in ha]
     if bool(gn)!=bool(hn):continue
     n=t+len(gn)+len(hn);v=lambda j:tuple(int(i==j) for i in range(n+1));common=[add(*(v(j) for j in range(z+1))) for z in ranks];s=add(*(v(j) for j in range(p+1)),*(v(j) for j in range(q+1)))
     g=[s]*6;h=[s]*6
     for i,z in zip(gpos,common):g[i]=z
     for i,z in zip(hpos,common):h[i]=z
     for j,i in enumerate(gn):g[i]=add(s,v(t+j))
     for j,i in enumerate(hn):h[i]=add(s,v(t+len(gn)+j))
     result.add(canonical(tuple(g),tuple(h),t))
 return sorted(result)

def canon(g,h,n):
 c=[]
 for U,W in [(g,h),(h,g)]:
  for u in [U,U[::-1]]:
   for w in [W,W[::-1]]:
    arr=u+w
    order=sorted(range(4),key=lambda j:tuple(-v[j] for v in arr))+[4]+sorted(range(5,n),key=lambda j:tuple(-v[j] for v in arr))+[n]
    c.append(tuple(tuple(v[j] for j in order) for v in arr))
 return min(c)

def four_templates():
 result=set()
 for gp,hp,re in matching(4):
  gu=[i for i in range(6) if i not in gp];hu=[i for i in range(6) if i not in hp]
  # If only g contains v, its other unmatched gap is v+u+w;
  # h contains v+u,v+w, u,w>=1, by equality of the total gap sum.
  for i in range(2):
   n=7;v=lambda j:tuple(int(k==j) for k in range(n+1));g=[None]*6;h=[None]*6
   for k,(a,b) in enumerate(zip(gp,hp)):g[a]=h[b]=v(k)
   g[gu[i]]=v(4);g[gu[1-i]]=add(v(4),v(5),v(6));h[hu[0]]=add(v(4),v(5));h[hu[1]]=add(v(4),v(6))
   result.add(canon(tuple(g),tuple(h),n))
  # If both contain v, they must be different types; otherwise total sum
  # and type counts force the final unmatched typed gap to coincide too.
  if re==1:
   for i in range(2):
    n=6;v=lambda j:tuple(int(k==j) for k in range(n+1));g=[None]*6;h=[None]*6
    for k,(a,b) in enumerate(zip(gp,hp)):g[a]=h[b]=v(k)
    g[gu[i]]=v(4);g[gu[1-i]]=add(v(4),v(5));h[hu[1-i]]=v(4);h[hu[i]]=add(v(4),v(5))
    # gu and hu sorted by physical position, so check the v gap types explicitly.
    if (gu[i] in (0,5))==(hu[1-i] in (0,5)):
     h[hu[1-i]],h[hu[i]]=h[hu[i]],h[hu[1-i]]
    result.add(canon(tuple(g),tuple(h),n))
 return sorted(result)
def typed_templates():
 n=6;v=lambda j:tuple(int(k==j) for k in range(n+1));g=tuple(v(j) for j in range(6));return [g+tuple(v(j) for j in (0,)+p+(5,)) for p in permutations(range(1,5))]
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('mode',type=int,choices=[1,2,3,4]);a=ap.parse_args();ts=typed_templates() if a.mode==1 else low_templates(a.mode) if a.mode<4 else four_templates();print(len(ts))
 for i,z in enumerate(ts):
  print(i,len(z[0])-1)
  for v in z:print(*v)
