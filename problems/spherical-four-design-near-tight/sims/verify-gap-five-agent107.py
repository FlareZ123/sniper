"""Exact finite certificate for d >= 5*c*c, 4<=c<=15, d<20*c*c.
No external packages or floating-point arithmetic. The two infinite ranges
are proved in ../im-results/five-square-defect-gap-agent107.md.
"""
from fractions import Fraction as F
from math import gcd,isqrt

D=10**14
L=10**10
K=12

def require(c,msg):
 if not c:raise RuntimeError(msg)

def ceil_div(a,b):return -((-a)//b)

def sqrt_interval(x):
 a=isqrt(x.numerator*D*D//x.denominator)
 lo,hi=F(a,D),F(a+1,D)
 require(lo*lo<=x<hi*hi,'sqrt')
 return lo,hi

def unit_log_upper(x):
 """Integer upper bound for L*log(x), 1<=x<=2."""
 require(1<=x<=2,'unit interval')
 z=(x-1)/(x+1)
 p=ceil_div(z.numerator*L,z.denominator)
 r=ceil_div(p*p,L)
 total=0
 for j in range(K):
  total+=ceil_div(2*p,2*j+1)
  p=ceil_div(p*r,L)
 require(r<L,'positive tail denominator')
 return total+ceil_div(2*p*L,(2*K+1)*(L-r))

U2=unit_log_upper(F(2))
log2partial=2*sum(F(1,3)**(2*j+1)/(2*j+1) for j in range(K))
L2=log2partial.numerator*L//log2partial.denominator
require(0<L2<=U2,'log 2 bounds')

def log_upper(x):
 """Integer upper bound for L*log(x), x>0."""
 require(x>0,'positive logarithm argument')
 k=x.numerator.bit_length()-x.denominator.bit_length()
 if k>=0:x/=1<<k
 else:x*=1<<(-k)
 while x<1:x*=2;k-=1
 while x>2:x/=2;k+=1
 return unit_log_upper(x)+k*(U2 if k>=0 else L2)

def setup(d,c):
 n=d*(d+3)//2+c;e=F(2*c*(d+2),d*(d+3));a2=F(d+3)/(1-e)
 require(0<e<1,'epsilon')
 lo,hi=sqrt_interval(a2)
 r=[d+1,(d+1)*c,(d+1)*(c*(c+1)//2-1)]
 r.append(n-sum(r))
 require(min(r)>0,'positive block size')
 mass=[F(1),e/(2*(1-e)),3*e*e/(8*(1-e)),5*e**3/(16*(1-e))]
 vals=[F(n,m)*hi*v for m,v in zip(r,mass)]
 return n,a2,lo,hi,r,vals

def certify(setup_,a,q):
 n,a2,lo,hi,r,vals=setup_
 if not (a>0 and q>0 and gcd(a,q)==1 and (q>1 or a*a>a2)):return False
 delta=max(abs(a-q*lo),abs(a-q*hi))
 up=sum(m*log_upper(delta+q*v) for m,v in zip(r,vals))
 lower=(n-1)*L2 if a%2 and q%2 else 0
 return up<lower

def floor_int(x):return x.numerator//x.denominator

def round_int(x):return floor_int(x+F(1,2))

def find_certificate(d,c):
 s=setup(d,c);n,a2,lo,hi,r,vals=s
 mid=(lo+hi)/2
 k=2*round_int((mid-1)/2)+1
 g=abs(mid-k)
 if g:
  q=max(3,2*round_int((2/g-1)/2)+1)
  a=q*k+2*(1 if mid>k else -1)
  if certify(s,a,q):return a,q,False
 # Deterministic bounded fallback, still checked by exact inequalities.
 for q in range(1,32):
  v=q*mid
  for a in range(max(1,floor_int(v)-1),floor_int(v)+3):
   if certify(s,a,q):return a,q,True
 raise RuntimeError(('no certificate',d,c))

def infinite_constants():
 # Large x>=20, c>=4.
 require(F(5)+F(11,320)<6*F(39,40),'eta upper, c>=4')
 require(F(4*320,323)>F(39,10),'eta lower')
 require(F(1,40)+F(33,3200)<F(81,1600),'alpha bound')
 require(F(41,40)*F(17,1)/F(78,5)+F(41,40)/320<F(6,5),'shift bound')
 require(F(40,39)<F(21,20) and F(20,13)<F(8,5) and F(100,39)<F(13,5),'Taylor tails')
 require(F(6,5)*F(51,100)<F(5,8),'block 0')
 require(F(6,5)*F(51,100)*F(21,20)<F(13,20),'block 1')
 require(F(6,5)*F(51,50)*F(8,5)<2,'block 2')
 require(F(8,3)**15>1280001 and F(8,3)**9>4161 and F(8,3)**4>41,'log bounds')
 require(F(2*15,320)+F(2*9,80)+F(5*4,4*20)+F(39,50)/(20-F(15,8))<F(5,8),'large x total')
 # c>=16, x>=5.
 require(F(17,4)+F(35,4*1280)<F(9,2)*F(39,40),'eta upper, c>=16')
 require(F(1,40)+F(39,10*1280)<F(81,1600),'alpha bound')
 require(F(41,40)*F(17,2)+F(41,40)/(5*35)<9,'shift bound')
 require(F(2,16**2)+F(2,16)+F(17,16)<F(6,5),'bulk size')
 require(F(9)*F(51,100)<5 and 9*F(51,100)*F(21,20)<5 and 9*F(51,50)*F(8,5)<15,'block constants')
 require(F(4,17*5*35)+F(117,5)/(16*(5-F(6,5)))<F(2,5),'bulk at G')
 require(F(1,4)+9*F(41,40)*F(13,5)*F(25,19)/12800<F(2,5),'bulk at 1/4')
 require(F(8,3)**18>40960001 and F(8,3)**11>32001 and F(8,3)**9>76**2,'small g logs')
 require(2*(F(3,7)+F(3,7)**3/3)>F(9,10),'log 5/2')
 require(F(2*18,1280)+F(2*11,80)+F(17,16*5)*F(9,2)-F(19,25)*F(9,10)<F(5,8),'small g total')
 require(F(2,16**2)+F(2,16)<F(3,20),'large g bulk size')
 require(9*F(41,40)*F(51,100)<5 and 9*F(41,40)*F(51,100)*F(21,20)<5,'large g blocks')
 require(9*F(41,40)*F(8,5)*F(100,97)<16,'large g bulk')
 require(F(8,3)**13>230401 and F(8,3)**6>181,'large g logs')
 require(F(2*13,1280)+F(2*6,80)+F(1,10)<F(5,8),'large g total')

def main():
 infinite_constants()
 count=0;fallback=[]
 for c in range(4,16):
  for d in range(5*c*c,20*c*c):
   a,q,fb=find_certificate(d,c);count+=1
   if fb:fallback.append((d,c,a,q))
  print('c=',c,'complete',flush=True)
 require(count==15*sum(c*c for c in range(4,16)),'finite coverage')
 print('PASS:',count,'exact rational determinant inequalities; fallback:',fallback)
 print('PASS: rational constants for both infinite ranges.')

if __name__=='__main__':main()
