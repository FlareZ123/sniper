#!/usr/bin/env python3
"""Complete label-pattern generation for marked paths and light one-path types.
Full untouched K5-K5 cycle pairs are omitted. Label -1 is the residual set."""
from collections import Counter
from itertools import permutations, product

def pathwords(caps,cliqueR=True,one=False):
 labs=tuple(sorted(caps));cnt=Counter()
 def dfs(p,gs,zero):
  if (not one or len(p)>=2) and tuple(p)<=tuple(reversed(p)):yield tuple(p)
  for j in labs:
   if cnt[j]>=caps[j] or (j==p[-1] and (j!=-1 or cliqueR)):continue
   if j>=0 and j not in gs and len(gs)>=2:continue
   zz=zero
   if len(p)>=2:
    k=p[-2]
    if j>=0 and k>=0 and j!=k:continue
    if k==-1 and j>=0 and zero:continue
    if k>=0 and j==-1:zz=True
   cnt[j]+=1;p.append(j);yield from dfs(p,gs|({j} if j>=0 else set()),zz);p.pop();cnt[j]-=1
 for j in labs:
  if not caps[j]:continue
  cnt[j]+=1;yield from dfs([j],{j} if j>=0 else set(),False);cnt[j]-=1

def partitions(n,lo=5):
 if n==0:yield ()
 for i in range(lo,n+1):
  for z in partitions(n-i,i):yield (i,)+z

def cyclecovers(rem,used,cliqueR,short=False):
 if any(0<r<3 for j,r in rem.items() if j>=0):return
 labs=[j for j in sorted(rem) if j>=0 and rem[j]]
 def dfs(ls,r,cs):
  if not ls:
   if r==0:yield tuple(cs)
   elif not cliqueR and r>=5:
    for z in partitions(r):
     if short and any(i in (5,7,8) for i in z):continue
     yield tuple(cs)+tuple((-1,)*i for i in z)
   return
  j=ls[0];a=rem[j];rest=ls[1:]
  if r>=a:yield from dfs(rest,r-a,cs+[(j,-1)*a])
  for k in rest:
   if rem[k]!=a or (j not in used and k not in used):continue
   yield from dfs([x for x in rest if x!=k],r,cs+[(j,k)*a])
 yield from dfs(labs,rem[-1],[])

def cyc_norm(c):return min(tuple(c[i:]+c[:i]) for i in range(len(c)))
def canonical(paths,cycles,holelabels,g):
 fixed=len(set(holelabels));best=None
 for perm in permutations(range(fixed,g)):
  d=dict(zip(range(fixed,g),perm));d.update({-1:-1,**{i:i for i in range(fixed)}})
  ps=[tuple(d[x] for x in p) for p in paths];ps=tuple(sorted(min(p,p[::-1]) for p in ps))
  cs=tuple(sorted(cyc_norm(tuple(d[x] for x in c)) for c in cycles));t=ps,cs
  if best is None or t<best:best=t
 return best

def patterns(q,g,holelabels,short=False):
 caps={-1:q,**{j:5-holelabels.count(j) for j in range(g)}};cliqueR=q==4;one=len(holelabels)==1
 words=list(pathwords(caps,cliqueR,one));ws=[(p,tuple(p.count(j) for j in caps)) for p in words];ca=tuple(caps.values());labs=tuple(caps);seen=set()
 for i,(p,c1) in enumerate(ws):
  tail=[((),(0,)*len(ca))] if one else ws[i:]
  for p2,c2 in tail:
   rr=tuple(a-b-c for a,b,c in zip(ca,c1,c2))
   if any(x<0 for x in rr) or any(0<x<3 for x in rr[1:]):continue
   rem=dict(zip(labs,rr));used=set(p)|set(p2)|set(holelabels)
   ps=(p,) if one else (p,p2)
   for cs in cyclecovers(rem,used,cliqueR,short):
    can=canonical(ps,cs,holelabels,g)
    if can in seen:continue
    seen.add(can);yield can

