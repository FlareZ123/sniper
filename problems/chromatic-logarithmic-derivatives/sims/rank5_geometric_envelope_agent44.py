# Verify for all 0<=n<=49 and t>=0 that E[J]+Var(J)-(n+1)<185
# under truncated geometric law on 0,...,n, weights t^j.
from math import comb
from fractions import Fraction

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def bernstein_positive(poly):
 # t=v/(1-v); homogenization gives binomial-normalized Bernstein coeffs.
 n=len(poly)-1
 b=[Fraction(x,comb(n,i)) for i,x in enumerate(poly)]
 stack=[(b,0)];m=0;nodes=0
 while stack:
  a,d=stack.pop();nodes+=1;m=max(m,d)
  if min(a)>0:continue
  assert a[0]>0 and a[-1]>0 and d<20
  x=a;L=[x[0]];R=[x[-1]]
  while len(x)>1:
   x=[(u+v)/2 for u,v in zip(x,x[1:])];L.append(x[0]);R.append(x[-1])
  stack.extend([(L,d+1),(R[::-1],d+1)])
 return nodes,m

if __name__=='__main__':
 N=0;D=0
 for n in range(50):
  h=[1]*(n+1);j=list(range(n+1));j2=[k*k+k for k in j]
  a=mul(h,h);b=mul(j,j);c=mul(j2,h)
  p=[(185+n+1)*x+y-z for x,y,z in zip(a,b,c)]
  m,d=bernstein_positive(p);N+=m;D=max(D,d)
 print('geometric envelope verified',N,'nodes, max depth',D)
