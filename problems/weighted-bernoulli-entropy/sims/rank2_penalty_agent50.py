from itertools import product,combinations
from fractions import Fraction as F
from collections import Counter
import sys
T=[t for t in product(range(-1,2),repeat=2) if any(t) and next(x for x in t if x)>0]
assert len(T)==4
B=lambda n,h,d:F(n+d*d,2**(h-1))
P=lambda h,d:F(max(69*h+31*d*d,70*h+30*d*d),100*2**(h-1))
def det(a,b):return a[0]*b[1]-a[1]*b[0]
def relations(c):
 act=[i for i,x in enumerate(c) if x];u,v=next((T[i],T[j]) for i,j in combinations(act,2) if det(T[i],T[j]));a,b=zip(u,v);D=det(a,b);out=[]
 for z in T:
  x=(det(z,b),det(a,z));vs=[sum(a*b for a,b in zip(x,T[i])) for i in act]
  if all(v in (0,D,-D) for v in vs):out.append(tuple(v//D for v in vs))
 return act,out

def sig(n,rels):
 parent={}
 def root(x):
  if x not in parent:parent[x]=x
  while parent[x]!=x:
   parent[x]=parent[parent[x]];x=parent[x]
  return x
 for r in rels:
  a=sum(1<<i for i,x in enumerate(r) if x>0);b=sum(1<<i for i,x in enumerate(r) if x<0)
  if not a or not b:return None
  rest=((1<<n)-1)^a^b;j=rest
  while True:
   parent[root(a|j)]=root(b|j)
   if not j:break
   j=(j-1)&rest
 groups={};remaining=Counter({k:__import__('math').comb(n,k) for k in range(n+1)})
 for x in parent:
  y=root(x)
  if y not in groups:groups[y]=[0]*(n+1)
  k=x.bit_count();groups[y][k]+=1;remaining[k]-=1
 sig=Counter(map(tuple,groups.values()))
 for k,m in remaining.items():
  if m:sig[tuple(int(i==k) for i in range(n+1))]+=m
 return tuple(sorted(sig.items()))

def comp(n,k):
 if k==1:yield (n,);return
 for i in range(n+1):
  for x in comp(n-i,k-1):yield (i,)+x

def main():
 for n in range(3,15):
  ss=set();profiles=assign=0
  for c in comp(n,4):
   if sum(x>0 for x in c)<2:continue
   act,rs=relations(c);hs=[sum(c[i] for j,i in enumerate(act) if r[j]) for r in rs]
   if min(hs)<2:continue
   if any(all(not(a and b) for a,b in zip(r,s)) for r,s in combinations(rs,2)):continue
   if n>=4 and min(P(h,h-2)+sum(B(n,k,k-2) for j,k in enumerate(hs) if j!=i) for i,h in enumerate(hs))<=2:continue
   profiles+=1
   for plus in product(*(range(c[i]+1) for i in act)):
    rv=[tuple(x for j,i in enumerate(act) for x in [r[j]]*plus[j]+[-r[j]]*(c[i]-plus[j])) for r in rs]
    if any(not (min(r)<0<max(r)) for r in rv):continue
    ds=[abs(sum(r)) for r in rv]
    if n>=4 and min(P(h,ds[i])+sum(B(n,k,ds[j]) for j,k in enumerate(hs) if j!=i) for i,h in enumerate(hs))<=2:continue
    assign+=1;s=sig(n,rv);assert s is not None;ss.add(s)
  print(n,profiles,assign,len(ss),flush=True)
  with open(f'/tmp/rank2_penalty_{n}.txt','w') as f:
   for s in sorted(ss):f.write(' '.join(str(x) for c,m in s for x in (m,*c))+'\n')
if __name__=='__main__':main()
