#!/usr/bin/env python3
"""Multi-cross and generalized one/two-exception residue-matrix closure.
Run with the same arguments as rook-square-allscore-agent26.py after it.
"""
import collections,functools,itertools,pickle,sys
from pathlib import Path
import importlib.util
spec=importlib.util.spec_from_file_location('allscore',Path(__file__).with_name('rook-square-allscore-agent26.py'))
R=importlib.util.module_from_spec(spec);spec.loader.exec_module(R)
n=R.n;assert R.E0==0

def low(d,p,e,l,r):
 w=p[0];T,b=divmod(w,n);T+=1;lim=[(2*j*b+(2*n-1)*j*(n-j))//(2*n) for j in range(n+1)];need=e-sum(l)
 D=R.donor(w,l[0]);f=R.firevals(d,p,r,0,l[0]);v=R.values(w,l[0],p[1],l[1]);vals={op:max(x,y) for op,x,y in zip(D.options,f,v)}
 @functools.lru_cache(None)
 def opt(i,last,tail):
  if i==n:return 0 if tail==b else R.NEG
  lo=max(-n,-((tail-b)//(n-i)));hi=min(last,lim[i+1]-tail,b-tail+n*(n-i-1))
  return max((max(0,x-(n-1-i)+T)+opt(i+1,x,tail+x) for x in range(lo,hi+1)),default=R.NEG)
 @functools.lru_cache(None)
 def recinc(s,tail):
  sl=R.S(w,s,tail);E=sl+((n-1)*s*(n-s)+R.maxallow)//R.den
  inc=[];tot=0
  for j,y in enumerate(p[1:len(l)],1):
   F=R.U(y)-l[j];I=min(s,R.U(y+s,E)-F,R.U(y+n)-F);tot+=I;inc.append(tot)
  return tuple(inc)
 @functools.lru_cache(None)
 def go(i,last,tail,rem,hist,m):
  if rem<0 or rem>opt(i,last,tail):return 0
  if i==n:return int(tail==b and rem==0)
  lo=max(-n,-((tail-b)//(n-i)));hi=min(last,lim[i+1]-tail,b-tail+n*(n-i-1));count=0
  for x in range(lo,hi+1):
   z=x-(n-1-i)+T;H=hist if z<=0 else tuple(sorted((*hist,z)));K=len(H);M=min(m,z);s=i+1;t=tail+x
   if K:
    if vals.get((K,s,t,M>=0),0)>=need:continue
    if any(sum(min(j,u) for u in H)-inc>=need for j,inc in enumerate(recinc(s,t),1)):continue
   count+=go(s,x,t,rem-max(0,z),H,M)
  return count
 ans=go(0,n,0,R.U(w)-l[0],(),2*n)
 print('low',d,'excess',need,'surviving donor rows',ans,'states',go.cache_info().currsize,flush=True)
 return ans

def feasible(a,b):
 return sum(a)==b and all(2*n*sum(a[-s:])<=2*s*b+(2*n-1)*s*(n-s) for s in range(1,n+1))
def F(a,T):return sum(max(0,x-i+T) for i,x in enumerate(a))
def rows(b,delta):
 # Sorted original donor, with at least n-2 entries congruent after a
 # possible change of one coordinate. Exhaustive: choose the repeated
 # residue, its n-2 representatives, then the remaining two entries.
 vals=range(-n-1,n+1);out=set()
 for r in range(n):
  vs=[x for x in vals if x%n==r]
  for p in itertools.combinations_with_replacement(vs,n-2):
   t=b+delta-sum(p)
   for x in vals:
    y=t-x
    if x<=y<=n:
     q=sorted((*p,x,y))
     if delta==0:
      a=tuple(q)
      if feasible(a,b):out.add(a)
     else:
      for j in range(n):
       if j and q[j]==q[j-1]:continue
       a=q.copy();a[j]-=delta;a=tuple(sorted(a))
       if feasible(a,b):out.add(a)
 return out

def matches(q,pattern):
 return any(collections.Counter((x-r)%n for x in q)==pattern for r in set(x%n for x in q))
def gauge(D):
 D=[list(a) for a in D];ds=list(map(sum,D))
 while max(ds)-min(ds)>n*n:
  i=ds.index(min(ds));D=[[x-1+(n if j==i else 0) for x in a] for j,a in enumerate(D)];ds=list(map(sum,D))
 return D
def block(D):
 D=sorted(gauge(D),key=sum)
 return sum(max(0,x-i-j+1) for i,a in enumerate(D) for j,x in enumerate(sorted(a)))
def inverse_first(D):
 return [[x-(i==0)-(j==0)+(2*n if i==j==0 else 0) for j,x in enumerate(a)] for i,a in enumerate(D)]
def obstruction(D):
 return min(block(A) for E in (D,inverse_first(D)) for A in (E,list(zip(*E))))

def middle_shapes(delta):
 if delta==-1:return ([0]+[1]*(n-1),[0]*(n-1)+[n-1],[-1]*(n-2)+[n-2,n-1])
 if delta==1:return ([0]*(n-1)+[1],[2-n]+[1]*(n-1),[2-n,3-n]+[2]*(n-2))
 assert False

def high(d,types):
 patterns=[]
 for w,delta,a,target in types:
  ds=[w]+[n*a]*(n-1-(delta!=0))+([n*a+delta] if delta else [])
  patterns.append(collections.Counter(x%n for x in ds))
 total=0;hist=collections.Counter();remain=[]
 for w,delta,a,target in types:
  T,b=divmod(w,n);T+=1
  count=0
  for row in rows(b,delta):
   if F(row,T)!=target:continue
   for j in (range(n) if delta else (0,)):
    if delta and j and row[j]==row[j-1]:continue
    q=list(row);q[j]+=delta
    if not any(matches(q,pattern) for pattern in patterns):continue
    if delta==0:
     Ds=[[[x+T-1 for x in row]]+[[a]*n]*(n-1)]
    else:
     Ds=[]
     for mid in middle_shapes(delta):
      m=[x+a-(delta==-1) for x in mid]
      ex=next(i for i,x in enumerate(mid) if sum(y%n==x%n for y in mid)==1)
      common=[x for i,x in enumerate(m) if i!=ex];oth=[i for i in range(n) if i!=j]
      for pos in itertools.combinations(oth,common.count(max(common))) if len(set(common))>1 else [()]:
       midrow=[min(common)]*n;midrow[j]=m[ex]
       for i in pos:midrow[i]=max(common)
       Ds.append([[x+T-1 for x in row],midrow]+[[a]*n]*(n-2))
    for D in Ds:
     assert sum(map(sum,D))==d
     v=obstruction(D);hist[v-R.B(d)]+=1;count+=1
     if v>R.B(d):remain.append(D)
  total+=count
  print('high type',d,w,delta,target,'matrices',count,flush=True)
 print('high',d,'explicit matrices',total,'remaining',len(remain),'hist',hist,flush=True)
 return remain

def main():
 M=pickle.load(open(R.outbase+'.remain.pkl','rb'));_,_,R.bad,_=pickle.load(open(R.outbase+'.pair.pkl','rb'))
 groups=collections.defaultdict(list);lows=[]
 for d,p,e,l,r in M:
  ds=[x+n*j for j,x in enumerate(p)];assert len(ds)==n and sum(ds)==d
  if len(set(ds[1:]))==1 and ds[1]<n*(n-3):
   lows.append((d,p,e,l,r));continue
  groups[d,p,r].append((e,l))
 lowremain=[]
 for d,p,e,l,r in lows:
  if low(d,p,e,l,r):lowremain.append((d,p,e,l,r))
 print('low cases',len(lows),'remaining',len(lowremain),flush=True)
 bydegree=collections.defaultdict(set)
 for (d,p,r),els in groups.items():
  ds=[x+n*j for j,x in enumerate(p)];a=collections.Counter(ds[1:]).most_common(1)[0][0]//n;plateau=n*a
  assert ds[0]<plateau and ds.count(plateau)>=n-2
  J=[j for j in range(1,len(p)) if ds[j]==plateau and 1<=p[j]//n+1<=n-2 and all(j<len(l) and l[j]==0 for e,l in els)]
  assert J,(d,p,r,els)
  # Permute plateau rows into the common zero-loss slot J[0]; all are constant.
  specials=[j for j in range(1,n) if ds[j]!=plateau]
  assert len(specials)<=1
  delta=ds[specials[0]]-plateau if specials else 0;assert delta in (-1,0,1)
  for e,l in els:
   if any(l[j] for j in range(1,len(l)) if ds[j]==plateau):continue
   target=R.U(p[0])-l[0];assert target>R.bal(p[0])
   if delta==-1:
    j=specials[0];assert p[j]//n+1==n-3 and p[j]%n==n-1 and R.U(p[j])-l[j]==(n-3)*(n-2)//2+n-3
   if delta==1:
    assert e-sum(l)==1 and a==n-2 and specials[0]==n-1
   bydegree[d].add((ds[0],delta,a,target))
 print('high groups',len(groups),'degrees',len(bydegree),'types',sum(map(len,bydegree.values())),flush=True)
 highremain=[]
 for d,types in sorted(bydegree.items()):
  if all(delta==0 for w,delta,a,target in types):
   # All plateau rows constant; transpose forces n-1 congruent donor residues.
   print('high unique residue',d,sorted(types),'excluded',flush=True);continue
  for D in high(d,sorted(types)):highremain.append((d,D))
 print('remaining low',len(lowremain),'high',len(highremain),flush=True)
 pickle.dump((lowremain,highremain),open(R.outbase+'.closure.pkl','wb'))
 if n==17:
  assert len(M)==54 and len(lows)==10 and len(groups)==36 and len(bydegree)==26
  assert not lowremain and not highremain
  print('PASS: complete width seventeen')
 if n==18:
  assert len(M)==73 and len(lows)==21 and len(groups)==42 and len(bydegree)==30
  assert not lowremain and not highremain
  print('PASS: complete width eighteen')
if __name__=='__main__':main()
