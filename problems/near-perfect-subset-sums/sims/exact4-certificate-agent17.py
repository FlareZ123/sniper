"""Exact-four certificate; run alongside exact_sum_sieve_agent17.py."""
from exact_sum_sieve_agent17 import *
from fractions import Fraction as F

def main():
 r=4;x=17;L=F(12,5);K=F(5,2)
 a,b=F(1),L
 for j in range(1,r):a,b=b,L*b-j*a;assert b>0
 assert L*L*(1+F(3,x*x))<=K*K
 assert all(basic_major(r,x*x+3,x,d,K*x)<2*x**r for d in range(3,2*r+2))
 left=[]
 for m in range(8,x*x+3):
  N=comb(m,r);rr=roots(m,r) if N%2==0 else [0]
  if not rr or local_reject(r,m,N,max(rr)):continue
  f=factors(N);U,ds=bound(m,r,N,rr,f)
  if possible(m,N,f,U,ds):left.append(m)
 assert left==[8,12,13,14,15,17,21,22,23,30,31,36,37,39,44,45,52,53,54],left
 print('survivors:',left,flush=True)
 for m in [13,17,23,31,37,53]:
  assert not zeros(m,m,r) and comb(m,r)%m==0
  assert collide([1]*m,r)
 for m,p,cnt in [(8,7,2),(12,11,1),(14,7,1),(15,13,2),(21,19,2),(22,11,1),(30,29,1),(36,17,3),(39,37,2),(44,43,1),(45,43,2),(54,53,1)]:
  _,_,good=quotient(m,p,r);pats=sorted({canonical(n) for n in good})
  assert len(pats)==cnt,(m,p,pats)
  for n in pats:
   if m==8 and max(n)==5:
    assert comb(5,2)==comb(8,4)//7
   else:assert collide(list(n),r),(m,p,n)
  print('excluded',m,'via quotient',p,flush=True)
 m=52;N=comb(m,r);assert gcd(N,6)==1
 S2=N*m-m*m;L=N*(2*m*m-m)-m**4
 Q0=10**6;u=isqrt(S2*Q0*Q0//L)+1;v=isqrt((N-1)*S2)+1
 assert L>0 and 6*u*L+11*S2*Q0+6*v*Q0<Q0*L
 print('all exact-four cases excluded')
if __name__=='__main__':main()
