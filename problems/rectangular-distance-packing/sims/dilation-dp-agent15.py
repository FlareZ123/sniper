#!/usr/bin/env python3
"""Exact two-parity transfer DP for dilation comparison."""
def values(K,w,N):
 M=[[],[]]
 for p in (0,1):
  def gen(i,x):
   if i>=w:M[p].append(x);return
   gen(i+2,x);gen(i+2*K,x|(1<<i))
  gen(p,0)
 allm=M[0]+M[1];pc={x:x.bit_count() for x in allm};lim=2*K-2
 ban={x:[0]*(lim+1) for x in allm}
 for x in allm:
  for d in range(1,lim+1):
   f=x
   for j in range(1,2*K-d):f|=(x<<j)|(x>>j)
   ban[x][d]=f
 D=[{(0,)*lim:0},{(0,)*lim:0}];ans=[]
 for n in range(1,N+1):
  for p in (0,1):
   T={};ms=M[(n-1+p)%2]
   for s,v in D[p].items():
    f=0
    for d,x in enumerate(reversed(s),1):f|=ban[x][d]
    ss=s[1:]
    for x in ms:
     if not x&f:
      t=ss+(x,) if lim else ();z=v+pc[x]
      if z>T.get(t,-1):T[t]=z
   D[p]=T
  ans.append(max(max(d.values()) for d in D))
 return ans
if __name__=='__main__':
 import sys
 K=int(sys.argv[1]);W=int(sys.argv[2]);N=int(sys.argv[3]);q=int(sys.argv[4]) if len(sys.argv)>4 else 2
 for w in range(1,W+1):
  a=values(K,w,N);b=values(q*K,q*(w-1)+1,q*(N-1)+1)
  ex=[(n+1,x,y) for n,(x,y) in enumerate(zip(a,b[::q])) if x!=y]
  print(K,w,'scale',q,'exceptions',ex,flush=True)
