"""Independent all-cubic seven-spoke incidence graph enumeration."""
from fractions import Fraction as F
from itertools import combinations,combinations_with_replacement,permutations,product
from collections import Counter
from functools import lru_cache
from pairfilter import compat
from fastshort import FastShort,second_cap

@lru_cache(None)
def shapes(e):
 out=[]
 for n in range(2,e+2):
  for deg in combinations_with_replacement(range(1,e+1),n):
   if sum(deg)!=2*e:continue
   rem=list(deg);A=[[0]*n for _ in range(n)]
   blocks=[[i for i in range(n) if deg[i]==d] for d in sorted(set(deg))]
   pp=[tuple(i for b in p for i in b) for p in product(*(permutations(b) for b in blocks))]
   def rec(i,j):
    if i==n:
     seen={0};st=[0]
     while st:
      z=st.pop()
      for w in range(n):
       if A[z][w] and w not in seen:seen.add(w);st.append(w)
     if len(seen)!=n:return
     key=tuple(A[u][v] for u,v in combinations(range(n),2))
     if any(key>tuple(A[p[u]][p[v]] for u,v in combinations(range(n),2)) for p in pp):return
     es=tuple((u,v) for u,v in combinations(range(n),2) for _ in range(A[u][v]));out.append((deg,es));return
    if j>=n:
     if rem[i]==0:rec(i+1,i+2)
     return
    if rem[i]>sum(rem[j:]):return
    for k in range(min(rem[i],rem[j])+1):
     if any(deg[w]==deg[j] and all(A[t][w]==A[t][j] for t in range(i)) and A[i][w]>k for w in range(i+1,j)):continue
     A[i][j]=A[j][i]=k;rem[i]-=k;rem[j]-=k
     rec(i,j+1)
     rem[i]+=k;rem[j]+=k;A[i][j]=A[j][i]=0
   rec(0,1)
 return tuple(out)

def bipart(n,es):
 cols=[None]*n;cols[0]=0;st=[0]
 while st:
  z=st.pop()
  for a,b in es:
   w=b if a==z else a if b==z else None
   if w is None:continue
   if cols[w] is None:cols[w]=1-cols[z];st.append(w)
   elif cols[w]==cols[z]:return None
 return cols

def components(P,types):
 ix={}
 for z in types:
  r,n,lab,sig,cap,iv,gz=z
  e=next(l for l in lab if l);ix[(r,n,e,sig)]=z
 opts=sorted(set((r,e) for r,n,e,sig in ix))
 by_count=set((r,sum(n),e,sig) for r,n,e,sig in ix)
 allcs=[]
 for k in range(1,8):
  cs=[];seen=set()
  for deg,es in shapes(k):
   n=len(deg);co=bipart(n,es)
   for T,U in product(opts,repeat=2):
    if co is None and T!=U:continue
    typ=[T if co is None or co[z]==0 else U for z in range(n)]
    oth=[U if co is None or co[z]==0 else T for z in range(n)]
    if any((typ[z][0],deg[z],typ[z][1],oth[z]) not in by_count for z in range(n)):continue
    data=[];ok=True
    for z in range(n):
     inc=tuple(int(z in e) for e in es)+(0,)*(7-k);r,e=typ[z];op=oth[z];zz=ix.get((r,inc,e,op))
     if zz is None:ok=False;break
     data.append(zz)
    if not ok:continue
    if any(not compat(P,data[z],data[w],i) for i,(z,w) in enumerate(es)):continue
    lo=max(z[5][0] for z in data);hi=min(z[5][1] for z in data)
    if lo>hi or hi<=0:continue
    g=tuple(sorted((z[0],z[1][:k]) for z in data));key=(g,lo,hi)
    if key in seen:continue
    seen.add(key);cs.append((k,g,lo,hi))
  allcs.extend(cs);print('components',P.d,k,len(shapes(k)),len(cs),flush=True)
 return allcs

def cover(P,types):
 assert P.b==(3,)*7 and not any(map(sum,P.w))
 cs=components(P,types);FS=FastShort(P);out=[];seen=set();ct=Counter()
 def rec(start,left,g,lo,hi):
  ct['states']+=1
  if left==0:
   gg=tuple(sorted(g));key=gg
   if key in seen:return
   seen.add(key)
   if not second_cap(P,gg):ct['cap']+=1;return
   if not FS.gate(gg,(0,)*7):ct['short']+=1;return
   out.append(gg);ct['pass']+=1;return
  offset=7-left
  for j in range(start,len(cs)):
   k,gg,a,b=cs[j]
   if k>left:break
   l=max(lo,a);h=min(hi,b)
   if l>h or h<=0:continue
   z=tuple((r,(0,)*offset+n+(0,)*(left-k)) for r,n in gg)
   g1=g+z;remaining=(0,)*(offset+k)+(2,)*(left-k)
   if not FS.gate(g1,remaining):ct['partial']+=1;continue
   rec(j,left-k,g1,l,h)
 rec(0,7,(),F(0),P.ehi)
 return out,ct
