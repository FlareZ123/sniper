#!/usr/bin/env python3
"""Exact scalar frontier for bounded positive-even count, pure states.
Usage: python3 bounded_positive113.py B; emits bB_bad.txt residual cells.
"""
from math import comb,factorial
from functools import lru_cache
from collections import Counter
import sys
f=lru_cache(None)(factorial);C=lru_cache(None)(comb)
def c(n,k):return C(n,k) if 0<=k<=n else 0
def bal(n,K):
 a,r=divmod(n,K);return f(a)**(K-r)*f(a+1)**r
def capprod(L,cap,r):
 if not L:return int(r==0)
 if cap<=0:return 0
 r=max(r,(L+cap-1)//cap)
 if r>L:return 0
 if cap==1:return 1
 q,s=divmod(L-r,cap-1);return f(cap)**q*f(s+1)
def parts(n,k,m=1):
 if k==0:
  if n==0:yield ()
  return
 for a in range(m,n//k+1):
  for b in parts(n-a,k-1,a):yield (a,)+b
@lru_cache(None)
def joint(t,e,b,K,L):
 A=e+K-2;z=t-b;G=t-e+1;ans=0
 for q in range(max(1,A-L),min(K,b)+1):
  for P in parts(b,q):
   den=1
   for a in P:den*=f(a)
   E=f(b)*f(z)//den//2**max(0,(A-b+1)//2)
   mult=f(q)
   for v in Counter(P).values():mult//=f(v)
   # Last cluster is positive or zero, by symmetry.
   ans+=mult*(c(K-1,q)*min(E,f(G))+c(K-1,q-1)*min(E,f(G+1)))
 return ans

def bounds(t,e,b,K,L):
 h=t-e//2;g=t-e;z=t-b;o=t-L;A=e+K-2;R=(A+1)//2
 if L<max(e-2,A-min(K,b,z)):return 0
 if b+L<=e:return 0
 m=b+L-e+1;lt=b+L
 Q=min(c(b+K-1,b),c(z+K-1,z),c(t,b))
 vals=[K**b*f(z)//2**max(0,(A-b+1)//2), Q*f(min(t,g+2)), Q*f(b)*f(z)//bal(b,K),f(t)//2**R,
 f(t)//f(e)+2*f(t)//f(e-1)+f(t)//f(e-2),
 min(f(lt)//f(e-1),f(m)*(c(lt-1,m-1)+c(lt-2,m-2)-c(lt-3,m-3)))*min(f(z),f(o))]
 if min(vals)<=f(h):return min(vals)
 rank=0
 for q in range(max(1,A-L),min(K,b)+1):
  mx=0
  for u in range(max(0,b-L),min(b,o-1)+1):
   cap=min(o-u,t//2)+b-u
   w=c(min(b,u+L-A+q),u)*f(o)*capprod(L,cap,e-2)//bal(u,q)
   mx=max(mx,w)
  rank+=c(K,q)*c(b-1,q-1)*mx
 vals+=[rank,joint(t,e,b,K,L)]
 return min(vals)

def main():
 b=int(sys.argv[1]) if len(sys.argv)>1 else 3
 cells=0;bad=[];pre=0
 for e in range(4,2*b+1):
  for t in range(b+1,12*(b+1)**2):
   if 2*t-e<=23 or t<e:continue
   h=t-e//2;z=t-b;G=t-e+1
   H=f(h)
   if f(t)//f(e)+2*f(t)//f(e-1)+f(t)//f(e-2)<=H:continue
   for K in range(4,(t-e)//2+2):
    if e>=2*K+1:continue
    A=e+K-2;R=(A+1)//2
    Q=min(c(b+K-1,b),c(z+K-1,z),c(t,b))
    if min(f(t)//2**R,K**b*f(z)//2**max(0,(A-b+1)//2), Q*f(min(t,G+1)),Q*f(b)*f(z)//bal(b,K))<=H:pre+=1;continue
    if joint(t,e,b,K,t)<=H:pre+=1;continue
    for L in range(max(e-2,A-min(K,b,z)),t+1):
     cells+=1
     N=bounds(t,e,b,K,L)
     if N>H:bad.append((t,e,b,K,L))
 print('b',b,'prepaid state cells',pre,'word cells',cells,'bad',len(bad))
 print('t distribution',sorted(Counter(x[0] for x in bad).items()))
 print('e,K,L distribution',sorted(Counter((x[1],x[3],x[4]) for x in bad).items())[:100])
 print(bad[:80]);open('b%d_bad.txt'%b,'w').write('\n'.join(' '.join(map(str,x)) for x in bad)+'\n')
if __name__=='__main__':main()
