from array import array
from math import gcd

def mod(a,b,n):return (pow(a,-1,b)*n)%b

def residues(m,n):
 A,B,C,D=m-2,m-1,m,m+1;N=n-n%2; eps=1 if n%2==0 else -1
 a=mod(3,A,n)+mod(3,A,n-1)-N%A
 b=n%B+(n-1)%B-mod(2,B,n)-mod(2,B,n-1)
 c=(-n)%C+(-(n-1))%C-(-N)%C
 d=mod(-3,D,n)+mod(-3,D,n-1)-mod(-2,D,n)-mod(-2,D,n-1)
 assert 1<=a<A and 1<=c<C and abs(2*b)<=B-1 and abs(2*d)<=D-1,(m,n,a,b,c,d)
 denom=A*B*C*D
 numer=2*n-1+eps*B*D-denom+a*(denom//A)+b*(denom//B)+c*(denom//C)+d*(denom//D)
 assert numer%denom==0
 return numer//denom

def direct(m):
 A,B,C,D=m-2,m-1,m,m+1;N=(m-1)*(3*m*m-2*m-4)//2;s=N-A-C
 assert residues(m,N)==2
 assert 4*s+1==6*m**3-10*m*m-12*m+17
 arr=array('q',[0])*(s+1);arr[0]=1
 for k in (A,B,C,D):
  for i in range(k,s+1):arr[i]+=arr[i-k]
 for i in range(s+1):
  v=arr[i]-(arr[i-1] if i>=1 else 0)-(arr[i-2] if i>=2 else 0)+(arr[i-3] if i>=3 else 0)
  assert v>=-1 and (v<=1 if i<s else v==2),(m,i,v)
  if i%103==0 or i==s:assert v==residues(m,i+A+C)
 return s+1

if __name__=='__main__':
 total=0; cases=0
 for m in range(6,100,2):
  if m%3==2:continue
  total+=direct(m);cases+=1
 print('exact DP cases',cases,'positions',total)
 # test local bounds individually on complete modulus ranges, not the combined period
 count=0
 for m in range(6,2002,2):
  if m%3==2:continue
  A,B,C,D=m-2,m-1,m,m+1
  # all possible local residues, both parities for A; others use periods
  u=pow(3,-1,A)
  for x in range(0,A,2):
   assert 1<=x+(x-u)%A-(3*x)%A<=A-1
   assert 1<=x+(x+u)%A-(3*x)%A<=A-1
   count+=2
  N=(m-1)*(3*m*m-2*m-4)//2
  assert N%2==0 and N%A==N%C==2 and N%B==0 and N%D==D-1
  assert residues(m,N)==2
 print('local A residue inequalities',count)
