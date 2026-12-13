"""Exact unbounded parameter certificates. Requires Python 3 and SymPy.
Usage: python3 BoundedOneSide46.py 1 7
"""
from sympy.polys.rings import ring
from sympy import ZZ
from math import factorial, comb, prod
from itertools import permutations
import sys

def prod_range(rr,A,c,n,Z):
 f=rr.one
 for h in range(n):f*=A-c-h+(c+h)*Z
 return f

def rising(rr,c,n):
 f=rr.one
 for h in range(n):f*=c+h
 return f

def falling(rr,c,n):
 f=rr.one
 for h in range(n):f*=c-h
 return f

def sector(j,vfixed=None,ifixed=None):
 if vfixed is None:
  rr,X,Y,V,Z=ring('X,Y,V,Z',ZZ);z=X+2;i=Y+1;v=V+j;k=b=j;imin=1;vmin=j
 elif ifixed is None:
  rr,X,Y,Z=ring('X,Y,Z',ZZ);z=X+2;imin=max(1,j-vfixed);i=Y+imin;v=vfixed;k=v;b=j;vmin=v
 else:
  rr,X,Z=ring('X,Z',ZZ);z=X+2;i=ifixed;v=vfixed;k=v;b=i+v;imin=i;vmin=v
 q=z+i+j;p=z+j;y=z+i;r=y+v;a=q+v;A=a-1;N=p+q+r
 P=(A+Z-1)*A*((i+1)*A+p*(Z-1))
 S=-(A+Z-1)*(A+1-Z)*((a+2-p)*A+2*p*(Z-1))
 R=A*(A+1-Z)*((v+1)*A+(q-v)*(Z-1))
 den=a*(a+1)*(a+2);n1=q*r*(q+1);n2=p*r*(z-1)
 M=den*rising(rr,a-b,b-1);V0=prod_range(rr,A,y,k,Z);L0=prod_range(rr,A,z,b,Z);Q0=prod_range(rr,A,a-k,k-1,Z)*Z;U0=prod_range(rr,A,a-b,b-1,Z)*Z
 F=M*V0*L0*P+n1*rising(rr,y,k)*rising(rr,a-b,b-k)*Q0*L0*S+n2*rising(rr,z,b)*V0*U0*R
 d=k+b+3
 qmin=2+imin+j;rmin=2+imin+vmin;pmin=2+j
 m=min(pmin,rmin)
 assert qmin<=pmin+rmin
 Dlower=falling(rr,N,qmin)*falling(rr,p+r,m)
 C=factorial(qmin)*factorial(m)
 target=(q+1)*M*A**d*C*(d*(A-1)*sum(Z**m for m in range(d))+Z**d)
 G=Dlower*F-target
 assert all(c>0 for c in G.values()), (j,vfixed,ifixed)
 print('PASS',j,vfixed,ifixed,k,b,len(G),flush=True)
 return len(G)

def literal_checks():
 count=0
 for z in range(2,5):
  for i in range(1,5):
   for j in range(1,9):
    for v in range(1,9):
     q=z+i+j;p=z+j;y=z+i;r=y+v;a=q+v;A=a-1;N=p+q+r
     D=factorial(N)//(factorial(p)*factorial(q)*factorial(r))
     B1=D*p//(q+1);B2=factorial(N)//(factorial(p)*factorial(a+1)*factorial(y-1));C=B2*p//(a+2)
     B3=factorial(N)//(factorial(a+2)*factorial(q)*factorial(z-2));E=factorial(N)//(factorial(q+1)*factorial(a+1)*factorial(z-2))
     k=min(v,j);b=min(j,i+v)
     for t in (1,2,3,7):
      W=lambda c,n:prod(t+h for h in range(c,c+n))
      g=W(0,q)*W(1,y-1)*W(2,z-2)*W(q,v-k)*W(r,j-b)
      F=(t+1)*W(z,b)*(t*W(y,k)*((D-B1)*t+B1)-W(a-k,k)*(t-1)*((B2-C)*t+2*C))+t*W(y,k)*W(a-b,b)*(t-1)*((E-B3)*t+2*B3-E)
      lam=[a,a,r];mu=[a-p,v,0]
      def entry(h,l):
       n=t+lam[h]-mu[l]-1;m=lam[h]-mu[l]-h+l
       return comb(n,m) if 0<=m<=n else 0
      det=sum((-1)**sum(pi[h]>pi[l] for h in range(3) for l in range(h+1,3))*prod(entry(h,pi[h]) for h in range(3)) for pi in permutations(range(3)))
      assert g*F==factorial(N)*det,(z,i,j,v,t)
      count+=1
 print('PASS literal determinant evaluations',count,flush=True)

if __name__=='__main__':
 if len(sys.argv)>1 and sys.argv[1]=='literal':
  literal_checks();sys.exit()
 lo=int(sys.argv[1]) if len(sys.argv)>1 else 1
 hi=int(sys.argv[2]) if len(sys.argv)>2 else 7
 total=cases=0
 for j in range(lo,hi+1):
  total+=sector(j);cases+=1
  for v in range(2,j):
   total+=sector(j,v);cases+=1
   for i in range(1,j-v):total+=sector(j,v,i);cases+=1
 print('PASS sectors',cases,'positive coefficients',total,flush=True)
 literal_checks()
