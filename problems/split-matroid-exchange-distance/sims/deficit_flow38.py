#!/usr/bin/env python3
"""Necessary scalar and bidirectional occupancy-flow screens for witness profiles."""
from math import comb
from functools import lru_cache
from itertools import product

def sc(k,d,cap):
 P=[]
 for b in range(d//2+1):
  a=d-2*b;q=k-a-b
  if q<0 or 2*q+a!=2*k-d or 3*k>d+7*b: continue
  partners=[c for c in range(d//2+1) if 3*k<=d+7*c and 2*c+b<=5*d-3*k and 2*b+c<=5*d-3*k and max(0,2*k-2*d+b+c-k)<=min(a,d-2*c)]
  if not partners:continue
  for w0 in range(q//2+1):
   if w0 and q<3:continue
   W=k-w0;O=a+3*b
   if (3*W+1)//2>O:continue
   types=[(r,w,z,u,v) for r in range(3,cap//2+1) for w in range(1,r//2+1) for v in range(2) for u in range(min(a,r-v)+1) for z in [r-u-v] if 0<=z<=b]
   def rec(start,t,W,Z,U,V,pair,Q,NP):
    if Z+U+(3*W+1)//2>O:return
    if W==0:
     h=len(t);m=h+1;Q=q+Q;D=3*k-Q
     S=min(comb(m,2)-3*k+2*D,(comb(m,2)-3*k+4*D)//2)
     if S<a or Z<b or Q<2*k or Q>3*k:return
     if V<q-w0:return
     nd=sum(1 for r,w,z,u,v in t if v and w>=2)
     Dmax=U+V-max(0,q-w0-nd)
     if Dmax<0:raise ValueError('bad Dmax')
     P.append(((a,b,q,w0,h),tuple(t),Q,D,S,Dmax))
     return
    for i in range(start,len(types)):
     r,w,z,u,v=types[i]
     if w>W or Z+z>3*b or U+u>a or V+v>2*(a+q) or pair+comb(z,2)>comb(b,2) or Q+r+q>3*k or NP+comb(r,2)>comb(k,2)-comb(q,2):continue
     rec(i,t+[types[i]],W-w,Z+z,U+u,V+v,pair+comb(z,2),Q+r,NP+comb(r,2))
   rec(0,[],W,0,0,0,0,0,0)
 out=[]
 for p in P:
  a,b,q,w0,h=p[0];Dmax=p[-1]
  if any(y[0][1]<=d-k+Dmax and b<=d-k+y[-1] and 2*y[0][1]+b<=5*d-3*k and 2*b+y[0][1]<=5*d-3*k and max(0,q+y[0][2]-k)<=min(a,y[0][0]) for y in P):out.append(p)
 return P,out

@lru_cache(None)
def local(t):
 r,w,z,u,v=t;opts=set()
 for vt in range(v+1):
  counts=((0,0,z),(1,1,u),(1,0,v-vt),(2,1,vt));l=u+vt;o=r-l
  for C in product(*(range(c+1) for _,_,c in counts)):
   if sum(C)!=w:continue
   cs=[(ty,lab) for (ty,lab,c),n in zip(counts,C) for _ in range(n)]
   choices=[[(m,m+f) for m in range(3) if m<=l-lab and 2-m<=o-(1-lab) for f in (0,1) if m+f<=2] for ty,lab in cs]
   for T in product(*choices):
    nL=sum(m for m,_ in T)
    if nL>l or 2*w-nL>o:continue
    M=[0]*9
    for (ty,_),(m,dest) in zip(cs,T):M[3*ty+dest]+=1
    opts.add((tuple(M),vt))
 return tuple(opts)

def row_sums(M):return tuple(sum(M[3*i:3*i+3]) for i in range(3))
def col_sums(M):return tuple(sum(M[3*i+j] for i in range(3)) for j in range(3))
def transpose(M):return tuple(M[3*j+i] for i in range(3) for j in range(3))

F=7;MASK=(1<<F)-1;LO=(1<<(7*F))-1;HIGH=sum(64<<(F*j) for j in range(7))
def enc(M,vt):return sum(n<<(F*j) for j,n in enumerate((*row_sums(M),*col_sums(M),vt,*M)))
def dec(x):return tuple((x>>(F*(7+j)))&MASK for j in range(9))
@lru_cache(None)
def local_enc(t):return tuple(enc(m,vt) for m,vt in local(t))
def fastflow(p,targets):
 a,b,q,w0,h=p[0];cap=(b,a,q);vsum=sum(t[4] for t in p[1])
 assert sum(cap)<=31 and vsum<=31
 init=[enc((0,0,0,0,0,0,w0-i,i,0),0) for i in range(w0+1)]
 types=sorted(p[1],key=lambda t:(len(local_enc(t)),-t[1]));out=set()
 for target in targets:
  cc=tuple(target);caps=tuple((*cap,*cc,min(2*q,vsum)))
  guard=HIGH+sum(n<<(F*j) for j,n in enumerate(caps))
  states={x for x in init if ((guard-(x&LO))&HIGH)==HIGH}
  for t in types:
   opts=local_enc(t);new=set()
   for s in states:
    for o in opts:
     x=s+o
     if ((guard-(x&LO))&HIGH)==HIGH:new.add(x)
   states=new
   if not states:break
  for x in states:
   vt=(x>>(F*6))&MASK
   if vsum-vt>2*a:continue
   m=dec(x)
   if m[8]>min(a,cc[1]):continue
   out.add(m)
 return out
def fastscreen(P,k,d):
 flows=[]
 for p in P:
  a,b,q,w0,h=p[0];Dmax=p[-1];targets=set()
  for y in P:
   aa,bb,qq,*_=y[0]
   if bb<=d-k+Dmax and b<=d-k+y[-1] and 2*bb+b<=5*d-3*k and 2*b+bb<=5*d-3*k and max(0,q+qq-k)<=min(a,aa):targets.add((bb,aa,qq))
  flows.append(fastflow(p,targets))
 union=set().union(*flows) if flows else set();rev={transpose(m) for m in union}
 return flows,[f&rev for f in flows]
