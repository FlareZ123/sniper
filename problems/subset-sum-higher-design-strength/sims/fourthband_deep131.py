from math import gcd,isqrt
from fractions import Fraction as F

def prime(n): return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def small_factor(n):
 return next((d for d in range(2,n+1) if n%d==0),n)
def factor_ok(D,p):
 n=D
 for d in range(2,p):
  while n%d==0:n//=d
 return n==1

def rows(k,p,D,J,l):
 for s in range(1,k//p+1):
  for j in range((J-l*s*p)%D,k-s*p+1,D):yield s,j

def singular_ok(k,p,D,J,l,Ts):
 R=list(rows(k,p,D,J,l)); inv={s:pow(s,-1,p) for s,j in R}
 if len(R)<p-1:
  # constant off zero would force all rows to land at y=0
  vals={j%p for s,j in R}
  if len(vals)>1:return []
  return [T for T in Ts if not vals or T in vals]
 out=[]
 for T in Ts:
  ys=[0]*p
  for s,j in R:ys[(T-j)*inv[s]%p]+=1
  if len(set(ys[1:]))==1:out.append(T)
 return out

def nonzero_projected():
 tested=0; survivors=[]
 for p in (i for i in range(5,43) if prime(i)):
  for r in range(1,p+1):
   k=4*p+r
   for D in range(3,k+1,2):
    if not factor_ok(D,p) or (D%3==0 and k%3!=2):continue
    for J in range(D):
     if D%3==0 and J%3!=1:continue
     tested+=1
     ok=True
     for l in range(2,D):
      for a in range(1,p):
       v=sum((k-i-(J-l*i)%D)//D+1 for i in range(a,k+1,p) if k-i>=(J-l*i)%D)
       if v%p:ok=False;break
      if not ok:break
     if ok:survivors.append((p,r,D,J))
 assert tested==310602 and not survivors
 print('projected',tested,'survivors',survivors)

def deep_singular():
 tested=0; profiles=0; survivors=[]; counts={}
 for p in (i for i in range(5,73) if prime(i)):
  for r in range(1,p+1):
   k=4*p+r
   for D in range(3,k+1,2):
    if not factor_ok(D,p) or (D%3==0 and k%3!=2):continue
    if p>=7 and 10*p+5+5*D < (p-1)*D:continue
    for J in range(D):
     if D%3==0 and J%3!=1:continue
     profiles+=1;tested+=p
     Ts=list(range(p))
     for l in range(D):
      Ts=singular_ok(k,p,D,J,l,Ts)
      if not Ts:break
     for T in Ts:survivors.append((p,r,D,J,T))
     counts[p]=counts.get(p,0)+p
 assert (profiles,tested)==(16165,745515) and not survivors
 print('deep singular',profiles,tested,'survivors',survivors,'per prime',counts)

def zero_complement():
 tested=0; mass=0; sing=0; survivors=[]
 for p in (i for i in range(7,73) if prime(i)):
  for q in (i for i in range(5,p) if prime(i)):
   for r in range(1,p-2):
    k=4*p+r; M=k//q
    S=M*(k+1)-q*M*(M+1)//2
    for T in range(p):
     tested+=1
     if S%p:continue
     mass+=1
     vals=[sum((T-s*y)%p<=r for s in range(1,5)) for y in range(1,p)]
     if len(set(vals))>1:continue
     sing+=1
     U=[sum((k-i-(T-i*x)%p)//p+1 for i in range(q,k+1,q) if k-i>=(T-i*x)%p) for x in range(p)]
     if len(set(U))==1:survivors.append((p,q,r,T))
     else:print('raw excludes',p,q,r,T,U)
 assert (tested,mass,sing)==(373146,6656,0) and not survivors
 print('zero',tested,mass,sing,'survivors',survivors)

def det_certificate():
 for D in (5,7):
  for delta in (-2,-1,0):
   exceptions=[]
   for P in range(1,D):
    for J in range(D):
     A=[];B=[]
     for l in range(D):
      av=bv=F(0)
      for s in range(1,5):
       z=(J-l*s*P)%D
       n=F(D+delta-z-((5-s)*P+delta-z)%D,D)
       av+=n/s;bv+=n*(z+D*(n-1)/2)/s
      A.append(av);B.append(bv)
     if delta==-2: vals=[-a-b for a,b in zip(A,B)]
     elif delta==0: vals=B
     else:
      vals=[a*b1-a1*b for a,b in zip(A,B) for a1,b1 in zip(A,B)]
      if not any(A):vals+=B
     g=0
     for v in vals:g=gcd(g,abs(v.numerator))
     assert g in (1,5),(D,delta,P,J,g)
     if g!=1:exceptions.append((P,J,g))
   print('determinants',D,delta,exceptions)

def margins():
 for p in (7,*range(11,18)):
  u=(p-1)//7
  a=14*4**(p-1-u); b=5*p*(5*p+1)**2*(u+1)
  assert a>b
  print('Fourier margin',p,a,b)

if __name__=='__main__':
 nonzero_projected();deep_singular();zero_complement();det_certificate();margins()
