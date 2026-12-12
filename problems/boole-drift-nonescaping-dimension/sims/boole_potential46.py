"""Exact integer interval certificate for the bounded-potential theorem.
Run with Python 3 (without -O). No numerical approximations enter the tests.
"""
from math import isqrt
from time import perf_counter
import sys
if sys.flags.optimize:
 raise RuntimeError("Run without -O: assertions are part of the certificate.")
S=1<<30;N=128

def ceil(x,y):return (x+y-1)//y
def firstBound(b,t,upper):
 c=S*S-b*t;r=isqrt(c*c+4*b*S*S*S)
 return (c+r+(2*S if upper else 0))//(2*S)
def rootBound(p,b,upper):
 c=p+S;r=isqrt(c*c+4*b*S)
 return (c+r+(2 if upper else 0))//2

def Knum(t,e):return t*(2*S-e)*S+2*t*t*(S+e)
def Klo(t,e):return Knum(t,e)//(8*S*S)
def Khi(t,el,eh):return ceil(Knum(t,eh if 2*t>=S else el),8*S*S)

def box(bl,bh,tl,th):
 assert S<=bl<=bh<=3*S and 0<=tl<=th<=S
 wl=firstBound(bl,th,False);wh=firstBound(bh,tl,True)
 if wl<S:raise ValueError((wl,wh,bl,bh,tl,th))
 assert wl*wl*S+wl*bl*th <= (wl+bl)*S*S
 assert wh*wh*S+wh*bh*tl >= (wh+bh)*S*S
 cl=wl*S*S//(wh*wh+bh*S);ch=ceil(wh*S*S,wl*wl+bl*S)
 els=[cl,cl*(S+bl*tl//S)//S];ehs=[min(S,ch),min(S,ceil(ch*(S+ceil(bh*th,S)),S))]
 ki=[Klo(tl,0),Klo(tl,S)];loss=[0,0]
 for n in range(1,N+1):
  ql=wl*wl*S//(wl*wl+bh*S)
  if n>1:
   cl=wh*S*S//(wh*wh+bh*S);ch=ceil(wl*S*S,wl*wl+bl*S)
   dl=max(0,(wl*wl-wl*S-bh*S))*S//(wl*wl+bh*S)
   dh=ceil(max(0,(wh*wh-wh*S-bl*S))*S,wh*wh+bl*S)
   for i in range(2):
    els[i]=cl+dl*els[i]//S;ehs[i]=min(S,ch+ceil(dh*ehs[i],S))
  uhi=min(S,ceil(S*S,wl))
  for i in range(2):
   if (ql*els[i]//S+ki[i]-loss[i]-Khi(uhi,els[i],ehs[i]))*1000<S:return False
   loss[i]+=ceil((S-ql)*ehs[i],S)
  if n<N:
   lo,hi=rootBound(wl,bl,False),rootBound(wh,bh,True)
   assert lo>=wl+S and lo*(lo-wl-S)<=bl*S
   assert hi>=wh+S and hi*(hi-wh-S)>=bh*S
   wl,wh=lo,hi
 return all((l-k)*3<=2*S for l,k in zip(loss,ki))

def run():
 stack=[(S,3*S,0,S,0)];n=0;leaves=[];maxdepth=0;tic=perf_counter();hist={}
 while stack:
  bl,bh,tl,th,d=stack.pop();n+=1
  if box(bl,bh,tl,th):
   leaves.append((bl,bh,tl,th));maxdepth=max(maxdepth,d);hist[d]=hist.get(d,0)+1
  elif d>=40:raise AssertionError((bl,bh,tl,th,d))
  elif bh-bl>=2*(th-tl):
   bm=(bl+bh)//2;stack.extend([(bl,bm,tl,th,d+1),(bm,bh,tl,th,d+1)])
  else:
   tm=(tl+th)//2;stack.extend([(bl,bh,tl,tm,d+1),(bl,bh,tm,th,d+1)])
  if n%1000==0:print('progress',n,len(leaves),len(stack),perf_counter()-tic,flush=True)
 assert n==2*len(leaves)-1
 assert n==1695 and len(leaves)==848 and maxdepth==14
 print(dict(nodes=n,leaves=len(leaves),maxdepth=maxdepth,hist=hist,seconds=perf_counter()-tic))
 return leaves
if __name__=='__main__':run()
