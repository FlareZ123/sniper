from lift69 import *
from fractions import Fraction

def mb(d,H):
 return sum(prod(gcd(e,x) for x in H) for e in divisors(d) if all(a==1 for p,a in factor(d//e)))
def cb2(m,s,H,three):
 E=lcm(*H);A={}
 for d in divisors(E):
  z=prod(gcd(d,x) for x in H);A[d]=z-sum(v for e,v in A.items() if d%e==0)
 F=1;J=Fraction(0)
 while F<=three:
  for d,t in A.items():
   v=F*d
   if v==1 or not t:continue
   M=m//v;B=1 if M==1 else C(M-2,s//v)
   J+=min(Fraction(2*F,3),Fraction(s+1,d))*mb(d,H)*B
  F*=3
 return J

if __name__=='__main__':
 cnt=0;bad=[];grp=[]
 for m,s in genlift():
  cnt+=1;three=1;h=m
  while h%3==0:three*=3;h//=3
  bs=[]
  for H in structures(h):
   if C(m-2,s)+C(m-2,s-1)<=27*cb2(m,s,H,three):bs.append(H);grp.append((m,s,three,H))
  if bs:bad.append((m,s))
 assert cnt==19335 and len(grp)==9
 print('count',cnt,'order fails',len(bad),'group fails',len(grp),'max m',max(x[0] for x in grp),'max s',max(x[1] for x in grp))
 print('bad groups',grp)
