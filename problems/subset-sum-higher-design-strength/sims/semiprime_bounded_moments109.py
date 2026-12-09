from fractions import Fraction as F
from math import gcd

MAX_M=29
LIMIT=10000
H=[[F(0)]*(4*MAX_M+1) for _ in range(5)]
for j in range(1,5):
 for n in range(1,4*MAX_M+1):
  H[j][n]=H[j][n-1]+F(1,n**j)

def moment_data(m,a,high):
 r=-1-a if high else a
 t=r+1
 e=F(t*(2*m-r),m*(m+1))
 if not e:return None
 S=[None]+[H[j][m]/e**j-((-1)**(j+1)*H[j][a] if high else H[j][a]) for j in range(1,5)]
 # S0 = m-r as a FIELD quantity even at high residue.
 S[0]=m-r
 D=[F(0)]+[t*S[j]-S[j-1] for j in range(1,5)]
 return r,t,e,D

def moments(A,t,D):
 d0,d1,d2,d3,d4=D
 return (A*d1,
  A*A*d2+((t*t-1)*d2-2*t*d1+d0)/3,
  A**3*d3+A*((t*t-1)*d3-2*t*d2+d1),
  A**4*d4+2*A*A*((t*t-1)*d4-2*t*d3+d2)+((3*t**4-10*t*t+7)*d4+(-12*t**3+20*t)*d3+(18*t*t-10)*d2-12*t*d1+3*d0)/15)

def prime_factors(n):
 p=2
 while p*p<=n:
  if n%p==0:
   yield p
   while n%p==0:n//=p
  p=3 if p==2 else p+2
 if n>1:yield n

def main():
 sizes0=profiles=zeros=maxg=maxprime=0
 for m in range(1,MAX_M+1):
  for high in (False,True):
   for a in range(4*m+1):
    info=moment_data(m,a,high)
    if info is None:
     sizes0+=1;continue
    r,t,e,D=info
    Amax=m if high else min(m,a)
    for A in range(-Amax,Amax+1):
     if (A-a)%2:continue
     profiles+=1
     g=0
     for x in moments(A,t,D):g=gcd(g,x.numerator)
     if not g:
      assert not high and e==1 and a in (m-1,m)
      zeros+=1;continue
     maxg=max(maxg,g)
     for p in prime_factors(g):
      assert p<=LIMIT
      maxprime=max(maxprime,p)
 result=(sizes0,profiles,zeros,maxg,maxprime)
 print('zero-e sizes, profiles, rational-zero profiles, max gcd, max prime:',result)
 assert result==(58,65910,899,49361,3797)
 print('PASS: no d>10000; rational-zero profiles force e=1')
if __name__=='__main__':main()
