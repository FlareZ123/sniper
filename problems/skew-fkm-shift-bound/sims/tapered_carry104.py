from itertools import product
from math import comb
from fractions import Fraction
from random import Random

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b): c[i+j]+=x*y
 return c

def word(A,S):
 p=[1]
 for r in S:p=mul(p,[A-r,r])
 return p

def endpoint(A,c):
 # c_b in x^(D-b)(x+s)^b
 D=len(c)-1
 return [sum(c[b]*A**(D-b)*comb(b,j)*(A-1)**(b-j) for b in range(j,D+1)) for j in range(D+1)]

def carry(A,c):
 D=len(c)-1
 rows=[[0]*(D-b+1) for b in range(D+1)]
 for b,v in enumerate(c):rows[b][0]=v
 charges=[0]*(D+1)
 for b in range(D,0,-1):
  for j,n in enumerate(rows[b]):
   q,r=divmod(n,A)
   rows[b-1][j]+=(A-1)*q+max(r-1,0)
   rows[b-1][j+1]+=q
   if r:
    p=mul([comb(b-1,k)*(A-1)**(b-1-k) for k in range(b)], [A-r,r])
    for k,v in enumerate(p):charges[j+k]+=A**(D-b)*v
 E=endpoint(A,c)
 assert all(E[j]==charges[j]+rows[0][j]*A**D for j in range(D+1))
 for j in range(D+1): assert 0<=charges[j]<(2*(D-j)+1)*A**D
 return rows[0],charges

def check_words():
 count=coords=0
 for A in range(2,7):
  for D in range(1,8):
   if (A+1)**D>300000:break
   minima=[None]*(D+1)
   for S in product(range(A+1),repeat=D):
    E=word(A,S);count+=1
    for j,e in enumerate(E):
     if not e:continue
     t=A**min(j,D-j);coords+=1
     assert e>=t
     minima[j]=e if minima[j] is None else min(minima[j],e)
     if A>=3 and D>=3 and 0<j<D and e<2*t:
      assert e==t
      expected=[]
      if j<=D-j:expected.append([A-1]*(D-j)+[A]*j)
      if j>=D-j:expected.append([0]*(D-j)+[1]*j)
      assert sorted(S) in expected,(A,D,j,S,e,expected)
   assert minima==[A**min(j,D-j) for j in range(D+1)]
 print('word profiles',count,'positive coordinate checks',coords)

def check_carry():
 rng=Random(104);cnt=checks=0
 for A in [2,3,4,5,8,17,101,1009]:
  for D in range(0,31):
   for _ in range(10):
    c=[rng.randint(-10**12,10**12) for _ in range(D+1)]
    h,C=carry(A,c);E=endpoint(A,c)
    extra=[max(0,2*(D-j)-E[j]//A**D) for j in range(D+1)]
    c2=c[:]
    for j,u in enumerate(extra):
     for b in range(j+1):c2[b]+=u*comb(j,b)*A**b*(1-A)**(j-b)
    h2,C2=carry(A,c2)
    assert C==C2 and all(v>=0 for v in h2)
    cnt+=1;checks+=D+1
 print('signed tapered carries',cnt,'coefficient identities',checks)

def check_telescope():
 cnt=0
 for A in range(2,20):
  q=Fraction(A-1,A);p=1-q
  for n in range(1,30):
   for h in range(n+1):
    lhs=q*sum((Fraction(comb(i,h))*q**h*p**(i-h) for i in range(h,n)),Fraction(0))
    rhs=sum((Fraction(comb(n,i))*q**i*p**(n-i) for i in range(h+1,n+1)),Fraction(0))
    assert lhs==rhs<1;cnt+=1
 print('finite tail telescope',cnt)

if __name__=='__main__':
 check_words();check_carry();check_telescope();print('PASS')
