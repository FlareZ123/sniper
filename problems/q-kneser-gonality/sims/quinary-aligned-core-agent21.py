"""Pure Python exact certificate of q=5,d=4 paired core."""
from collections import Counter
q=5;d=4;A=q**d;N=A-1
mod=(2,0,2,1) # T^4 + T^3 + 2*T^2 + 2
def vec(x):return [(x//q**i)%q for i in range(d)]
def enc(a):return sum((a[i]%q)*q**i for i in range(d))
def add(a,b):return enc([x+y for x,y in zip(vec(a),vec(b))])
def sub(a,b):return enc([x-y for x,y in zip(vec(a),vec(b))])
def mul(a,b):
 c=[0]*(2*d-1)
 for i,x in enumerate(vec(a)):
  for j,y in enumerate(vec(b)):c[i+j]+=x*y
 for k in range(2*d-2,d-1,-1):
  for i,t in enumerate(mod):c[k-d+i]-=c[k]*t
 return enc(c)
def power(a,n):
 r=1
 while n:
  if n&1:r=mul(r,a)
  a=mul(a,a);n//=2
 return r
def tr(a):
 s=0
 for j in range(d):s=add(s,power(a,q**j))
 assert s<q
 return s
u=q
x=1;seen=set()
for i in range(N):
 assert x and x not in seen;seen.add(x);x=mul(x,u)
assert x==1 and len(seen)==N
c1=5;c2=475;c3=133
th=sub(u,power(u,q*q));assert th and power(th,q*q)==sub(0,th)
def F(a,w):
 return add(add(mul(c1,mul(power(a,q),w)),mul(c2,mul(power(a,q),power(w,q*q)))),mul(c3,mul(power(a,q**3),w)))
def delta(w):return mul(th,power(w,q*q))
slopes=Counter();ds=set()
for w in range(1,A):
 a=power(w,N-1);assert mul(a,w)==1
 lam=tr(mul(w,F(a,w)));assert lam
 assert tr(mul(w,delta(w)))==0
 slopes[lam]+=1;ds.add(delta(w))
assert slopes=={1:156,2:156,3:156,4:156} and len(ds)==N
assert tr(1)==4
psi=lambda t:sub(t,(tr(t)*pow(4,-1,q))%q)
assert len({psi(t) for t in range(A)})==q**3
assert all(tr(psi(t))==0 for t in range(A))
print('PASS: primitive field polynomial, 624 nonzero slopes',sorted(slopes.items()),'624 alternating differences, quotient section')
B=q**(2*d-1);pairs=A+1;endpoints=2*pairs;isolates=B-2*A
print('paired endpoints',endpoints,'intersecting pairs',pairs,'distinct nonzero covered',(endpoints-1)*(B-1),'doubled',B-1,'required isolates',isolates)
