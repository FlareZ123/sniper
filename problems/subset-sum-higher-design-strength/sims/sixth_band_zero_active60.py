from math import comb,isqrt,factorial
from collections import Counter
from functools import lru_cache

P_MAX=130

def prime_factors(n):
 out=[];d=2
 while d*d<=n:
  if n%d==0:
   out.append(d)
   while n%d==0:n//=d
  d+=1 if d==2 else 2
 if n>1:out.append(n)
 return out

def valuation(n,q):
 t=1
 while n%q==0:t*=q;n//=q
 return t

def divisors(n):
 out=[]
 for i in range(1,isqrt(n)+1):
  if n%i==0:
   out.append(i)
   if i*i!=n:out.append(n//i)
 return sorted(out)

def Bvals(p,r):
 C=r*(r+1)//2-(1 if r==p else 0)
 return [C+(p-1)*(p*j*j+2*j*(r+1))//2 for j in range(7)]

def cdiv(a,b):return (a+b-1)//b

def root4ceil(a):
 x=isqrt(isqrt(a))
 return x+(x**4<a)

def upper(p,r,B):
 C=B[0]
 return max(64,6+cdiv(6*B[1],C),4+root4ceil(cdiv(1440*B[6]+960*B[3],C)))

def F720(m,B):
 out=0;z=1
 for s in range(1,7):
  if s>1:z*=m-(s-1)
  out+=(-1)**(s+1)*(720//factorial(s))*z*B[6-s]
 return out

@lru_cache(None)
def raw(p,z,D,J,l=2):
 ans=0
 for i in range(1,z+1):
  if i%p==0:continue
  j=(J-l*i)%D
  if j<=z-i:ans+=1+(z-i-j)//D
 return ans

def fifth_aligned(p,k,n):
 if n%3:return True
 M=n//5;L,u=divmod(k,5)
 A,B,D=comb(M-3,L),comb(M-3,L-1),comb(M-3,L-2)
 scalar=[14*B-6*D,A-16*B+3*D,-3*A+16*B-D,6*A-14*B,-10*A+10*B][u]
 assert scalar!=0
 U=comb(M//3,L//3)
 J=(5*M+k)*k*U
 return min(2*abs(scalar),B)>2*J

@lru_cache(None)
def largest(n):return max(prime_factors(n),default=1)

def fifth_modes(p,k,n,h,B):
 if h%5:return [(0,0,0,True)]
 aligned=fifth_aligned(p,k,n)
 if aligned:
  if k%5!=4:return []
  return [(5,1,2,True)]
 out=[];f=5
 while h%f==0:
  out.append((f,0,0,False))
  out.extend((f,1,J,False) for J in range(5))
  out.append((f,2,0,False))
  f*=5
 return out

def bounds(p,k,D):
 lo=hi=0
 for i in range(1,k+1):
  if i%p==0:continue
  z=k-i+1;lo+=z//D;hi+=cdiv(z,D)
 return lo,hi

def run(P_MAX=P_MAX):
 cnt=Counter();outside=[];inside=[]
 for p in range(7,P_MAX+1):
  if largest(p)!=p:continue
  prev=cnt.copy()
  for r in range(1,p+1):
   k=6*p+r;B=Bvals(p,r);mmax=upper(p,r,B)
   for g in (1,p):
    for h in range(3,mmax//g+1,2):
     m=g*h;n=p*m
     if 2*k>n-3 or largest(h)>=p:continue
     if h%3==0 and r%3!=2:continue
     cnt['group_size']+=1
     f0=F720(m,B)
     e31=3*raw(p,3*p+r,3,1)-B[3] if h%3==0 else 0
     e32=3*raw(p,r,3,1)-B[0] if h%3==0 else 0
     base=f0+240*e31-40*(m-3)*e32
     if h%5:
      if not 0<=g*base<=720*B[6]:continue
     else:
      if g*(base+144*h*B[1])<0 or g*(base-144*B[1])>720*B[6]:continue
     cnt['pre_scalar']+=1
     for f,mode,J5,aligned in fifth_modes(p,k,n,h,B):
      if f==0:e5=0
      elif mode==0:e5=(f-1)*B[1]
      elif mode==1:e5=f*raw(p,p+r,5,J5)-B[1]
      else:e5=-B[1]
      S=g*(base+144*e5)
      if S%720 or not 0<=S<=720*B[6]:continue
      S//=720;cnt['scalar']+=1
      if mode==2:
       if S==0:outside.append((p,r,g,h,f))
       continue
      for D in divisors(h):
       if D<3:continue
       if h%3==0 and D%valuation(h,3):continue
       if f and aligned and D%valuation(h,5):continue
       if f and mode==1 and D%5:continue
       cnt['direction']+=1
       lo,hi=bounds(p,k,D)
       if not lo<=S<=hi:continue
       cnt['interval']+=1
       for J in range(D):
        if D%3==0 and J%3!=1:continue
        if f and mode==1 and J%5!=J5:continue
        cnt['target']+=1
        if raw(p,k,D,J)!=S:continue
        ok=True
        for l in range(3,D):
         e31=3*raw(p,3*p+r,3,1,l)-B[3] if h%3==0 else 0
         e32=3*raw(p,r,3,1,l)-B[0] if h%3==0 else 0
         e5=(f-1)*B[1] if f and mode==0 else (f*raw(p,p+r,5,J5,l)-B[1] if f and mode==1 else 0)
         num=g*(f0+240*e31-40*(m-3)*e32+144*e5)
         if 720*raw(p,k,D,J,l)!=num:ok=False;break
        if ok:inside.append((p,r,g,h,f,mode,J5,D,J,S))
  print(p,dict(cnt-prev),'inside',inside[-5:],'outside',outside[-5:],flush=True)
 print('TOTAL',cnt,'inside',inside,'outside',outside)
 return cnt,inside,outside

if __name__=='__main__':
 import sys
 M=int(sys.argv[1]) if len(sys.argv)>1 else P_MAX
 cnt,inside,outside=run(M)
 if M==P_MAX:
  assert not inside and not outside
  assert cnt==Counter(group_size=117306,pre_scalar=1361,scalar=1169,direction=1185,interval=2,target=34)
