"""Exact all-order y-frontier certificate for q=2, rho=0. Python 3, stdlib only.
All interval endpoints are integers in units 2^-80; arithmetic rounds outwards.
No floating point participates in a proof decision. See the accompanying manuscript.
"""
from fractions import Fraction as F
from math import comb
import time
B=80;S=1<<B
Z=320; N=20

def C(a):
 a=F(a); return (a.numerator*S//a.denominator, -((-a.numerator*S)//a.denominator))

def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[1],a[1]-b[0])
def neg(a):return (-a[1],-a[0])
def mul(a,b):
 z=(a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]);return (min(z)//S,-((-max(z))//S))
def div(a,b):
 assert b[0]>0 or b[1]<0
 if b[1]<0:return div(neg(a),neg(b))
 z=(a[0]*S//b[0],a[0]*S//b[1],a[1]*S//b[0],a[1]*S//b[1]); u=( -((-a[0]*S)//b[0]),-((-a[0]*S)//b[1]),-((-a[1]*S)//b[0]),-((-a[1]*S)//b[1]));return (min(z),max(u))
def square(a):
 lo=0 if a[0]<=0<=a[1] else min(a[0]**2,a[1]**2);hi=max(a[0]**2,a[1]**2);return (lo//S,-((-hi)//S))

def entry(n,d,a,b,k=0):
 # z endpoints a,b dyadic with same denom 2^k; a,b ints.
 if n<2:return C(F(1,1<<d**2))
 denpow=d*d+(n+k)*(n-1)
 lo=((1<<(n+k))+a)**(n-1);hi=((1<<(n+k))+b)**(n-1)
 return ((lo*S)>>denpow, -((-hi*S)>>denpow))

def penalty(d):
 if d==1:return F(25,48)
 return F(125,48*(1<<(d*d)))

def matrix(s,a,b,k=0,delta=F(0),N=N,pen=True):
 M=[[entry(s+i+j,abs(i-j),a,b,k) for j in range(N)]for i in range(N)]
 for i in range(N):M[i][i]=sub(M[i][i],C(delta+(penalty(N-i) if pen else 0)))
 return M

def pd(M):
 n=len(M)
 for k in range(n):
  pivot=M[k][k]
  if pivot[0]<=0:return False
  for i in range(k+1,n):
   t=div(M[i][k],pivot)
   M[i][i]=sub(M[i][i],div(square(M[i][k]),pivot))
   for j in range(i+1,n):
    M[j][i]=M[i][j]=sub(M[i][j],mul(t,M[j][k]))
 return True

def deriv_entry(n,d,a,k=0,r=1):
 if n<=r:return C(0)
 fac=1
 for t in range(r):fac*=n-1-t
 denpow=d*d+(n+k)*(n-1-r)+n*r
 v=fac*((1<<(n+k))+a)**(n-1-r)
 return ((v*S)>>denpow, -((-v*S)>>denpow))

def pd_chord(s,a,b,k=0,delta=F(0),N=N):
 A=matrix(s,a,a,k,delta,N);M=matrix(s,b,b,k,delta,N)
 # Positive diagonal weights approximate reciprocal sqrt diagonal.
 W=[]
 for i in range(N):
  x=entry(s+2*i,0,b,b,k)[1]; W.append(max(0,(x.bit_length()-B)//2))
 t=F((b-a)**2,8*(1<<(2*k)))
 for i in range(N):
  bound=0
  for j in range(N):
   x=deriv_entry(s+i+j,abs(i-j),b,k,2)[1]
   e=W[i]-W[j]
   bound+= (x<<e) if e>=0 else -((-x)>>(-e))
  err= -((-bound*t.numerator)//t.denominator)
  for Q in [A,M]:Q[i][i]=sub(Q[i][i],(err,err))
 return pd(A) and pd(M)

def check_chord(s,end,delta=F(0),N=N,max_depth=30):
 stack=[(0,end,0)];good=0;bad=0;md=0;t=time.time()
 while stack:
  a,b,k=stack.pop();md=max(md,k)
  if pd_chord(s,a,b,k,delta,N):
   good+=1
  else:
   bad+=1
   if k>=max_depth:raise Exception((s,a,b,k,good,bad))
   stack.extend([(a+b,2*b,k+1),(2*a,a+b,k+1)])
 print('CHORD',s,end,delta,N,good,bad,md,time.time()-t,flush=True)

def absmax(a):return max(abs(a[0]),abs(a[1]))
def solve_intervals(A,b):
 n=len(A)
 for k in range(n):
  pivot=A[k][k]
  if pivot[0]<=0:return None
  for i in range(k+1,n):
   t=div(A[i][k],pivot)
   b[i]=sub(b[i],mul(t,b[k]))
   A[i][i]=sub(A[i][i],div(square(A[i][k]),pivot))
   for j in range(i+1,n):A[j][i]=A[i][j]=sub(A[i][j],mul(t,A[j][k]))
 x=[C(0)]*n
 for k in range(n-1,-1,-1):
  v=b[k]
  for j in range(k+1,n):v=sub(v,mul(A[k][j],x[j]))
  x[k]=div(v,A[k][k])
 return x

def coef_entry(n,d,a,k,r):
 if n<2:return entry(n,d,a,a,k) if r==0 else C(0)
 if r>n-1:return C(0)
 denpow=d*d+(n+k)*(n-1-r)+n*r
 v=comb(n-1,r)*((1<<(n+k))+a)**(n-1-r)
 return ((v*S)>>denpow, -((-v*S)>>denpow))

def matvec(A,v):
 out=[]
 for row in A:
  x=C(0)
  for a,b in zip(row,v):x=add(x,mul(a,b))
  out.append(x)
 return out

def dot(v,w):
 x=C(0)
 for a,b in zip(v,w):x=add(x,mul(a,b))
 return x

def addv(v,w):return [add(a,b) for a,b in zip(v,w)]
def norm1(v):return F(sum(absmax(x) for x in v),S)

def test_taylor(a,b,k,N=40,R=5,verbose=False):
 # endpoints a/2^k,b/2^k, center (a+b)/2^(k+1), h=(b-a)/2^(k+1)
 mid=a+b;mk=k+1;h=F(b-a,1<<mk)
 Bs=[[[coef_entry(1+i+j,abs(i-j),mid,mk,r) for j in range(N)]for i in range(N)]for r in range(R+1)]
 rem=[[coef_entry(1+i+j,abs(i-j),b,k,R+1) for j in range(N)]for i in range(N)]
 remnorm=F(max(sum(x[1] for x in row) for row in rem),S)
 D0=[row[1:] for row in Bs[0][1:]]
 vs=[]
 for j in range(R+1):
  rhs=[C(0)]*N
  if j==0:rhs=[row[0] for row in Bs[0]]
  else:
   for r in range(1,j+1):rhs=addv(rhs,matvec(Bs[r],vs[j-r]))
  w=solve_intervals([row[:] for row in D0],[neg(x) for x in rhs[1:]])
  if w is None:return False
  vs.append([C(1 if j==0 else 0)]+w)
 U=[sum(F(absmax(vs[j][i]),S)*h**j for j in range(R+1)) for i in range(N)]
 unorm=sum(U)
 residual=F(0)
 for l in range(R+1,2*R+1):
  v=[C(0)]*N
  for r in range(max(0,l-R),min(R,l)+1):v=addv(v,matvec(Bs[r],vs[l-r]))
  residual+=norm1(v[1:])*h**l
 residual+=remnorm*unorm*h**(R+1)
 rt=F(0)
 for i in range(N):
  d=N-i;rt+=U[i]*F(101,100)*F(1,1<<(d*d))*F(1<<(2*d+1),(1<<(2*d+1))-1)
 residual+=rt
 coeff=[C(0)]*(3*R)
 for r in range(R):
  Br=Bs[r+1]
  for j in range(R+1):
   t=matvec(Br,vs[j])
   for l in range(j,R+1):
    z=dot(vs[l],t);z=mul(C((r+1)*(1 if j==l else 2)),z)
    coeff[r+j+l]=add(coeff[r+j+l],z)
 Q=F(coeff[0][1],S)+sum(F(absmax(x),S)*h**i for i,x in enumerate(coeff[1:],1))
 Q+= (R+1)*remnorm*unorm**2*h**R
 E=residual*100
 err=1000*(2*unorm*E+E*E)
 if verbose:print('taylor',float(F(a,1<<k)),float(F(b,1<<k)),N,R,'Q',float(Q),'res',float(residual),'tail',float(rt),'err',float(err),'remnorm',float(remnorm),flush=True)
 return Q+err<0

def poly_mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c

def shifted_det(n):
 from itertools import permutations
 pol=[[comb(i,j)*(1<<(i+1))**(i-j) for j in range(i+1)] for i in range(2*n-1)]
 out=[0]*(n*(n-1)+1)
 for p in permutations(range(n)):
  sign=(-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))
  term=[sign]
  for i in range(n):term=poly_mul(term,pol[i+p[i]])
  for j,c in enumerate(term):out[j]+=c
 while out[-1]==0:out.pop()
 return out

def value(poly,z):
 v=0
 for c in reversed(poly):v=v*z+c
 return v

def signchanges(poly):
 s=[c>0 for c in poly if c];return sum(a!=b for a,b in zip(s,s[1:]))

def check_tail_constants():
 g=F(3,25); T=F(213,100)
 assert F(1,8)-F(1,254)>g
 assert 2+F(1,8)+F(1,254)<T
 c=F(320*19,1<<20); assert 1/(1-c)<F(101,100)
 c=F(320*39,1<<40); assert c/(1-c)<F(1,10**6)
 assert (F(1,100)+T/10**6)/g<F(1,10)
 prod=F(3,4)*F(15,16)*(1-F(1,48));assert 1-prod<F(14,25)**2
 assert F(1,4)/(1-F(1,64))<F(51,100)**2 and 1/g<9
 assert F(94,100)**2<F(9,10)
 assert (F(14,25)+F(1,100)*F(51,100)*3)/F(94,100)<F(5,8)
 assert F(101,100)**2/(F(9,10)*g*(1-F(1,1024)))<F(25,8)**2
 assert F(5,8)+F(25,8)*F(1,16)/(1-F(1,32))<F(5,6)
 assert all(F(deriv_entry(n,0,320,r=1)[1],S)<400 for n in range(20))
 assert F(19,1<<20)/(1-F(320*19,1<<20))<1
 assert T*400<1000
 print('analytic tail and derivative constants PASS')

def main():
 check_tail_constants()
 check_chord(0,320,F(0),20)
 check_chord(3,320,F(1,100),20)
 check_chord(1,300,F(0),20)
 for a in range(300,320):assert test_taylor(a,a+1,0,40,5)
 print('20 Taylor derivative boxes PASS')
 assert pd(matrix(1,306,306))
 M=matrix(1,307,307,pen=False,N=8); negative=False
 for k in range(len(M)):
  p=M[k][k]
  if p[1]<0:negative=True;break
  assert p[0]>0
  for i in range(k+1,len(M)):
   t=div(M[i][k],p);M[i][i]=sub(M[i][i],div(square(M[i][k]),p))
   for j in range(i+1,len(M)):M[j][i]=M[i][j]=sub(M[i][j],mul(t,M[j][k]))
 assert negative
 p4,p5=shifted_det(4),shifted_det(5)
 assert p4[-1]<0 and p4[0]>0 and signchanges(p4)==1 and value(p4,379)<0
 assert p5[-1]>0 and p5[0]>0 and signchanges(p5)==2 and value(p5,320)<0 and value(p5,379)<0
 print('endpoint 306 positive, 307 negative; permanent exclusion z>=320 PASS')
 print('ALL EXACT CERTIFICATES PASS')

if __name__=='__main__':main()
