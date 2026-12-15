#!/usr/bin/env python3
import argparse,itertools,json
from collections import defaultdict
from functools import lru_cache

@lru_cache(None)
def compositions(n,k):
 if k==0:return ((),) if n==0 else ()
 if n<k:return ()
 return tuple((a,)+t for a in range(1,n-k+2) for t in compositions(n-a,k-1))

def gain(w,s,split):
 g=0;j=2 if split else 1
 while j<s-1:
  if w[j]>=max(w[j-1],w[j+1]):g+=1;j+=2
  else:j+=1
 return g

def intercap(w,s,t,split):
 assert s>=1 and (t==0 or t>=2) and (not split or s>=2)
 base=sum(w[s:s+t])+sum(max(w[j],w[j+1]) for j in range(s-1))
 if split:base+=w[0]-max(w[0],w[1])
 return base+gain(w,s,split)

def spectrum(r,q,c):
 assert r>q>=1 and 0<=c<=r
 ans=defaultdict(set)
 for f in range(q+1):
  m=q-f
  for z in range(max(2,c-(r-m)),min(c,m)+1):
   for k in range(1,m+1):
    for w in compositions(m,k):
     lo0=2*f+m+sum(v for v in w if v>=2)
     hi0=f*(r-m)+sum(v*v for v in w)
     ans[f,z,2**k].update(range(lo0,hi0+1))
     for s in range(1,k+1):
      for t in range(k-s+1):
       if t==1 or s+t<2:continue
       ell=k-s-t;T=(s+2**t)*2**ell
       h=s+t-1
       if w[0]>=z:
        ans[f,z,T].update(range(lo0+h,hi0+intercap(w,s,t,False)+1))
       if s>=2 and w[0]>=z-1:
        ans[f,z,T].update(range(lo0+h,hi0+intercap(w,s,t,True)+1))
 return ans

def literal(r,q,c):
 assert r>q
 pos=[(i,j) for i in range(q) for j in range(r) if i!=j]
 Cs=[sum(1<<j for j in t) for t in itertools.combinations(range(r),c)]
 out=defaultdict(set)
 for bits in range(1<<len(pos)):
  rows=[1<<i for i in range(q)]
  for z,(i,j) in enumerate(pos):
   if bits>>z&1:rows[i]|=1<<j
  covers=[];free=0;ok=True
  for S in range(1<<q):
   if any(rows[i]&~S for i in range(q) if S>>i&1):continue
   free|=S
   cross=[(i,rows[i]&S) for i in range(q) if not S>>i&1 and rows[i]&S]
   col=0
   for _,mask in cross:col|=mask
   if len(cross)>1 and col.bit_count()>1:ok=False;break
   covers.append((S,col))
  if not ok:continue
  f=q-free.bit_count();T=len(covers);M=q+bits.bit_count()
  for C in Cs:
   z=(free&C).bit_count()
   if z<2:continue
   if any(col and ((S&C).bit_count()>1 or ((S&C) and col!=(S&C))) for S,col in covers):continue
   out[f,z,T].add(M)
 return out

def direct_cover_regression():
 checks=0
 for q,r in ((1,2),(2,3),(3,4)):
  pos=[(i,j) for i in range(q) for j in range(r) if i!=j]
  allcov=list(itertools.combinations(range(q+r),q))
  for bits in range(1<<len(pos)):
   edges=[(i,i) for i in range(q)]+[p for i,p in enumerate(pos) if bits>>i&1]
   literalS=set()
   for U in allcov:
    U=set(U)
    if all(i in U or q+j in U for i,j in edges):literalS.add(sum(1<<j for j in range(q) if q+j in U))
   implicationS={S for S in range(1<<q) if all(not(S>>i&1) or S>>j&1 for i,j in edges)}
   assert literalS==implicationS
   checks+=1
 return checks

def main():
 p=argparse.ArgumentParser();p.add_argument('--test',action='store_true');p.add_argument('--q4',action='store_true');p.add_argument('--r',type=int,default=12);p.add_argument('--q',type=int,default=8);p.add_argument('--c',type=int,default=3);p.add_argument('--json');a=p.parse_args()
 if a.test:
  print('literal cover oracle matrices',direct_cover_regression())
  tests=[(3,2,2),(4,3,2),(4,3,3)]+([(5,4,2),(5,4,3),(5,4,4)] if a.q4 else [])
  for r,q,c in tests:
   expected=spectrum(r,q,c);actual=literal(r,q,c)
   assert dict(expected)==dict(actual),((r,q,c),set(expected)^set(actual),[(k,expected[k]^actual[k]) for k in expected.keys()&actual.keys() if expected[k]!=actual[k]])
   print('PASS',r,q,c,'keys',len(expected),'triples',sum(map(len,expected.values())))
 ans=spectrum(a.r,a.q,a.c)
 print('spectrum',a.r,a.q,a.c,'keys',len(ans),'triples',sum(map(len,ans.values())))
 if (a.r,a.q,a.c)==(12,8,3):assert (len(ans),sum(map(len,ans.values())))==(203,3198)
 if (a.r,a.q,a.c)==(12,7,4):assert (len(ans),sum(map(len,ans.values())))==(169,2422)
 for z in range(2,a.c+1):
  rows=[(T,min(v),max(v)) for (f,zz,T),v in sorted(ans.items()) if f==0 and zz==z]
  if rows:print('f=0,c_free=',z,rows)
 if a.json:
  json.dump([{'f':f,'c_free':z,'T':T,'M':sorted(v)} for (f,z,T),v in sorted(ans.items())],open(a.json,'w'),separators=(',',':'))
if __name__=='__main__':main()
