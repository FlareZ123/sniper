from math import factorial as fac, comb
from fractions import Fraction as F
from collections import Counter

def coefmax(C):
 return max(F(max(0,2*R+C)*(max(0,2*R+C)+1),2*2**R) for R in range(max(6,7-C)))

def caps(k,z):
 if z>k:return 0
 if z==k:return fac(k)
 m=k-z
 A=fac(z)*fac(m)*2**m
 if m>z:
  A=min(A,max(2*z*fac(k-1),fac(z)*fac(m+1)))
 return min(A,fac(k))

def scalar(h,a,u,L,R,A,K,aug):
 t=h+2-a-u
 C=2*(a+u)-2-L-aug
 D=1 if aug else fac(a+1)//(L+1)
 Efac=F((u+2)*(u+1)*fac(h-u),D*2**R)
 le=2*R-A
 zlo=max(1,t-2-(A-aug))
 best=F(0);witness=None
 for J in range(min(le,K)+1):
  d=0
  # A suffix removes all subsequent runs and at most one partial run.
  # Its matching loss is at most ceil(s/2), so w2 <= 1.
  # Relax size>=2 for all clusters; use true number of available doubled labels separately below.
  Etotal=Efac*(comb(K+J,2)-J+K+d)
  if Etotal<=fac(h):continue
  # no possible terminal positive group or terminal cluster with given even-run type and promotion bit
  for term in (None,0,1):
   if term is not None and (term>J or 1-term>K-J):continue
   for dt in ((0,) if term is None else range(2)):
    if term is not None and (dt>term or dt>d or d-dt>J-term):continue
    # list counts by weight, terminal flag; w2 uses 1 or 2 (all clusters relaxed to length>=2)
    if term is None:
     W0=Counter({1:comb(K-J,2),2:(K-J)*J,4:comb(J,2)})
     W0[1]+=K-d;W0[2]+=d;W1=Counter()
    else:
     n0=K-J-(term==0);n1=J-(term==1)
     W0=Counter({1:comb(n0,2),2:n0*n1,4:comb(n1,2)})
     W0[1]+=K-1-(d-dt);W0[2]+=d-dt
     W1=Counter();W1[2**term]+=n0;W1[2**(term+1)]+=n1;W1[1+dt]+=1
    for z in range(zlo,h+1):
     v0=caps(h-1,z);v1=caps(h,z)
     b0=sum(n*min(Efac*w,v0) for w,n in W0.items())
     b1=sum(n*min(Efac*w,v1) for w,n in W1.items())
     if z==h-1:b0=min(b0,fac(h-1)) # m=0 joint union
     if z==h:b1=min(b1,fac(h))
     if b0+b1>best:best=b0+b1;witness=(J,d,term,dt,z,W0,W1)
 return best,witness

def check_arithmetic():
 # Finite scalar premises of the infinite envelopes.
 for r in range(1,6):
  for a in range(r):
   u=r-a
   assert (u+2)*(u+1)*(a+1)*coefmax(2*r)<=132*fac(r)
 for r in range(1,8):
  for a in range(r):
   u=r-a
   for L in range(a+1):
    aug=int(a==1 and L==1)
    D=1 if aug else fac(a+1)//(L+1)
    C=2*r-2-L-aug
    assert (u+2)*(u+1)*coefmax(C)*fac(34-u)<=D*fac(34)
 for L in range(5):
  assert 2*coefmax(6-L)<=fac(5)//(L+1)
 assert 2*coefmax(6)<=7*fac(3)
 assert (6+2)**3*6*13<=132*fac(6)
 assert (8+2)**3*8*15<=12*fac(8)
 for k in (33,34):
  m=k//2
  assert 2**m*k<=2*comb(k,m)
 for k in (34,35):
  m=k//2
  assert 2**m*k*(k-1)<=8*comb(k,m)
 for a in range(4):
  for L in range(a+1):
   aug=int(a==1 and L==1)
   D=1 if aug else fac(a+1)//(L+1)
   C=2*a-2-L-aug
   for R in range(20):
    S=max(0,2*R+C)
    if S*(S+1)>D*2**R:assert R<=7 and S<=12
   assert 2*20+C>=5 and (40+C)*(41+C)<=D*2**20
 print('PASS analytic base arithmetic',flush=True)

if __name__=='__main__':
 import sys
 check_arithmetic()
 bad=[];cnt=0;pre=0
 for h in range(12,int(sys.argv[1])+1 if len(sys.argv)>1 else 34):
  for a in range(h):
   for u in range(h-a):
    t=h+2-a-u
    if t<3:continue
    for L in range(a+1):
     aug=int(a==1 and L==1)
     D=1 if aug else fac(a+1)//(L+1)
     C=2*(a+u)-2-L-aug
     if (u+2)*(u+1)*coefmax(C)*fac(h-u)<=D*fac(h):pre+=1;continue
     for R in range((t+aug)//2+1):
      S=max(0,2*R+C)
      if (u+2)*(u+1)*S*(S+1)*fac(h-u)<=2*D*2**R*fac(h):continue
      for A in range(max(R,aug),min(2*R,t+aug-1)+1):
       for K in range(2,min(t,(2*h-t)//2+1,A+C,t+aug-A)+1):
        if K==0:continue
        cnt+=1;bound,w=scalar(h,a,u,L,R,A,K,aug)
        if bound>fac(h):bad.append((h,a,u,L,R,A,K,bound/fac(h),w))
  print('h',h,'total tested',cnt,'bad',len(bad),'pre',pre,flush=True)
 print('BAD',len(bad))
 for b in bad[:200]:print(b)
