#!/usr/bin/env python3
"""Active-prefix compression and conservative repair certificate.
Uses rook-square-weighted-agent26.cpp. Run from wrapper, or pass n, denominator,
compiled executable path and output-pickle path. No external data.
"""
from collections import Counter, defaultdict
from functools import lru_cache
import subprocess,sys,pickle
n=int(sys.argv[1]);den=int(sys.argv[2]);exe=sys.argv[3]
maxallow=(n-1)*(n*n//4);extra=maxallow//den;assert extra<n+1
tables={}
def row_table(E):
 if E not in tables:
  tab={}
  for line in subprocess.check_output([exe,'row',str(n),str(E)],text=True).splitlines():
   w,g,c,*a=map(int,line.split());assert len(a)==4*c;tab[w]=(g,tuple(tuple(a[i:i+4]) for i in range(0,len(a),4)))
  tables[E]=tab
 return tables[E]
anomalies=row_table(extra);assert all(g==1 for g,sh in anomalies.values())
risky={w for w,(g,sh) in anomalies.items() if any(m<0 for k,s,t,m in sh)}
print("risky donor types",sorted(risky),flush=True)
@lru_cache(None)
def U(w,E=extra):
 T,b=divmod(w,n);T+=1;return sum(max(0,T-i+(i>=n-b)) for i in range(n))+row_table(E).get(w,(0,()))[0]
@lru_cache(None)
def C(g):
 a,b=divmod(g,n);t=[max(0,a+(i>=n-b)+1-i) for i in range(n)];return sum(x*(x+1)//2 for x in t)
@lru_cache(None)
def B(d):
 g=(d+n-1)//n;return max(C(g-1),C(g)-(n*g-d))
NEG=-10**6
@lru_cache(None)
def suffix(i,z,d):
 if i==n:return 0 if d==0 else NEG
 r=n-i
 if d<r*z or d>r*z+n*r*(r+1)//2:return NEG
 return max(U(zz-n*i)+suffix(i+1,zz,d-zz) for zz in range(z,z+n+1))
def rec(i,z,d,bound,p):
 if i==n:
  if d==0 and bound<0:yield p,-bound
  return
 # Sorted residuals: once negative, all subsequent scores vanish.
 if bound<0:
  for zz in range(z,min(z+n,n*i-1)+1):
   if suffix(i+1,zz,d-zz)==0:
    yield p,-bound;break
 for zz in range(max(z,n*i),z+n+1):
  f=U(zz-n*i)
  if f+suffix(i+1,zz,d-zz)>bound:yield from rec(i+1,zz,d-zz,bound-f,p+[zz])
multisets=defaultdict(list);count=0;affected=set();maxe=0
for d in range(n*n*(n-2)+1):
 for z in range(0,d//n+1):
  f=U(z)
  if f+suffix(1,z,d-z)>B(d):
   for p,e in rec(1,z,d-z,B(d)-f,[z]):
    a=tuple(x-n*i for i,x in enumerate(p))
    assert all(x>=0 for x in a) and sum(x<n for x in a)==1,(d,a,e)
    multisets[a,e].append(d);count+=1;affected.add(d);maxe=max(maxe,e)
print(f'n={n}, denominator={den}: {len(anomalies)} anomaly types, {count} excessive active-degree profiles, {len(affected)} affected degrees, {len(multisets)} active types, max excess {maxe}',flush=True)
suffix.cache_clear()
orders=set()
def run_orders(a):
 c=Counter(a);last=next(x for x in a if x<n);c[last]-=1
 def go(p):
  rem=sorted([x for x,v in c.items() if v]+[last],reverse=True)
  if any(x-y>n for x,y in zip(rem,rem[1:])):return
  if len(p)==len(a)-1:
   if not p or last>=p[-1]-n:yield tuple(p)+(last,)
   return
  for x in c:
   if c[x] and (not p or x>=p[-1]-n):
    c[x]-=1;yield from go(p+[x]);c[x]+=1
 yield from go([])
by_a=defaultdict(set)
for a,e in multisets:by_a[a].add(e)
for a,es in by_a.items():
 for p in run_orders(a):orders.update((p,e) for e in es)
def S(x,s,total):return (2*n-1)*s*(n-s)+2*s*(x%n)-2*n*total
queries={(y,k,s,S(x,s,t)) for p,e in orders for x,y in zip(p,p[1:]) if x in anomalies for k,s,t,m in anomalies[x][1]}
inp=''.join(' '.join(map(str,q))+'\n' for q in sorted(queries))
out=subprocess.check_output([exe,'pair',str(n),str(den),str(maxe-1)],input=inp,text=True)
bad={}
for line in out.splitlines():
 w,k,s,slack,v,*a=map(int,line.split());assert v<=U(w);diff=U(w)-v;bad[w,k,s,slack]=[0 if l<diff else a[l-diff] for l in range(maxe)]
assert set(bad)==queries
@lru_cache(None)
def good(x,y,l):return x in anomalies and all(not bad[y,k,s,S(x,s,t)][l] for k,s,t,m in anomalies[x][1])
fails=defaultdict(list)
for p,e in orders:
 def lossrec(i,path,cost,dp0,dp1):
  if cost+max(dp0,dp1)>=e:return
  if i==len(p):fails[p,e].append(path);return
  for l in range(e-cost):
   ok=i and path[-1]==0 and good(p[i-1],p[i],l)
   z0=max(dp0,dp1)
   z1=1+(dp0 if p[i-1] in risky else z0) if ok else NEG
   lossrec(i+1,path+(l,),cost+l,z0,z1)
 lossrec(0,(),0,0,NEG)
print(f'{len(orders)} active orders, {len(queries)} pair queries, {len(fails)} exceptional orders, {sum(map(len,fails.values()))} exceptional loss assignments',flush=True)
def negorders(p,neg):
 c=Counter(neg)
 def go(prev,r,q):
  if not r:
   if p[0]>=prev-n:yield p+q
   return
  for x in c:
   if c[x] and x>=prev-n:
    c[x]-=1;yield from go(x,r-1,q+(x,));c[x]+=1
 yield from go(p[-1],len(neg),())
@lru_cache(None)
def fire_ub(p,i,s,E):
 ds=[x+n*j+s-(n*s if i==j else 0) for j,x in enumerate(p)]
 while max(ds)-min(ds)>n*n:
  j=ds.index(min(ds));ds=[x-n+(n*n if k==j else 0) for k,x in enumerate(ds)]
 ds.sort();w=[x-n*j for j,x in enumerate(ds)];assert max(w)<=sum(ds)//n
 return sum(U(x,E) for x in w)
def negative_multisets(a,d):
 r=n-len(a);target=d-n*n*(n-1)//2-sum(a)
 def go(prev,r,total,p):
  if r==0:
   if total==0:yield p
   return
  for x in range(prev-n,min(prev,-1)+1):
   rem=total-x;k=r-1
   if k*x-n*k*(k+1)//2<=rem<=k*x:
    yield from go(x,k,rem,p+(x,))
 yield from go(a[-1],r,target,())
remain=[];cases=0;used_E=set();excluded=0;fired=0
for (p,e),losses in fails.items():
 for d in multisets[tuple(sorted(p,reverse=True)),e]:
  for neg in negative_multisets(tuple(sorted(p,reverse=True)),d):
   for full in negorders(p,neg):
    rots=[(sum((x+n*j)**2 for j,x in enumerate(full[r:]+full[:r])),r) for r in range(n)];best=min(z for z,r in rots)
    for _,r in (q for q in rots if q[0]==best):
     for loss in losses:
      cases+=1;solved=False;dp0=0;dp1=NEG
      for i,x in enumerate(p):
       if x not in anomalies or loss[i]:
        dp0,dp1=max(dp0,dp1),NEG;continue
       pos=(i-r)%n;delta_num=n*(x+n*pos)-d;shapes=[]
       for k,s,total,m in anomalies[x][1]:
        slack=S(x,s,total);mn=min(-2*s*delta_num+n*(n-1)*s*s,2*(n-s)*delta_num+n*(n-1)*(n-s)**2);Gnum=slack*n*den+mn
        if Gnum<0:excluded+=1;continue
        E=(Gnum+n*maxallow)//(n*den)
        if E<n+1:
         used_E.add(E)
         if fire_ub(full,i,s,E)<=B(d):fired+=1;continue
        shapes.append((k,s,slack,m))
       if not shapes:solved=True;break
       ok=all(not bad[p[i+1],k,s,slack][loss[i+1]] for k,s,slack,m in shapes)
       z0=max(dp0,dp1);z1=1+(dp0 if any(m<0 for k,s,slack,m in shapes) else z0) if ok else NEG
       dp0,dp1=z0,z1
      if not solved and max(dp0,dp1)+sum(loss)<e:remain.append((d,full,e,loss,r))
print(f'{cases} weighted exceptional cases; {excluded} shape exclusions, {fired} shape firing bounds; gap allowances {sorted(used_E)}; unresolved {len(remain)}',flush=True)
with open(sys.argv[4],'wb') as f:pickle.dump(remain,f)
