"""Exact finite diagnostic for the arbitrary-fan, <=3-sector theorem.
Sampling is not the proof. Only stdlib; run python three_sectors7.py.
"""
from collections import Counter
from itertools import combinations
from math import gcd, comb
from random import Random

def det(p,q): return p[0]*q[1]-p[1]*q[0]
def weight(d): return sum(max(0,x) for x in d)
def G(h,n,w): return comb(h-w+n,n) if w<=h else 0
def join(*cs): return sum(map(max,zip(*cs)))
def dominates(a,b): return all(x<=y for x,y in zip(a,b))

def check(k,h,trials,seed=711):
 rng=Random(seed); stats=Counter(); maxfan=0
 for t in range(trials):
  scale=rng.choice((1,1,2,3,4,5,6)); u=tuple(rng.randint(-h//scale,h//scale) for _ in range(k-1));u+=(-sum(u),)
  v=tuple(rng.randint(-h//scale,h//scale) for _ in range(k-1));v+=(-sum(v),)
  if max(weight(u),weight(v))>h: continue
  ds=[abs(u[a]*v[b]-u[b]*v[a]) for a,b in combinations(range(k),2)]
  if gcd(*ds)!=1 or 0 in ds:continue
  # Exclude planes forcing two tuple entries equal.
  if any(all(u[l]*v[m]==u[m]*v[l] for l,m in combinations([j for j in range(k) if j not in (a,b)],2)) for a,b in combinations(range(k),2)):continue
  D=max(ds);R=2*h*max(map(abs,v))//D;S=2*h*max(map(abs,u))//D
  if (2*R+1)*(2*S+1)>10000:continue
  dirs=[]
  for a in range(-R,R+1):
   for b in range(-S,S+1):
    if (a>0 or a==0 and b>0) and gcd(a,b)==1:
     d=tuple(a*x+b*y for x,y in zip(u,v))
     if weight(d)<=h:dirs.append(((a,b),d))
  if len(dirs)<2 or any(0 in d for p,d in dirs):continue
  if any(len({abs(d[j]) for p,d in dirs})!=len(dirs) for j in range(k)):continue
  groups=len({tuple(d[j]>0 for p,d in dirs) for j in range(k)})
  if groups>3:continue
  short=min(dirs,key=lambda t:weight(t[1]));ind=min((t for t in dirs if det(t[0],short[0])),key=lambda t:weight(t[1]))
  assert abs(det(short[0],ind[0]))==1
  maxfan=max(maxfan,len(dirs))
  for i in range(k):
   P={tuple(s*x for x in p):tuple(max(0,s*x) for x in d) for p,d in dirs for s in (1 if d[i]<0 else -1,)}
   M=[p for p,c in P.items() if not any(p!=q and dominates(e,c) for q,e in P.items())]
   assert len(M) in (2,3),(u,v,i,M)
   assert all(abs(det(p,q))==1 for p,q in combinations(M,2))
   for p,d in (short,ind):assert tuple((1 if d[i]<0 else -1)*x for x in p) in M
   deficit=sum(G(h,k-1,sum(c)) for c in P.values())
   for p,q in combinations(P,2):
    if abs(det(p,q))==1:
     deficit-=G(h,k-1,join(P[p],P[q]));r=tuple(x+y for x,y in zip(p,q))
     if r in P:deficit+=G(h,k-1,join(P[p],P[q],P[r]))
   if len(M)==2:
    p,q=M;c,e=P[p],P[q];w,j=sum(c),sum(e);z=join(c,e)
    assert z>h or z==w+j
    pred=G(h,k-1,w)+G(h,k-1,j)-G(h,k-1,z)
   else:
    p,q,r=next((p,q,r) for p,q in combinations(M,2) for r in M if tuple(x+y for x,y in zip(p,q))==r)
    c,e,f=P[p],P[q],P[r]; A,B=sum(c),sum(e); X=sum(z for x,z in zip(c,f) if x); Y=sum(z for x,z in zip(e,f) if x)
    assert join(c,e)==A+B and sum(f)==X+Y and 0<X<A and 0<Y<B
    assert join(c,f)==A+Y and join(e,f)==B+X
    pred=G(h,k-1,A)+G(h,k-1,B)+G(h,k-1,X+Y)-G(h,k-1,A+Y)-G(h,k-1,B+X)
   assert pred==deficit,(u,v,i,M,pred,deficit)
   stats[groups,len(M)]+=1
 print('k,h,trials,orientations,maxfan,counts:',k,h,trials,sum(stats.values()),maxfan,sorted(stats.items()),flush=True)
if __name__=='__main__':
 for k in (4,5,6,7):check(k,160,12000)
