"""Exact polynomial arithmetic for the radius-three local-minimum greedy bound."""
from fractions import Fraction as F

def add(a,b):
 return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def neg(a):return [-x for x in a]
def mul(a,b):
 out=[F(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):out[i+j]+=x*y
 return out
def inte(a):return [F(0)]+[v/(i+1) for i,v in enumerate(a)]
def qnext(a):return add([F(1)],neg(inte(mul(a,a))))
q0=[F(1),F(-1)];M=qnext(q0);m=qnext(M);mu=qnext(m)
sec=add(mul(mul(m,m),m),mul(add(add(mul(M,M),mul(M,m)),mul(m,m)),add(mu,neg(m))))
bound=sum(inte(sec));print('M',M);print('m',m);print('mu',mu);print('Bound',bound,float(bound),'FIDOM',1/bound,float(1/bound));assert bound<F(5,13)<F(2,5)
