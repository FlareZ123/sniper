from type79 import apery
from math import isqrt

def verify(m):
 r=isqrt(m)
 if m<=r*(r+1):
  gs=[2*m+1,2*m+r,3*m+r+1]
  O={(x,y,0) for x in range(r) for y in range(r-x)} # replaced below by exact weight formula
  f=[m*(2*max(k,u)+min(k,u))+i for i in range(m) for u,k in [divmod(i,r)]]
 else:
  d=m-r*(r+1);h=r-d+1;A=2*r;B=A+2
  # x common, y positive, z negative
  gs=[A*m-r,A*m+1,B*m-r-1]
  O={(x,y,0) for x in range(r+1) for y in range(r+1-x)}|{(x,0,z) for x in range(r) for z in range(1,r-x)}|{(x,0,r-x) for x in range(h,r)}
  assert len(O)==m,(m,r,d,len(O))
  f=[None]*m
  for x in O:
   w=sum(a*b for a,b in zip(x,gs));j=w%m
   assert f[j] is None,(m,j,x)
   f[j]=w
 a=apery(m,gs)
 assert a==f,(m,gs,[(i,x,y) for i,(x,y) in enumerate(zip(a,f)) if x!=y][:10])
 # independently check minimal generators
 assert all(a[g%m]==g and all(g2+a[(g-g2)%m]>g for g2 in gs if g2!=g) for g in gs)
 t=sum(all(w+g>a[(x+g)%m] for g in gs) for x,w in enumerate(a))
 assert t==isqrt(4*m)-1,(m,t,isqrt(4*m)-1,gs)
 return t
if __name__=='__main__':
 for m in range(4,3001):verify(m)
 for m in [4096,4097,5000,10000,10007,65537,99991,100000]:print(m,verify(m))
 print('PASS 3005 complete Apéry vectors and exact PF counts')
