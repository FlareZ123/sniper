from itertools import permutations
# Bit polynomials, integer bit k is coefficient of t^k.
def deg(x): return x.bit_length()-1
def poly(*ks): return sum(1<<k for k in ks)
def red(x,p):
 while deg(x)>=deg(p):x^=p<<(deg(x)-deg(p))
 return x
def mul(x,y,p):
 z=0
 while y:
  if y&1:z^=x
  x<<=1;y>>=1
 return red(z,p)
def power(x,k,p):
 a=1
 while k:
  if k&1:a=mul(a,x,p)
  x=mul(x,x,p);k>>=1
 return a
def divmod2(x,y):
 q=0
 while deg(x)>=deg(y):
  k=deg(x)-deg(y);x^=y<<k;q^=1<<k
 return q,x
def inv(x,p):
 a,b=p,x;u,v=0,1
 while b:
  q,r=divmod2(a,b);a,b=b,r;u,v=v,u^mul(q,v,p)
 assert a==1,(x,p,a)
 assert mul(x,u,p)==1
 return u
def fmt(a,var='t'):
 return '+'.join('1' if k==0 else var if k==1 else f'{var}^{k}' for k in range(deg(a),-1,-1) if a>>k&1) or '0'
P=poly(10,9,8,7,6,4,3,2,0); t=2
m=lambda x,y:mul(x,y,P);pw=lambda x,k:power(x,k,P);iv=lambda x:inv(x,P);dv=lambda x,y:m(x,iv(y))
u=poly(9,8,6,3);v=poly(8,7,5,2,1,0)
rbar=m(t,v^1);l2=m(u,t);z4=m(rbar^l2,t);c5=m(l2^t,t)
g=[1,0,0,t,0]
for k in range(5,32):g.append(m(l2,g[k-2])^m(t,g[k-3])^m(z4,g[k-4])^m(c5,g[k-5]))
h=[dv(g[k],pw(t,k//3)) for k in range(32)]
G,H,K,M,N,T,R=[h[k] for k in [9,11,13,17,19,21,25]]
F=dv(H^m(rbar,K),t)
J=dv(N^m(F,R),G)
assert t and g[31]==1 and J==0
for x in [t,rbar,G,F,g[31]]:assert m(x,iv(x))==1
# Quadratic algebra with basis (1,A), A^2+rbar*A+t=0.
def qa(a,b):return (a[0]^b[0],a[1]^b[1])
def qm(a,b):return (m(a[0],b[0])^m(t,m(a[1],b[1])),m(a[0],b[1])^m(a[1],b[0])^m(rbar,m(a[1],b[1])))
def qpw(a,k):
 x=(1,0)
 while k:
  if k&1:x=qm(x,a)
  a=qm(a,a);k>>=1
 return x
A=(0,1);B=qa(A,(rbar,0));V=qm(qa((K,0),qm(A,(F,0))),(iv(rbar),0));W=qa(V,(F,0));X=qm(qa((R,0),qm(V,(J,0))),(iv(F),0));Y=qa(X,(J,0))
assert qm(X,Y)==(M,0)
d=[None,(1,0),A,V,X];e=[None,(1,0),B,W,Y]
def det(k):
 ids=[i for i in range(5) if k>>i&1];out=(0,0)
 for perm in permutations(ids):
  if any(i==j for i,j in zip(ids,perm)):continue
  val=(1,0);E=0
  for i,j in zip(ids,perm):
   delta=abs(i-j);a=d[delta] if j>i else e[delta];b=2**min(i,j)
   if delta%2==0:E+=b
   val=qm(val,qpw(a,b))
  assert (k-E)%3==0 and E<=k
  out=qa(out,qm(val,(pw(t,(k-E)//3),0)))
 return out
assert all(det(k)==(g[k],0) for k in range(1,31))
assert det(31)==(0,0) and g[31]==1
print('s!=0 PASS: every proper minor agrees; scaled determinant 0, compulsory g31=1')
q=dv(t,pw(rbar,2));tr=0
for k in range(5):tr^=pw(q,2**k)
assert tr==0 and pw(t,31)==1 and pw(t,32)==t
assert qpw(A,32)==A
print('Invariant field rigidity PASS: t^31=1 and A^32=A')
# Independent zero branch: r=l^-1, w=l^3+1, a=r,b=v=0.
P=poly(15,6,0); l=2;r=iv(l);s=0;z=r;c=l
h=[1,0,0,1,0]
for k in range(5,32):h.append(m(l,h[k-2])^h[k-3]^m(z,h[k-4])^m(c,h[k-5]))
w=pw(l,3)^1; x=dv(h[25],w); y=m(pw(l,5),h[21]);assert x==y
D=[0,1,r,0,x];E=[0,1,0,w,y]
ans=0
for perm in permutations(range(5)):
 if any(i==j for i,j in enumerate(perm)):continue
 val=1
 for i,j in enumerate(perm):val=m(val,pw(D[j-i] if i<j else E[i-j],2**min(i,j)))
 ans^=val
assert ans==0 and m(h[31],iv(h[31]))==1
print('s=0 PASS',fmt(x,'l'),fmt(h[31],'l'),fmt(iv(h[31]),'l'))
