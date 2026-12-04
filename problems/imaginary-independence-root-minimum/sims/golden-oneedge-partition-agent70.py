#!/usr/bin/env python3
from itertools import product, combinations
from math import comb, prod
from collections import defaultdict
import json,sys,time

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def mult(a,b):
 c=[0]*7
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 for i in range(6,3,-1):
  c[i-4]-=c[i];c[i-2]-=3*c[i]
 return tuple(c[:4])
X=[(1,0,0,0)];Y=X[:]
for k in range(40):
 X.append(mult(X[-1],(0,1,0,0)));Y.append(mult(Y[-1],(1,1,0,0)))

def residue(j,w):
 a,b,c,d=w
 z=[mult(X[6-j],Y[sum(w)]),mult(X[7-j],Y[a+b]),mult(X[7-j],Y[a+c])]
 return tuple(C(6,j)*sum(q) for q in zip(*z))

class Model:
 def __init__(self):self.groups=[];self.ng=0;self.inds={};self.rows=[];self.rhs=[];self.tags=[];self.n=0
 def group(self,tag,keys):
  keys=list(keys);assert keys
  off=self.n;self.n+=len(keys); self.groups.append((tag,off,self.n)); self.inds[tag]={k:off+i for i,k in enumerate(keys)}
  return self.inds[tag]
 def row(self,row,rhs=0,tag=None):
  row={i:v for i,v in row.items() if v}
  if row:self.rows.append(row);self.rhs.append(rhs);self.tags.append(tag)
  elif rhs<0: raise ValueError('empty contradiction')
 def eq(self,row,rhs=0,tag=None):self.row(row,rhs,tag);self.row({i:-v for i,v in row.items()},-rhs,tag)
 def exact(self,y):
  v=[0]*self.n; b=0
  for i,t in y:
   assert t<0
   b+=t*self.rhs[i]
   for c,w in self.rows[i].items():v[c]+=t*w
  return b-sum(max(v[a:b]) for _,a,b in self.groups)

def build(T,d):
 N=sum(T);W=list(product(*(range(t+1) for t in T)));m=6
 assert len(T)==len(d)==4 and N in (17,18) and T[1]<=T[2] and T[0]+T[2]<=N-2
 assert d[0]==0 and all(0<=a<=b for a,b in zip(d,T))
 V={j:([T] if j==6 else [w for w in W if (j>0 or w==d) and sum(w)<=N-7+j and w[0]+max(w[1:3])<=N-8+j and all(x>=y for x,y in zip(w,d))]) for j in range(7)}
 M=Model(); p={j:M.group(('p',j),V[j]) for j in range(7)}
 for k in range(4):M.eq({p[j][w]:residue(j,w)[k] for j in V for w in V[j]},tag=('root',k))
 M.row({p[5][w]:-6*sum(w) for w in V[5]},86-8*N+2*T[0]+T[1]+T[2],tag=('cross',))
 S=tuple(t-e for t,e in zip(T,d));qs=[q for q in product(*(range(s+1) for s in S)) if sum(q)]
 for q in qs:
  cs={w:prod(C(a-b,c) for a,b,c in zip(w,d,q)) for w in W if all(a>=b for a,b in zip(w,d))}
  for u in range(1,7):M.row({p[j][w]:-(-1)**(u-j)*C(u,j)*cs[w] for j in range(u+1) for w in V[j] if cs[w]},tag=('mixed',q,u))
 # all orthants, all projected thresholds
 active=[i for i,t in enumerate(S) if t];projs=[z for k in range(1,len(active)+1) for z in combinations(active,k)]
 for j in range(6):
  for q in qs:
   wmin=tuple(a+b for a,b in zip(q,d));row={p[j][w]:1 for w in V[j] if all(a>=b for a,b in zip(w,wmin))};row.update({p[j+1][w]:-1 for w in V[j+1] if all(a>=b for a,b in zip(w,wmin))});M.row(row,tag=('orth',j,q))
 for z in projs:
  def wgt(w):return sum(w[i] for i in z)
  total=wgt(T);emp=wgt(d)
  for j in range(6):
   for k in range(j+1,6):
    a=6-j;b=6-k
    for t in range(1,total-emp+1):
     row={p[j][w]:max(0,b*(total-wgt(w))-a*t) for w in V[j]};row.update({p[k][w]:-a*max(0,total-wgt(w)-t) for w in V[k]});M.row(row,tag=('jensen',z,j,k,t))
  for j in range(6):
   for t in range(emp+1,total+1):
    row={p[j][w]:1 for w in V[j] if wgt(w)>=t};row.update({p[j+1][w]:-1 for w in V[j+1] if wgt(w)>=t});M.row(row,tag=('sum',z,j,t))
  for j in range(1,6):
   for k in range(j,6):
    if j+k<6:continue
    l=j+k-6
    for s in range(emp+1,max(map(wgt,V[j]))+1):
     for t in range(max(emp+1,total+emp+1-s),max(map(wgt,V[k]))+1):
      row=defaultdict(int)
      for w in V[j]:
       if wgt(w)>=s:row[p[j][w]]+=1
      for w in V[k]:
       if wgt(w)>=t:row[p[k][w]]+=1
      for w in V[l]:
       if wgt(w)>=s+t-total:row[p[l][w]]-=1
      M.row(row,1,tag=('overlap',z,j,k,s,t))
 # Coupled full vector partition law. For random ordered disjoint U,V, w(U)+w(V)-d <= w(U union V),
 # and all three marginals must agree. Group explicitly, rather than projected cuts.
 for j in range(1,4):
  for k in range(j,7-j):
   l=j+k
   keys=[]
   for a in V[j]:
    for b in V[k]:
     lo=tuple(x+y-z for x,y,z in zip(a,b,d))
     if any(x>y for x,y in zip(lo,T)):continue
     for c in V[l]:
      if all(x<=y for x,y in zip(lo,c)):keys.append((a,b,c))
   g=M.group(('part',j,k),keys)
   for h,rank in enumerate((j,k,l)):
    by=defaultdict(dict)
    for t,i in g.items():by[t[h]][i]=1
    for w in V[rank]:
     row=by[w];row[p[rank][w]]=-1;M.eq(row,tag=('part',j,k,h,w))
 return M,V

def replay(path):
 data=json.load(open(path,encoding='utf-8'))
 assert isinstance(data,list)
 checked=set()
 for c in data:
  T=tuple(c['T']);d=tuple(c['d']);assert c['level']==3 and (T,d) not in checked
  M,_=build(T,d)
  y=c['y'];assert all(isinstance(i,int) and 0<=i<len(M.rows) and isinstance(v,int) and v<0 for i,v in y)
  assert len({i for i,v in y})==len(y)
  gap=M.exact(y);assert gap==c['gap'] and gap>0
  checked.add((T,d));print('PASS',T,d,len(y),gap,flush=True)
 for T in sorted({T for T,d in checked}):
  N=sum(T)
  D={(0,b,c,d) for b,c,d in product(*(range(t+1) for t in T[1:])) if b+c+d<=N-7 and max(b,c)<=N-8}
  found={d for t,d in checked if t==T}
  print('CAPACITY',T,len(found),len(D),'COMPLETE' if found==D else 'PARTIAL',flush=True)
 return checked

if __name__=='__main__':
 replay(sys.argv[1])
