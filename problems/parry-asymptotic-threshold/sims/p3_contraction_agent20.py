from fractions import Fraction as F

class I:
 def __init__(self,a,b=None):self.lo=F(a);self.hi=F(a if b is None else b);assert self.lo<=self.hi
 def __add__(self,o):
  if not isinstance(o,I):o=I(o)
  return I(self.lo+o.lo,self.hi+o.hi)
 __radd__=__add__
 def __neg__(self):return I(-self.hi,-self.lo)
 def __sub__(self,o):return self+-o
 def __mul__(self,o):
  if not isinstance(o,I):o=I(o)
  x=[self.lo*o.lo,self.lo*o.hi,self.hi*o.lo,self.hi*o.hi];return I(min(x),max(x))
 __rmul__=__mul__
 def absmax(self):return max(abs(self.lo),abs(self.hi))

def matmul(A,B):return [[sum((A[i][k]*B[k][j] for k in range(3)),I(0)) for j in range(3)] for i in range(3)]
def norm(A):return max(sum(x.absmax() for x in row) for row in A)
def poly(x):return x**4-3*x**3-x*x-2*x-2

def cert():
 lo,hi=F(34964,10000),F(34965,10000)
 assert poly(lo)<0<poly(hi)
 a=I(F(4964,10000),F(4965,10000))
 b=I(F(7355,10000),F(7357,10000))
 c=I(F(5720,10000),F(5721,10000))
 assert a.lo<=lo-3<=hi-3<=a.hi
 assert b.lo<=2/hi+2/hi**2<=2/lo+2/lo**2<=b.hi
 assert c.lo<=2/hi<=2/lo<=c.hi
 M=[[-a,-b,-c],[I(1),I(0),I(0)],[I(0),I(1),I(0)]]
 power=[[I(int(i==j)) for j in range(3)] for i in range(3)]
 bounds=[]
 for n in range(5):
  z=norm(power);bounds.append(z)
  if n<4:assert z<=2
  else:assert z<F(99,100)
  power=matmul(power,M)
 def V(x):return (x*x+2*x+3)/(x**3-1)
 v=I(V(hi),V(lo))
 e=[14*v-I(F(207,28)),4*v-I(F(15,7)),v-I(F(25,28))]
 assert max(x.absmax() for x in e)<F(3,8)
 print('PASS: beta bracket, coefficient box, ||M^r||_infinity<=2 (r<4), ||M^4||_infinity<99/100, ||state_2||<3/8')
 print('Exact norm upper bounds:')
 for i,x in enumerate(bounds):print(i,str(x),float(x))
 print('Exact initial-state norm upper:',max(x.absmax() for x in e))
 print('Consequence: V P_n-Q_n >25/28-3/4=1/7 for all n>=0')

if __name__=='__main__':cert()
