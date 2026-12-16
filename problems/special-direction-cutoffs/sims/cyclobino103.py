from math import gcd,isqrt
from functools import lru_cache
@lru_cache(None)
def phi(m):
 n=m;r=m;q=2
 while q*q<=n:
  if n%q==0:
   r=r//q*(q-1)
   while n%q==0:n//=q
  q+=1
 if n>1:r=r//n*(n-1)
 return r
def divisors(m):return [e for e in range(3,m+1) if m%e==0]
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def good(g,m,e,f):
 p=g*m+1;k=2*g+2;s=1 if e%2==0 else 2
 return (4*k*(p-1)*f)**f <= e**(2*f)*p**(f+2*s)
def fourier(g,p):
 if g==1:return p<=79
 return p*(2*g-3)**2<=(2*g-1)**2*(2*g+2)**2

def cases():
 out=[];maxraw=(0,0,0);count_m=0
 for m in range(7,8192):
  f=phi(m);es=[(e,phi(e)) for e in divisors(m) if phi(e)>2*(1 if e%2==0 else 2)]
  gl=2 if m<256 else max(2,(m+5)//6)
  if m<=78 and prime(m+1) and good(1,m,m,f) and all(good(1,m,e,t) for e,t in es):out.append((m+1,1,m))
  if not good(gl,m,m,f):continue
  if any(not good(gl,m,e,t) for e,t in es if e>=7):continue
  count_m+=1
  hi=gl*2;lo=gl
  while good(hi,m,m,f):hi*=2
  while hi-lo>1:
   x=(hi+lo)//2
   if good(x,m,m,f):lo=x
   else:hi=x
  maxraw=max(maxraw,(lo*m+1,m,lo))
  for g in range(gl,lo+1):
   p=g*m+1
   if not fourier(g,p):continue
   if not prime(p) or any(not good(g,m,e,f) for e,f in es):continue
   out.append((p,g,m))
 assert maxraw==(37201,240,155) and len(out)==727 and max(out)==(8101,45,180) and max(m for p,g,m in out)==180
 print('raw bound',maxraw,'norm candidates',len(out),'max',max(out),'max m',max(m for p,g,m in out),'m after norm gates',count_m,flush=True)
 return out
if __name__=='__main__':
 R=cases();open('cyclobino-cases.txt','w').write('\n'.join(' '.join(map(str,x)) for x in sorted(R))+'\n')
