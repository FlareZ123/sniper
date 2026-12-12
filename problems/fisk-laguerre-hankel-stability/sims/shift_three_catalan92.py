# Exact independent diagnostics for Agent 92's all-orders shift-three theorem.
from math import comb,factorial,gcd
from functools import reduce

def add(a,b,scale=1):
 c=list(a)+[0]*max(0,len(b)-len(a))
 for i,v in enumerate(b): c[i]+=scale*v
 while len(c)>1 and c[-1]==0:c.pop()
 return c

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  if v:
   for j,w in enumerate(b):c[i+j]+=v*w
 return c

def der(a):return [(i+1)*v for i,v in enumerate(a[1:])] or [0]
def scale(a,k):return [k*v for v in a]
def reflect(a):return [(-1)**j*v for j,v in enumerate(a)]
def det3(a,b,c,d,e,f,g,h,i):
 return add(add(mul(a,add(mul(e,i),mul(f,h),-1)),mul(b,add(mul(d,i),mul(f,g),-1)),-1),mul(c,add(mul(d,h),mul(e,g),-1)))

def routh(p):
 p=p[::-1]; L=(len(p)+1)//2
 a=p[::2]; b=p[1::2]; b += [0]*(L-len(b))
 sg=lambda z: 1 if z>0 else -1 if z<0 else 0
 signs=[sg(a[0]),sg(b[0])]
 for k in range(2,len(p)):
  assert b[0]!=0
  c=[sg(b[0])*(b[0]*a[j+1]-a[0]*b[j+1]) for j in range(L-1)]+[0]
  g=reduce(gcd,c);assert g>0
  c=[v//g for v in c]; signs.append(sg(c[0]));a,b=b,c
 return signs

for m in range(1,41):
 M=m+1;q=[comb(m,k)*factorial(2*m+1-k)//factorial(m+1) for k in range(m+1)]
 r=add(mul([M,1],q),[0]+der(q),-1);t=add(mul([-1,1],r),scale(q,M*M))
 S=mul(q,reflect(q));Sr=mul(r,reflect(r));assert add(Sr,scale(S,M*M),-1)==[0]*(2*M)+[(-1)**M]
 T=add(mul(der(q),reflect(q)),mul(q,der(reflect(q))),-1)
 p=[(-1)**(m-k)*S[2*(m-k)] for k in range(m+1)];Q=[];f=1
 for k in range(m+1):
  if k:f*=M*M-k*k
  Q.append(comb(2*k,k)//(k+1)*f)
 assert p==[(2*k+1)*v for k,v in enumerate(Q)]
 T += [0]*(2*m+1-len(T)); assert all(T[2*j]*(2*m+1-2*j)==(2*m-2*j)*S[2*j] for j in range(m+1))
 N=[(k+1)*v for k,v in enumerate(p)];K=add(scale(mul(Q,Q),M*M),Q[1:],-1)
 assert min(K)>0 and all(K[k+1]*N[k]>=K[k]*N[k+1] for k in range(m))
 W=det3(q,r,t,der(q),der(r),der(t),der(der(q)),der(der(r)),der(der(t)))
 assert len(W)==3*m+1 and W[-1]==2 and all(v%2==0 for v in W);W=[v//2 for v in W]
 if m<=25:
  assert all(v==1 for v in routh(W))
  mom=[[comb(m,k)*factorial(2*m-1+j-k) for k in range(m+1)] for j in range(5)]
  D=det3(mom[0],mom[1],mom[2],mom[1],mom[2],mom[3],mom[2],mom[3],mom[4])
  assert D==scale(W,D[-1]),m
 print('PASS',m,flush=True)
