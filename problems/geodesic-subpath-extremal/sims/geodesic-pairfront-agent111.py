#!/usr/bin/env python3
"""Exact joint paired-arm suffix certificate (standard library + C++17)."""
import argparse, hashlib, math, subprocess, tempfile
from pathlib import Path
from functools import lru_cache
from itertools import combinations_with_replacement
SMALL=[3,6,10,12,15,20,21,30,33,28,42,49,36,56,69,74,45,72,92,105,55,90,121,144,151,66,112,155,190,209,78,138,193,252,282,303,91,166,241,321,383,421,105,200,293,412,515,590,605]
def canon(n):
 if n%3==0:return [1,2]+[3]*((n-6)//3)+[2,1]
 if n%3==1:return [1,2,2]+[3]*((n-10)//3)+[2,2,1]
 return [1,2]+[3]*((n-8)//3)+[2,2,1]
def read_seed(path, pin):
 data=Path(path).read_bytes()
 assert hashlib.sha1(f'blob {len(data)}\0'.encode()+data).hexdigest()==pin
 M={};L={};res={}
 for i in range(40): M[0,i]=M[i,0]=i
 k=0
 for n in range(2,15):
  for p in range(1,n//2+1):
   M[p,n-p]=M[n-p,p]=SMALL[k]; k+=1
 assert k==49
 for line in data.decode().splitlines():
  n,*v=line.split();n=int(n);l=int(v[0].split('=')[1]);L[n]=l
  rr=dict(tuple(map(int,z[2:].split(':'))) for z in v if z.startswith('p='));res[n]=rr
  w=canon(n);c=min(sum(w[::2]),sum(w[1::2]));assert sum(w)==n
  for p in range(1,n//2+1):M[p,n-p]=M[n-p,p]=rr.get(p,l-int(p!=c))
 return M,L,res
@lru_cache(None)
def F(x,y):
 return max([1]+[1+a*F(y,x-a) for a in range(1,x+1)])
C=lambda a:a*(a-1)//2
@lru_cache(None)
def P(x,y):
 return max(F(i,j)*F(x-i,y-j) for i in range(x+1) for j in range(y+1))
@lru_cache(None)
def front(x,y,a):
 # full maximum, incomplete maximum, frontier (arm,gpn,shape,multi)
 if a<1 or a>x:return (0,0,())
 if x==a and y==0:return a,0,((a,a,(a,),False),)
 out={};inc=0
 for b in range(1,y+1):
  full,J,profiles=front(y,x-a,b)
  if not full:continue
  if a>1:inc=max(inc,a+(a*b-1)*(full//b))
  if J:inc=max(inc,a+a*J)
  for v,h,w,multi in profiles:
   A=a*(1+v);H=h+A+b*C(a)+a*C(b);key=A,H
   if key in out:out[key]=(out[key][0],True)
   else:out[key]=((a,)+w,multi)
 best=-1;f=[]
 for (A,H),(w,multi) in sorted(out.items(),reverse=True):
  if H>best:
   best=H;f.append((A,H,w,multi))
 return (f[0][0] if f else 0),inc,tuple(f)

class Split:
 def __init__(self,p,q,K,special=True):
  self.p=p;self.q=q;self.n=p+q;self.K=K;self.special=special;self.canon=tuple(canon(p+q));self.rev=self.canon[::-1]
 @lru_cache(None)
 def ub(self,x0,x1,a,b,x,other):
  e=C(a)*P(x1,x0-a)
  z=M[x0,x1]+b*e
  for t in range(1,min(b,other-1)+1):
   z=min(z,M[x0,x1+t]-t*(1+x)-a*C(t)+(b-t)*e)
  return z
 def sides(self,i,j,h,a,b):
  p,q=self.p,self.q
  if h==0:return i,j,q-j,p-i
  return j,i,p-i,q-j
 @lru_cache(None)
 def cut(self,i,j,h,a,b):
  s=i+j;t=self.n-s;x0,x1,y0,y1=self.sides(i,j,h,a,b)
  full,u,X=front(x0,x1,a);full2,v,Y=front(y0,y1,b)
  if not full or not full2:return True
  ex=self.ub(x0,x1,a,b,u,t) if u else 0;ey=self.ub(y0,y1,b,a,v,s) if v else 0
  if u and v and u*v+ex+ey>=self.K:return False
  for x,H,w,m in X:
   if v and x*v+H+b*C(a)+ey>=self.K:return False
  for y,H,w,m in Y:
   if u and u*y+ex+H+a*C(b)>=self.K:return False
  for x,H,w,m in X:
   for y,J,z,k in Y:
    val=x*y+H+J+b*C(a)+a*C(b)
    if val>=self.K and (not self.special or val>self.K or m or k or w[::-1]+z not in (self.canon,self.rev)):return False
  return True
 @lru_cache(None)
 def fails(self,i,j,h,a,b,d0,d1):
  if d0==0:return False,False
  p,q=self.p,self.q;s=i+j;t=p+q-s;x0,x1,y0,y1=self.sides(i,j,h,a,b)
  ex=self.ub(x0,x1,a,b,s,t+1);ey=self.ub(y0,y1,b,a,t,s+1)
  return (p-i)*d0+(q-j)*d1-C(t)+ex<self.K, i*d0+j*d1-C(s)+ey<self.K
@lru_cache(None)
def profiles(a,b):
 cnum=math.comb((1<<a)+b-2,b)
 rnum=math.comb((1<<b)+a-1,a)
 if min(cnum,rnum)>30000:return None
 ans=set()
 if cnum<=rnum:
  iterator=combinations_with_replacement(range(1,1<<a),b)
 else:
  iterator=(tuple(sum(((r>>j)&1)<<i for i,r in enumerate(rows)) for j in range(b)) for rows in combinations_with_replacement(range(1<<b),a))
 for cols in iterator:
  if 0 in cols:continue
  rows=[sum(((c>>i)&1)<<j for j,c in enumerate(cols)) for i in range(a)]
  d=[x.bit_count() for x in cols];S=sum(d);lo=min(d);Q=sum(x*(a+1-x) for x in d);lq=min(x*(a+1-x) for x in d)
  W=sum(d[i]*d[j] for i in range(b) for j in range(i) if not cols[i]&cols[j]);rr=any(not rows[i]&rows[j] for i in range(a) for j in range(i));cc=any(not cols[i]&cols[j] for i in range(b) for j in range(i))
  pairs=tuple(sorted((min((x&~y).bit_count(),(y&~x).bit_count()),max((x&~y).bit_count(),(y&~x).bit_count()),(x&y).bit_count()) for i,x in enumerate(rows) for y in rows[:i]))
  ans.add((S,lo,Q,lq,W,rr,cc,pairs))
 return ans
@lru_cache(None)
def pairV(x,y,u,w):
 return max((1+u*F(i,j))*(1+w*F(x-i,y-j)) for i in range(x+1) for j in range(y+1))
# At L2 next color is Q relative to root, so F(x,y) with x remaining Q and y remaining P.
@lru_cache(None)
def allprofiles(own,opp,a,b,rr,cc,inc):
 x,y=opp-a,own-1-b;out={};pr=profiles(a,b)
 if pr is not None:
  for S,lo,Q,lq,W,r,c,pairs in pr:
   if (rr and not r) or (cc and not c) or (inc and S==a*b):continue
   I=sum(min(P(own-1-z,opp-a),pairV(x,y,u,w)) for u,w,z in pairs)
   key=S,lo,Q,lq,W;out[key]=max(out.get(key,0),I)
 else:
  hi=a*b-int(inc)
  if rr:hi=min(hi,(a-1)*b)
  if cc:hi=min(hi,(b-1)*a)
  # independent total common/exclusive pair bounds by exact max-sum convolution
  pairs=C(a)
  if pairs:
   cvals=[P(own-1-z,opp-a) for z in range(b+1)]
   evals=[max(pairV(x,y,u,z-u) for u in range(z+1)) for z in range(b+1)]
   # compute max sum with given total. common bound decreasing, exclusive increasing.
   def conv(v):
    z=[0]
    for _ in range(pairs):
     nz=[-1]*(len(z)+b)
     for i,f in enumerate(z):
      for j,g in enumerate(v):nz[i+j]=max(nz[i+j],f+g)
     z=nz
    return z
   co,ex=conv(cvals),conv(evals)
   for i in range(1,len(ex)):ex[i]=max(ex[i],ex[i-1])
  if math.comb(a+b-1,b)<=10000:
   for d in combinations_with_replacement(range(1,a+1),b):
    S=sum(d);lo=d[0]
    if S>hi or (rr and d[-1]>=a) or (cc and (b<2 or d[0]+d[1]>a)):continue
    Q=sum(z*(a+1-z) for z in d);lq=min(z*(a+1-z) for z in d)
    W=min(sum(d[i]*d[j] for i in range(b) for j in range(i) if d[i]+d[j]<=a),(a*a//4)*min(C(b),(b-1)*(a*b-S)//a),(b-1)*(Q-S)//2)
    cmin=sum(C(z) for z in d);emax=Q-S;I=min(co[cmin],ex[emax]) if pairs else 0
    key=S,lo,Q,lq,W;out[key]=max(out.get(key,0),I)
   return [(*k,v) for k,v in out.items()]
  for S in range(b,hi+1):
   lo=max(1,S-(b-1)*a)
   if rr:lo=max(lo,S-(b-1)*(a-1))
   if cc and 2*lo>a:continue
   k,r=divmod(S,b);Q=(b-r)*k*(a+1-k)+r*(k+1)*(a-k)
   W=min((a*a//4)*min(C(b),(b-1)*(a*b-S)//a),(b-1)*(Q-S)//2)
   cmin=(b-r)*C(k)+r*C(k+1);emax=Q-S
   I=min(co[cmin],ex[emax]) if pairs else 0
   out[S,lo,Q,a,W]=I
 return [(*k,v) for k,v in out.items()]

def write_instance(p,q,K,d0,d1,path):
 assert p>=2 and q>=2 and p+q<=37
 with Path(path).open('w') as stream:
  def emit(*args):print(*args,file=stream)
  S=Split(p,q,K);states=[]
  @lru_cache(None)
  def go(i,j,side,a):
   if i+j==p+q:
    idx=len(states);states.append((1,a,[]));return idx
   out=[]
   for b in range(1,(p-i if side else q-j)+1):
    ni=i+(b if side else 0);nj=j+(0 if side else b)
    rows,cols=S.fails(i,j,side,a,b,d0,d1);inc=S.cut(i,j,side,a,b)
    if (rows or cols or inc) and a==1:continue
    if cols and b==1:continue
    lo=min(b,max(int(inc),b if rows else 0,a if cols else 0));hi=min(b,(a-1)*b)
    if lo>hi:continue
    idx=go(ni,nj,1-side,b)
    if idx>=0:out.append((idx,b,lo,hi,int(rows),int(cols)))
   if not out:return -1
   idx=len(states);states.append((0,a,out));return idx
  roots=[]
  for side,(own,opp) in enumerate([(p,q),(q,p)]):
   arr=[]
   for a in range(1,opp+1):
    i,j=(1,a) if side==0 else (a,1)
    if own==1 and a==opp:arr.append((a,0,-1,0,[]));continue
    for b in range(1,own):
     if i+j+b>p+q:continue
     ni=i+(b if side==0 else 0);nj=j+(0 if side==0 else b)
     rr,cc=S.fails(i,j,1-side,a,b,d0,d1);inc=S.cut(i,j,1-side,a,b)
     if (rr or cc or inc) and a==1:continue
     if cc and b==1:continue
     idx=go(ni,nj,side,b)
     if idx<0:continue
     prof=allprofiles(own,opp,a,b,rr,cc,inc)
     if prof:arr.append((a,b,idx,P(opp-a,own-1-b),prof))
   roots.append(arr)
  emit(len(states),len(roots[0]),len(roots[1]),K-M[p-1,q],K-M[p,q-1]);
  for t,a,v in states:
   emit(t,a,len(v))
   for z in v:emit(*z)
  for arr in roots:
   for a,b,idx,Pcap,pr in arr:
    emit(a,b,idx,Pcap,len(pr));
    for x in pr:emit(*x)

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--p',type=int,default=18);ap.add_argument('--q',type=int,default=19);ap.add_argument('--seed',choices=['a34','a4'],default='a34');ap.add_argument('--expect-pass',action='store_true');args=ap.parse_args()
 here=Path(__file__).resolve().parent
 seeds={'a34':('geodesic-bip-support-agent34-output.txt','2d545b3672b34b1520f1d18846fd2249e7d8c91a'),'a4':('geodesic-bip-support-fourth-agent4-output.txt','8c085cad0d5650be5f911e284897de9687f3a903')}
 filename,pin=seeds[args.seed];M,L,res=read_seed(here/filename,pin)
 p,q=args.p,args.q;K=L[p+q];d0=d1=0;target=2*K-p-q
 with tempfile.TemporaryDirectory() as td:
  exe=Path(td)/'pairfront';data=Path(td)/'input'
  subprocess.run(['g++','-O3','-std=c++17','-Wall','-Wextra',str(here/'geodesic-pairfront-agent111.cpp'),'-o',str(exe)],check=True)
  for step in range(100):
   write_instance(p,q,K,d0,d1,data)
   with data.open() as f:
    out=subprocess.check_output([str(exe)],stdin=f,text=True)
   u,v=map(int,out.split());u=min(u,d0) if step else u;v=min(v,d1) if step else v
   total=p*u+q*v
   print(f'{p}+{q} step={step} caps={u},{v} sum={total} target={target}',flush=True)
   if total<target:print('PASS',flush=True);break
   if step and (u,v)==(d0,d1):print('OPEN',flush=True);assert not args.expect_pass;break
   d0,d1=u,v
  else:raise RuntimeError('iteration cap, no certificate')
