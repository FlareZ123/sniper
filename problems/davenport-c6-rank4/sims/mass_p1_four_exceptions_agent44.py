"""Four-exception classification. Every accepted obstruction has an exact dual."""
import itertools as I
from math import prod
from collections import Counter
import time
from mass_p1_three_exceptions_agent44 import ES,dot,exact,matrices
from mass_p1_four_arrangement44 import all_patterns,pkey

def symmetries(E):
    out=set()
    for a,b in I.permutations((1,2,3),2):
      S={0,a,b,a^b}
      for c in set(range(16))-S:
        H=S|{s^c for s in S}
        for d in set(range(16))-H:
          col=(a,b,c,d);vals=[]
          for t in E:
            y=0
            for i,v in enumerate(col):
              if t>>i&1:y^=v
            vals.append(y)
          if set(vals)==set(E):out.add(tuple(E.index(v)for v in vals))
    return sorted(out)
def eperm(r):
    at=0;blocks=[]
    for n in r:
      blocks.append(list(I.permutations(range(at,at+n))));at+=n
    return tuple(sum(p,())for p in I.product(*blocks))
def perm_pat(pat,pi):
    a=[]
    for u in range(1,8):
      mask=sum(1<<pi[i] for i in range(3) if u>>i&1)
      v=pat[(15^mask)-1] if mask&8 else pat[mask-1]
      a.append(None if v is None else -2-v if mask&8 else v)
    return tuple(a)
def canon_patterns(pats,r):
    ps=eperm(r)
    return [pat for pat in pats if all(pkey(pat)<=pkey(perm_pat(pat,pi))for pi in ps)]
def valid(r,g,pat):
    if r[g]>2 or (r[g]==2 and any(i!=g and n==2 for i,n in enumerate(r))):return False
    at=0
    for i,n in enumerate(r):
      ids=list(range(at,at+n));at+=n
      if i==g or n%2==0:
        if any(pat[(1<<j)-1 if j<3 else 6]==-1 for j in ids):return False
      for a,b in I.combinations(ids,2):
        mask=(1<<a)|(1<<b)
        if mask&8:
          if pat[(15^mask)-1]==-2:return False
        elif pat[mask-1]==0:return False
    return True
def data4(E,r,g,C=2,splits=None):
    q=sum(k//2 for k in r);s=C+1-q
    if splits is None:splits=tuple(s*(i==g) for i in range(4))
    assert sum(splits)==s
    ns=[];ts=[];sc=[];at=0
    for i,(t,k) in enumerate(zip(E,r)):
      n=1-k%2+2*splits[i]
      if n:ns.append(n);ts.append(t);sc.append(-1)
      for _ in range(k):ns.append(1);ts.append(t);sc.append(at);at+=1
    assert sum(ns)==2*C+6
    X=[];maps={}
    for x in I.product(*(range(n+1) for n in ns)):
      mask=sum(1<<c for a,c in zip(x,sc) if a and c>=0)
      R=mask.bit_count()
      if R>2 or (R==2 and not mask&1):continue
      idx=len(X);X.append(x)
      a=sum(v for v,c in zip(x,sc) if c==-1)
      for L in range(2,2*C,2):
        if mask==0:
          if a==L:maps.setdefault((0,0),[]).append(idx)
        elif mask&8:maps.setdefault((15^mask,a-L-2),[]).append(idx)
        else:maps.setdefault((mask,L-a),[]).append(idx)
    assert len(X)*2==prod(n+1 for n in ns)
    return maps,matrices(E,ns,ts,X)
def encode(pat):
    return sum(1<<(7*i+v+4)for i,v in enumerate(pat)if v is not None)
def inds4(pat,maps):
    return tuple(sorted(set(maps.get((0,0),[])+[i for u,v in enumerate(pat,1) if v is not None for i in maps.get((u,v),[])])))
def orbit_key(r,g,P):
    return min((tuple(r[pi.index(i)]for i in range(4)),pi[g])for pi in P)
def first_stage():
  start=time.time();pats=all_patterns();total=direct=covered=0;fail=[];hist=Counter();ex=Counter();profiles_n=0
  assert len(pats)==2022
  for E,sym_size in zip(ES,(6,8,2,4)):
    P=symmetries(E);assert len(P)==sym_size
    for r in I.product(range(5),repeat=4):
      if sum(r)!=4:continue
      ps0=canon_patterns(pats,r)
      for g in range(4):
        if (r,g)!=orbit_key(r,g,P):continue
        ps=[pat for pat in ps0 if valid(r,g,pat)]
        if not ps:continue
        profiles_n+=1;maps,As=data4(E,r,g);good=[];bad=[];cache={}
        for pat in ps:
          m=encode(pat);total+=1
          if any(m&k==m for k in good):covered+=1;continue
          inds=inds4(pat,maps)
          if inds not in cache:cache[inds]=exact(As,inds)
          cert=cache[inds]
          if cert:
            direct+=1;good.append(m);rhs,n,p=cert;hist[rhs]+=1;ex.update(p)
          else:bad.append(pat)
        fail.extend((E,r,g,pat)for pat in bad)
        print(E,r,g,'patterns',len(ps),'bad',len(bad),'total',total,'sec',round(time.time()-start,1),flush=True)
  print('TOTAL',profiles_n,total,direct,covered,len(fail),'hist',hist,'exceptional',ex,flush=True)
  assert (profiles_n,total,direct,covered,len(fail))==(138,91716,36384,55241,91)
  assert all(r[g]==0 and max(r)==3 for E,r,g,pat in fail)
  return fail
if __name__=='__main__':
    first_stage()
