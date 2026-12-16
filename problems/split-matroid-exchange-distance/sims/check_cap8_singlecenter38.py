#!/usr/bin/env python3
"""Independent set-based replay of cap-eight single-center arc certificate."""
import sys, gzip
from collections import Counter
from itertools import combinations

def verify(data):
 pos=0; C=Counter(); maxdepth=0
 def byte():
  nonlocal pos
  assert pos<len(data), 'unexpected EOF'
  v=data[pos];pos+=1;return v
 for s in range(6):
  for t in range(7):
   if s==t or (t==6 and s!=5):continue
   k=max(5,s+1,t+1)
   X=tuple(frozenset(range(3*i,3*i+3)) for i in range(k))
   F=frozenset(3*i+2 for i in range(k))
   Y=(frozenset((6,9,3*s+2)),frozenset((0,12,3*t+2)))
   L=(frozenset((0,1,7,8,10,11)),frozenset((1,2,3,4,13,14)))
   B=frozenset(X+Y)
   assert not (Y[0]&Y[1]) and all(len(q)==3 for q in Y)
   def assigned(l):
    z=[i for i,x in enumerate(X) if x-F<=l]
    assert len(z)<=1
    return z[0] if z else None
   def impossible(l,bases):
    if len(l)>8 or any(b<=l for b in bases):return True
    pp=[x for x in X if len(x&l)==2]
    if not pp:return False
    p=len(pp);a=sum(not bool(x&l&F) for x in pp)
    if sum(bool(x&l) for x in X)>5 or p>3 or a>1 or (p==3 and a!=1) or len(l)+3-p>8:return True
    paired=frozenset().union(*(x&l for x in pp))
    if any(y-F<=paired for y in Y):return True
    a=assigned(l)
    if s!=0 and a==s and 1 in l:return True
    if a in (0,1):
     if l&(Y[a]-F):return True
     if any(i!=a and len(x&l)==2 and not x-l<=Y[a] for i,x in enumerate(X)):return True
    return False
   def adddep(lines,bases,triple):
    if triple in bases:return None
    ls=list(lines);z=triple
    while True:
     for i,l in enumerate(ls):
      if len(z&l)>=2:
       z=z|l;ls.pop(i);break
     else:break
    if impossible(z,bases):return None
    ls.append(z)
    for i in range(2):
     req=Y[i]-F;common=bool(X[i]&Y[i]);hit=any(assigned(l)==i and l&Y[i] for l in ls)
     blocked=0
     for l in ls:
      if len(l&Y[i])<2:continue
      bad=bool(l&(X[i]-F)) or (common and bool(l&X[i])) or (bool(l&X[i]) and not req<=l)
      if hit and req<=l and bad:return None
      blocked+=bad
     if blocked>=3:return None
    return tuple(ls)
   def replay(lines,bases,depth=0):
    nonlocal maxdepth
    maxdepth=max(maxdepth,depth);C['nodes']+=1
    g=byte();goal=g>>4;n=g&15
    assert goal in (1,2,3) and 1<=n<=3*goal.bit_count(),(s,t,goal,n)
    C['paths_'+str(goal)]+=1;C['length_'+str(n)]+=1
    state=list(X);new=[]
    for _ in range(n):
     ij=byte();i=ij>>4;j=ij&15;a=byte();b=byte()
     assert i<j<k and a in state[i] and b in state[j]
     state[i]=state[i]-{a}|{b};state[j]=state[j]-{b}|{a}
     for q in (state[i],state[j]):
      assert len(q)==3 and not any(q<=l for l in lines)
      new.append(q)
    assert all(state[i]==Y[i] for i in range(2) if goal>>i&1)
    seen=set();kids=0
    for q in new:
     if q in seen:continue
     seen.add(q)
     if q in bases:continue
     branch=adddep(lines,bases,q)
     if branch is not None:
      C['branches']+=1;kids+=1;replay(branch,bases,depth+1)
     bases=bases|{q}
    if not kids:C['leaves']+=1
   C['roots']+=1
   if any(impossible(l,B) for l in L):
    assert byte()==254;C['impossible']+=1
   else:replay(L,B)
 assert pos==len(data),(pos,len(data))
 return dict(C),maxdepth
if __name__=='__main__':
 p=sys.argv[1];data=(gzip.open(p,'rb') if p.endswith('.gz') else open(p,'rb')).read()
 print(verify(data))
