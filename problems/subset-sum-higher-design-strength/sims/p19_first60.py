"""Exact first-layer finite complement to n>=200 P^2, k>7P."""
from math import comb,isqrt
from collections import Counter,defaultdict
from functools import lru_cache
P=(3,5,7,11,13,17,19)

def orders(primes,lim):
 out=[(1,())]
 for p in primes:
  pp=[(1,0)];a=p;e=1
  while a<lim:pp.append((a,e));a*=p;e+=1
  out=[(n*a,es+(e,)) for n,es in out for a,e in pp if n*a<lim]
 return sorted(out)
@lru_cache(None)
def bc(n,k):return comb(n,k) if 0<=k<=n else 0

def scalar_num(p,m,s,a):
 return (m-2)*(a*(a-1)//2*(m-1-s)+(p-a)*(p-a-1)//2*s)-p*(p-1)*s*(m-1-s)

def run():
 allfail={}
 for Pmax in P[4:]:
  pp=P[:P.index(Pmax)+1];L=200*Pmax**2
  fail=Counter();N=0;blocks=0;individual=0;zeros=[];no=0;analytic=0;scalar_trials=0;bad_k=defaultdict(set)
  for n,es in orders(pp,L):
   if not es[-1] or sum(e>0 for e in es)<2 or n<14*Pmax+5:continue
   no+=1;kl=7*Pmax+1;kh=(n-3)//2
   for p,e in zip(pp,es):
    if not e or p==3:continue
    m=n//p
    # Independently solve the exact scalar quadratic for every residue.
    # This includes zeros hidden by the uniform nonzero-signal bound.
    for a in range(1,p+1):
     scalar_trials+=1;A=2*p*(p-1);B0=-(p-1)*((p+2*a)*m-4*a);C0=a*(a-1)*(m-1)*(m-2);d=B0*B0-4*A*C0
     if d<0:continue
     rt=isqrt(d)
     if rt*rt!=d:continue
     for z in set((-B0+rt,-B0-rt)):
      if z%(2*A):continue
      s=z//(2*A);k=p*s+a-1
      if s>=1 and kl<=k<=kh and (not es[0] or k%3==2):zeros.append((n,p,k,a))
    for s in range(kl//p,kh//p+1):
     lo=max(kl,p*s);hi=min(kh,p*s+p-1)
     step=3 if es[0] else 1
     if es[0]:lo+=((2-lo)%3)
     if lo>hi:continue
     ct=(hi-lo)//step+1;N+=ct
     # Sufficient uniform lower bound by Vandermonde; independent of exact digit.
     R=m-3-m//3;T=s-1-s//3
     den=s*(m-1-s);J=(n+hi)*hi
     # If T,R-T>=8 and R-7>=m/2, the eight-factor product is a rigorous
     # lower bound on C(R,T), avoiding huge integer evaluations.
     if min(T,R-T)>=8 and 2*(R-7)>=m and m**8>256*40320*max(2,den)*J:
      analytic+=ct;continue
     if bc(R,T)>max(2,den)*J:
      blocks+=ct;continue
     B=bc(m-3,s-1);U=bc(m//3,s//3)
     if B>max(2,den)*J*U:
      blocks+=ct;continue
     for k in range(lo,hi+1,step):
      individual+=1;a=k-p*s+1;C=scalar_num(p,m,s,a);J=(n+k)*k*U
      if B<=2*J or (C and B*abs(C)<=den*J):
       fail[n]+=1;bad_k[n].add(k)
   bc.cache_clear()
  print('P',Pmax,'orders',no,'tests',N,'analytic',analytic,'blocks',blocks,'individual',individual,'failed',sum(fail.values()),'n',sorted(fail.items()),'scalar_trials',scalar_trials,'zeros',zeros,flush=True)
  allfail[Pmax]=tuple(sorted(fail));assert not zeros
  for n,ks in sorted(bad_k.items()):print("K",Pmax,n,min(ks),max(ks),len(ks),flush=True)
 return allfail
if __name__=='__main__':run()
