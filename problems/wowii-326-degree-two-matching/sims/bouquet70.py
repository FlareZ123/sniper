from functools import lru_cache
from itertools import combinations_with_replacement

@lru_cache(None)
def local(n,R,Z,t):
 R=set(R);Z=set(Z);out=set()
 for m in range(1<<n):
  b=[(m>>i)&1 for i in range(n)]
  if any(not (b[i] or b[i+1]) for i in range(n-1)):continue
  if not t and any(not b[i] for i in Z):continue
  rr=min(2,sum(b[i] for i in R));u=0
  for i in range(n):
   if not b[i]:continue
   if (i>0 and not b[i-1]) or (i+1<n and not b[i+1]) or (not t and i in Z):continue
   if i not in R:break
   u=min(2,u+1)
  else:out.add((rr,u,any(not b[i] for i in Z),m.bit_count()))
 return out

def paths(petals,p):
 for l in petals:
  if l%2:
   a=(l-1)//2
   for _ in range(2):yield a,(0,),(a-1,)
  else:
   h=(l-2)//2
   yield h,(),tuple(sorted({0,h-1}));yield h+1,(0,h),()
 for _ in range(p):yield 1,(0,),()

def sizes(petals,p=0):
 out=[]
 for t in (0,1):
  if not t and p:out.append(set());continue
  a={(0,0,False,t)}
  for n,R,Z in paths(petals,p):
   b=local(n,R,Z,t)
   a={(min(2,r+s),min(2,u+v),z or w,x+y) for r,u,z,x in a for s,v,w,y in b if min(2,u+v)<2}
  out.append({x for r,u,z,x in a if r and (not u or r==1) and (not t or p or z)})
 return out

def predleaf(ls):
 ev=[l for l in ls if l%2==0];od=[l for l in ls if l%2]
 return (not ev and all(l==3 for l in od)) or (ev and all(l==4 for l in ev) and all(l in [3,5,9] for l in od)) or (len(ev)==1 and ev[0] in [6,10] and all(l==3 for l in od))

if __name__=='__main__':
 for k in range(1,6):
  w=[];non=0
  for ls in combinations_with_replacement(range(3,18),k):
   a=sizes(ls);ok=len(set.union(*a))==1
   if ok:w.append((ls,list(set.union(*a))[0]))
   b=sizes(ls,1);okb=len(set.union(*b))==1
   assert okb==bool(predleaf(ls)),(ls,b,predleaf(ls))
  print('k',k,'WTD without leaves',len(w),w[:200],flush=True)

def prediction(petals,p):
 if not petals:return p>=1
 if p:return bool(predleaf(petals))
 if len(petals)==1:return petals[0] in (3,4,5,6,7,8,10,14)
 return all(l==5 for l in petals) or (petals.count(4)==1 and all(l in (4,5) for l in petals))

def literal(petals,p):
 N=[0]
 def edge(u,v):N[u]|=1<<v;N[v]|=1<<u
 for l in petals:
  old=len(N);N.extend([0]*(l-1));x=[0,*range(old,len(N)),0]
  for u,v in zip(x,x[1:]):edge(u,v)
 for _ in range(p):
  N.append(0);edge(0,len(N)-1)
 out=[set(),set()]
 for D in range(1,1<<len(N)):
  witnessed=0
  for a in N:
   m=D&a
   if not m:break
   if not (m&(m-1)):witnessed|=m
  else:
   if witnessed==D:out[D&1].add(D.bit_count())
 return out

def verify():
 ntest=nlit=0; positives=[0,0]
 for k in range(1,6):
  for ls in combinations_with_replacement(range(3,18),k):
   for p in (0,1,2):
    a=sizes(ls,p)
    assert (len(set.union(*a))==1)==prediction(ls,p),(ls,p,a)
    ntest+=1; positives[bool(p)]+=len(set.union(*a))==1
    if 1+sum(l-1 for l in ls)+p<=14:
     assert a==literal(ls,p),(ls,p,a,literal(ls,p));nlit+=1
 for p in range(1,7):
  assert sizes((),p)==literal((),p)==[set(),{2}];nlit+=1
 print('classification parameter checks',ntest,'literal graph comparisons',nlit,'WTD positive counts',positives,'PASS',flush=True)