def feasible(q,g,hl,pat):
 """Necessary endpoint assignment and residual cross-budget test."""
 ps,cs=pat;P=[];Cy=[];lab={};ix=0
 for src,dst in [(ps,P),(cs,Cy)]:
  for p in src:
   v=[]
   for a in p:lab[ix]=a;v.append(ix);ix+=1
   dst.append(tuple(v))
 edges={tuple(sorted((i,j))) for p in P for i,j in zip(p,p[1:])}
 for c in Cy:edges|={tuple(sorted((i,j))) for i,j in zip(c,c[1:]+c[:1])}
 cross=set()
 for p,cyc in [(p,False) for p in P]+[(c,True) for c in Cy]:
  s=p+p[:2] if cyc else p
  for a,b,c in zip(s,s[1:],s[2:]):
   if lab[a]!=lab[c] and min(lab[a],lab[c])==-1:cross.add(tuple(sorted((a,c))))
   elif lab[a]>=0 and lab[c]>=0 and lab[a]!=lab[c]:return False
 if len(cross)>q//2:return False
 ends=[p[0] for p in P]+[p[-1] for p in P]
 for perm in set(permutations(ends)):
  cc=set(cross);ok=True
  for a,(i,j) in zip(hl,zip(perm[::2],perm[1::2])):
   if i==j or lab[i]==lab[j]==a:ok=False;break
   if tuple(sorted((i,j))) in edges:continue
   if lab[i]!=lab[j]:
    if min(lab[i],lab[j])>=0:ok=False;break
    cc.add(tuple(sorted((i,j))))
  if ok and len(cc)<=q//2:return True
 return False

def lightpatterns(q,g,hl,x):
 """One path, zero to two internal bad leaves, x external end slots."""
 caps={-1:q,**{j:5-hl.count(j) for j in range(g)}};cliqueR=q==4;labs=tuple(caps);fixed=len(set(hl));seen=set()
 def words():
  if x==0:yield from pathwords(caps,cliqueR,False);return
  for w0 in [()]:
   if x==1:yield from ((a,) for a in labs)
   else:
    yield from ((a,) for a in labs)
    yield from ((a,b) for a,b in product(labs,repeat=2) if a!=b or (a==-1 and not cliqueR))
  for w0 in pathwords(caps,cliqueR,False):
   for w in set((w0,w0[::-1])):
    for a in labs:
     if a==w[0] and (a!=-1 or cliqueR):continue
     if x==1:yield (a,)+w
     else:
      for b in labs:
       if b==w[-1] and (b!=-1 or cliqueR):continue
       yield (a,)+w+(b,)
 def canon(p,cs):
  best=None
  for perm in permutations(range(fixed,g)):
   d={-1:-1,**{i:i for i in range(fixed)},**dict(zip(range(fixed,g),perm))};w=tuple(d[a] for a in p)
   if x!=1:w=min(w,w[::-1])
   t=w,tuple(sorted(cyc_norm(tuple(d[a] for a in c)) for c in cs))
   if best is None or t<best:best=t
  return best
 for p in words():
  if x==0 and len(p)==1 and len(hl)==1:continue
  rem={a:c-p.count(a) for a,c in caps.items()}
  if any(v<0 or (a>=0 and 0<v<3) for a,v in rem.items()):continue
  for cs in cyclecovers(rem,set(p)|set(hl),cliqueR,short=q==8):
   can=canon(p,cs)
   if can not in seen:seen.add(can);yield can

def cross_feasible(q,g,hl,x,pat):
 p,cs=pat;cross=set();labels={};j=0
 P=[];C=[]
 for seq,dst in [((p,),P),(cs,C)]:
  for w in seq:
   v=[]
   for a in w:labels[j]=a;v.append(j);j+=1
   dst.append(tuple(v))
 ext=set() if x==0 else {P[0][0]} if x==1 else {P[0][0],P[0][-1]}
 for seq,cyc in [(P[0],False)]+[(s,True) for s in C]:
  ss=seq+seq[:2] if cyc else seq
  for a,b,c in zip(ss,ss[1:],ss[2:]):
   if not cyc and (a in ext or c in ext):continue
   if labels[a]!=labels[c]:
    if min(labels[a],labels[c])>=0:return False
    cross.add(tuple(sorted((a,c))))
 if len(cross)>q//2:return False
 for a in labels:
  if labels[a]==-1 and sum(a in z for z in cross)>2:return False
 return True
