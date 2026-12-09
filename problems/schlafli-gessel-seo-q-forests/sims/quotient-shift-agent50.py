from math import comb
from fractions import Fraction as F

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def D(n):
 a=[1]
 for h in range(1,n+1):a=mul(a,[1]*(2*h))
 return a

def qtor(a,k):return [sum(c*comb(i,j) for i,c in enumerate(a) if i>=j) for j in range(k+1)]

def taylor(n,A,K):
 d=qtor(D(n),K);b=[]
 for h in range(K+1):b.append((comb(A,h)-sum(d[j]*b[h-j] for j in range(1,h+1)))/F(d[0]))
 return b

def check():
 count=0
 for n in range(1,21):
  for a in range(3*n*n+n,3*n*n+n+4):
   t=taylor(n,a,max(0,n-2))
   assert all(v>=0 for v in t)
   assert all(i*t[i]>=n*n*t[i-1] for i in range(1,len(t)))
   count+=len(t)
 print('Exact low Taylor and ratio inequalities:',count)
 count=0
 for n in range(1,9):
  d=D(n);degree=len(d)-1
  for L in range(30):
   a=[1]
   for j in range(1,L+1):a.append(-sum(d[i]*a[j-i] for i in range(1,min(j,degree)+1)))
   p=a[::-1]; t=qtor(p,L)
   assert all(t[h]>=0 for h in range(n-1,L+1))
   count+=max(0,L-n+2)
 print('Exact high Taylor inequalities:',count)
if __name__=='__main__':check()
