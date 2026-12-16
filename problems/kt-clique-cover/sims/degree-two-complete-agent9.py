from math import comb,prod
from fractions import Fraction as F
from collections import Counter

def p(n,t):return prod((n+j)//t for j in range(t))

def iroot(x,e):
 a=0;b=1<<((x.bit_length()+e-1)//e)
 while b-a>1:
  m=(a+b)//2
  if m**e<=x:a=m
  else:b=m
 return a

def alt(I,p,Q):
 N=4*Q//5
 x=N*p; term=F(1); S=F(1)
 for i in range(1,33):
  term*=x/i; S+=term
  if (Q-N)*S>I:return True
 return False

def count_ind(n,r,q,t):
 return sum(comb(r,j)*3**j*comb(q,k)*2**k*comb(n-3*r-2*q,t-j-k)
            for j in range(min(r,t)+1) for k in range(min(q,t-j)+1)
            if 0<=t-j-k<=n-3*r-2*q)

def main():
 C=Counter();left=[];fin=[]
 for t in range(5,16):
  for n in range(4*t+1,8*t):
   Q=p(n,t)
   if alt(comb(n,t),F(1,3**t),Q):C['generic']+=1;continue
   fin.append((n,t))
   for r in range(n//3+1):
    for q in range((n-3*r)//2+1):
     m=n-3*r-2*q;M=3**r*2**q*iroot(5**m,5)
     if M<Q*max(1,q+r-t+1):C['count/mod']+=1;continue
     I=count_ind(n,r,q,t)
     if alt(I,F(1,3**t),Q):C['alter']+=1;continue
     left.append((n,t,r,q,m))
 assert not left,left
 assert fin==[(21,5)]
 assert C==Counter({'generic':428,'count/mod':42,'alter':6})
 assert 4**16>5*16*3**16
 assert 8**5>9*5*3**5
 print(C,'residual n,t:',fin,'PASS')

if __name__=='__main__':main()
