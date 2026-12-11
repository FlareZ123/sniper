"""A truncated Taylor polynomial in t=Q/Qmax, 0<=t<=1.
Last slot is an enclosure of the t**(k+1) coefficient function.
"""
from pf_rank_interval53 import *
K=3
PZ=(Z,)*(K+2); PO=(O,)+(Z,)*(K+1)
def pc(a):return (a,)+(Z,)*(K+1)
def pa(a,b):return tuple(add(x,y) for x,y in zip(a,b))
def pn(a):return tuple(neg(x) for x in a)
def pb(a,b):return tuple(sub(x,y) for x,y in zip(a,b))
def hull0(a):return min(0,a[0]),max(0,a[1])
def pe(a):
 c=a[-1]
 for x in a[-2::-1]:c=add(x,hull0(c))
 return c

def pm(a,b):
 if a==PZ or b==PZ:return PZ
 if a==PO:return b
 if b==PO:return a
 out=[Z]*(K+2)
 for i in range(K+1):
  if a[i]==Z:continue
  for j in range(K+1):
   if b[j]==Z:continue
   v=mul(a[i],b[j]);l=i+j
   if l>K+1:v=hull0(v)
   l=min(l,K+1);out[l]=add(out[l],v)
 if a[-1]!=Z:out[-1]=add(out[-1],mul(a[-1],pe(b)))
 if b[-1]!=Z:out[-1]=add(out[-1],mul(b[-1],pe(a[:-1]+(Z,))))
 return tuple(out)
def pd(a,b):
 assert all(x==Z for x in b[1:]);return tuple(div(x,b[0]) for x in a)
def pp(a,n):
 out=[PO]
 for _ in range(n):out.append(pm(out[-1],a))
 return out

def hmodel(r,u,Qmax,n):
 # r and u fixed, interval Q with scale Qmax
 rr=ps(r,max(n,n*(n-2)//8));uu=mul(u,u);vv=add(u,uu)
 f=[O,O];L=[O];p=[PO];Q=(Z,Qmax)+(Z,)*K;rq=pm(pc(r),Q)
 for j in range(2,n+1):f.append(add(f[-1],mul(mul(vv,sub(O,rr[j-1])),f[-2])))
 for j in range(1,n+1):L.append(mul(L[-1],sub(O,rr[j])));p.append(pm(p[-1],pb(pc(rr[j-1]),rq)))
 F=[div(f[j],L[j]) for j in range(n+1)];W=pp(pm(pc(uu),Q),n//2)
 for h in range(1,len(W)):W[h]=pm(W[h],pc(div(rr[h*(h-1)//2],L[h])))
 g=[PO];h=[PO]
 for j in range(1,n+1):
  v=PZ
  for k in range(j//2+1):v=pa(v,pm(pm(pc(F[j-2*k]),W[k]),p[j-k]))
  g.append(pn(v) if j%2 else v)
  z=PZ
  for i in range(1,j+1):z=pb(z,pm(g[i],h[j-i]))
  h.append(z)
 return h

def hm(r,u,Qmax,n):return [pe(x) for x in hmodel(r,u,Qmax,n)]

if __name__=='__main__':
 for n in (16,20,30):
  for M in (10,12,16):
   r=point(S//2);c=Checker(n,M);a,b,_=c.bracket1(S//2,0)
   print(n,M,fmt((a,b)),fmt(hm(r,point(a),c.qbox(r,0)[0][1] and point(c.qbox(r,0)[0][1]),n)[-1]))
