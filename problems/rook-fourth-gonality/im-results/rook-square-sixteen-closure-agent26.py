#!/usr/bin/env python3
"""Final multi-cross and residue-matrix closure for width sixteen.
Run with the same arguments as rook-square-allscore-agent26.py after it.
"""
import collections,functools,itertools,pickle,sys
from pathlib import Path
import importlib.util
spec=importlib.util.spec_from_file_location('allscore',Path(__file__).with_name('rook-square-allscore-agent26.py'))
R=importlib.util.module_from_spec(spec);spec.loader.exec_module(R)
n=R.n;assert n==16 and R.E0==0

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
 assert ans==0

def feasible(a,b):
 return sum(a)==b and all(2*n*sum(a[-s:])<=2*s*b+(2*n-1)*s*(n-s) for s in range(1,n+1))
def F(a,T):return sum(max(0,x-i+T) for i,x in enumerate(a))
def rows(b,delta):
 # Sorted original donor, with at least n-2 entries congruent after a
 # possible decrement of one coordinate. Exhaustive: choose the repeated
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

def high(d,w,target,bexc):
 T,b=divmod(w,n);T+=1;single=collections.Counter({0:15,b:1});double=collections.Counter({0:14,15:1,bexc:1});cand=[]
 for a in rows(b,0):
  if F(a,T)!=target:continue
  # Single-to-single residue type is impossible (also covered by general rigidity).
  assert not matches(a,single)
  if matches(a,double):cand.append([[x+T-1 for x in a]]+[[14]*n]*(n-1))
 for a in rows(b+1,-1):
  if F(a,T)!=target+1:continue
  for j in range(n):
   if j and a[j]==a[j-1]:continue
   q=list(a);q[j]-=1
   assert not matches(q,single)
   if not matches(q,double):continue
   # The row of degree 223 is one of these three shapes (see proof).
   for mid in ([0]+[1]*15,[0]*15+[15],[-1]*14+[14,15]):
    m=[x+13 for x in mid];ex=next(i for i,x in enumerate(mid) if sum(y%16==x%16 for y in mid)==1);common=[x for i,x in enumerate(m) if i!=ex]
    oth=[i for i in range(n) if i!=j]
    for pos in itertools.combinations(oth,common.count(max(common))) if len(set(common))>1 else [()]:
     row=[min(common)]*n;row[j]=m[ex]
     for i in pos:row[i]=max(common)
     cand.append([[x+T-1 for x in a],row]+[[14]*n]*(n-2))
 assert len(cand)==71
 for D in cand:
  assert sum(map(sum,D))==d
  assert obstruction(D)<=R.B(d),(d,D,obstruction(D),R.B(d))
 print('high ambiguous',d,'explicit matrices',len(cand),'all excluded',flush=True)

def main():
 M=pickle.load(open(R.outbase+'.remain.pkl','rb'));_,_,R.bad,_=pickle.load(open(R.outbase+'.pair.pkl','rb'))
 assert len(M)==25
 lowcases=[];highcases=[]
 for d,p,e,l,r in M:
  ds=[x+n*j for j,x in enumerate(p)];assert len(ds)==n and sum(ds)==d
  if d<3000:
   assert ds[0]<ds[1] and len(set(ds[1:]))==1;lowcases.append((d,p,e,l,r));low(d,p,e,l,r)
  else:
   assert e-sum(l)==1 and not any(l[1:]);highcases.append((d,p,e,l,r))
   if d in (3464,3479,3494):
    assert ds[1:]==[224]*15 or ds[1:]==[223]+[224]*14
   else:
    assert ds[1:]==[ds[1]]*15 and ds[1] in (208,224)
    assert R.U(p[0])-l[0]>R.bal(p[0])
 # High unambiguous degrees: transpose and residue rigidity exclude the
 # single anomalous row with all other rows constant. These assertions check
 # that the numerical certificate has exactly the patterns used in the proof.
 assert collections.Counter(d for d,*_ in lowcases)=={1439:1,1454:1,1679:1,1694:1,1919:1,1934:2}
 assert collections.Counter(d for d,*_ in highcases)=={3404:1,3419:1,3434:1,3449:1,3209:1,3224:1,3239:1,3464:2,3465:1,3479:2,3480:1,3494:2,3495:1,3509:1,3524:1}
 for d,w,target,bexc in [(3464,104,29,9),(3479,119,37,8),(3494,134,46,7)]:
  P=[(p,e,l) for dd,p,e,l,r in highcases if dd==d]
  assert {(p[0],p[1],R.U(p[0])-l[0]) for p,e,l in P}=={(w,208,target),(w+1,207,target+1)}
  high(d,w,target,bexc)
 print('PASS: all width-16 weighted cases excluded; residue rigidity handles the other high degrees.')
if __name__=='__main__':main()
