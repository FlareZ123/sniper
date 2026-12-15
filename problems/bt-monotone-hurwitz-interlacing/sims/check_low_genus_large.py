"""Exact all-parameter finite-genus search at larger sizes.
Usage python check_low_genus_large.py max_degree max_G [first_size=2].
G=2g, normalized by positive 2^G and nonzero b^G alpha^(n-1).
"""
from check_all_genus_general import partitions,splits,V,reduce_y,bezout,pd,strict_pos,evalp
from functools import lru_cache
from collections import Counter
from sympy.polys.rings import ring
from sympy import ZZ
import sys,time
P,u,t=ring('u,t',ZZ)
@lru_cache(None)
def F(G,mu):
 if G<0:return P.zero
 if mu==(1,):return P.one if G==0 else P.zero
 m=mu[-1];rest=mu[:-1];ans=P.zero
 for s,k in Counter(rest).items():
  L=list(rest);L.remove(s);ans+=s*k*F(G,tuple(sorted((m+s,)+tuple(L))))
 for a in range(1,m):
  b=m-a
  if G>=2:ans+=(u-1)*F(G-2,tuple(sorted((a,b)+rest)))
  for L,R,w in splits(rest):
   A=tuple(sorted((a,)+L));B=tuple(sorted((b,)+R))
   for h in range(G+1):ans+=w*F(h,A)*F(G-h,B)
 if G:ans+=2*(m-1)*F(G-1,mu)
 if m>1:ans+=(t-1)*F(G,tuple(sorted((m-1,)+rest)))
 return ans
@lru_cache(None)
def reduced(G,mu):
 d=sum(mu);p=F(G,mu);co=[V.zero for _ in range(d-1)]
 for (a,b),c in p.items():
  assert 1<=b<=d-1 and a<=G//2
  co[b-1][(a,)]=c
 return reduce_y(co,d)
def check(d,G):
 count=minor=0
 for mu in partitions(d):
  q=reduced(G,mu)
  assert strict_pos(q[-1]) and strict_pos(evalp(q,-2)),('endpoint',G,mu)
 for mu in partitions(d-1):
  f=reduced(G,mu)
  for m in set(mu):
   L=list(mu);L.remove(m);nu=tuple(sorted(L+[m+1]));g=reduced(G,nu)
   B=bezout(g,f) if (d-1)%2 else bezout(f,g)
   try:minor+=pd(B)
   except AssertionError as e:
    print('FAIL',G,mu,nu,'f',f,'g',g,flush=True);raise
   count+=1
 return count,minor
if __name__=='__main__':
 maxd=int(sys.argv[1]);maxG=int(sys.argv[2]);first=int(sys.argv[3]) if len(sys.argv)>3 else 3
 start=time.time();ct=mt=0
 for d in range(3,maxd+1):
  for G in range(maxG+1):
   if d>=first:
    a,b=check(d,G);ct+=a;mt+=b
    print('PASS size',d,'G',G,'edges',a,'minors',b,'elapsed',round(time.time()-start,1),flush=True)
   else:
    # Warm recurrence by degree; previous all-genus result covers these edges.
    for mu in partitions(d):F(G,mu)
 print('PASS total',ct,mt,'cache',F.cache_info(),flush=True)
