from math import isqrt,gcd
from collections import Counter

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def prime_ok(h,p):
 for q in range(3,p,2):
  while h%q==0:h//=q
 return h==1

def U(n,p):
 a=n//p
 return n*(n+1)//2 - a*(n+1)+p*a*(a+1)//2

def cdiv(a,b):return (a+b-1)//b

def cbrtceil(a):
 # a nonnegative integer
 lo,hi=0,1
 while hi**3<a:hi*=2
 while hi-lo>1:
  m=(hi+lo)//2
  if m**3>=a:hi=m
  else:lo=m
 return hi

def short3(n,p,l):
 return sum(max(0,(n-i-(1-i*l)%3)//3+1) for i in range(1,n+1) if i%p)

def raw(k,p,D,J,l):
 return sum(max(0,(k-i-(J-i*l)%D)//D+1) for i in range(1,k+1) if i%p)

def divs(n):
 for d in range(1,isqrt(n)+1):
  if n%d==0:
   yield d
   if d*d!=n:yield n//d

def main(limit=127):
 stats=Counter(); survivors=[]
 for p in range(5,limit+1):
  if not prime(p):continue
  for r in range(1,p+1):
   k=4*p+r; C=U(r,p); B1=U(p+r,p); B2=U(2*p+r,p); B3=U(3*p+r,p); T=U(k,p)
   cap=max(3+cdiv(8*B1,C),3+cbrtceil(cdiv(48*B3+32*B1,C)))
   cc=[24*short3(p+r,p,l)-8*B1 for l in range(3)]
   lo=cdiv(2*k+3,p);lo+=1-lo%2
   for m in range(lo,cap+1,2):
    is3=m%3==0
    if is3 and k%3!=2:continue
    z=24*B3-12*(m-1)*B2+4*(m-1)*(m-2)*B1-(m-1)*(m-2)*(m-3)*C
    for g in (1,p):
     if m%g:continue
     h=m//g
     if h<3 or h%p==0:continue
     pred=[g*(z+(cc[l] if is3 else 0)) for l in range(3)]
     if pred[2]<0 or pred[2]>24*T or pred[2]%24:continue
     if not prime_ok(h,p):continue
     stats['scalar']+=1
     hp3=1;temp=h
     while temp%3==0:hp3*=3;temp//=3
     for D in divs(h):
      if not 3<=D<k or D%hp3:continue
      stats['D']+=1
      L=sum((k-i+1)//D for i in range(1,k+1) if i%p)
      H=sum(cdiv(k-i+1,D) for i in range(1,k+1) if i%p)
      if not 24*L<=pred[2]<=24*H:continue
      stats['interval']+=1
      for J in range(1 if is3 else 0,D,3 if is3 else 1):
       stats['targets']+=1
       if all(24*raw(k,p,D,J,l)==pred[l%3] for l in sorted(range(2,D),key=lambda l:(l not in (2,D-1,(D+1)//2),l))):
        survivors.append((p,r,g,h,D,J,pred))
  print('p',p,dict(stats),'survivors',len(survivors),flush=True)
 print('B-fiber survivors',dict(stats),survivors)
 final=[]
 for p,r,g,h,D,J,pred in survivors:
  k=4*p+r
  q=next((x for x in range(5,h//D+1,2) if prime(x) and (h//D)%x==0),None)
  if q is None:
   final.append((p,r,g,h,D,J,pred));continue
  upper=sum(cdiv(k-i+1,D) for i in range(q,k+1,q) if i%p)
  print('outside-coset',p,r,h,D,q,pred[2]//24,upper)
  if pred[2]<=24*upper:final.append((p,r,g,h,D,J,pred))
 if limit==127:
  assert stats==Counter(scalar=5343,D=6194,interval=23,targets=337)
  assert len(survivors)==1
 assert not final, final
 print('FINAL',final)
if __name__=='__main__':
 import sys
 main(int(sys.argv[1]) if len(sys.argv)>1 else 127)
