#!/usr/bin/env python3
"""All proper three-row triples with one unit overhang, exact certificates.
Requires Python 3 and SymPy; imports only polynomial helpers from DenseOverhang113.py.
Run --workers 4 for the full check. No floating-point proof checks.
"""
from argparse import ArgumentParser
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction as F
from itertools import permutations
from math import factorial,prod
from DenseOverhang113 import add,mul,scale,kernels,pol
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

def cleared(order):
 R,X,Y,W,Z=ring('X,Y,W,Z',ZZ)
 vals={order[0]:X+1,order[1]:X+1+Y,order[2]:X+1+Y+W}
 i,j,v=vals['i'],vals['j'],vals['v'];z=Z+2
 if order.index('i')<order.index('j'):ell,big=i,j
 else:ell,big=j,i
 if order.index('j')<order.index('v'):k,w=j,v
 else:k,w=v,j
 q=z+i+j;x=z+j;y=z+i;p=x+1;r=y+v;A=q+v
 K0,K1,_,K3,K4,K5=kernels(A)
 U=[A-x,x];Up=[v,q];Q=(q+1)*(q+2);G=(A+2)*(A+3)
 # P,S,T with common denominator x*(q+1)*(q+2)*A*(A+1)*(A+2)*(A+3).
 P=add(scale(mul(U,K0),Q*A*(A+1)*G),scale(mul(Up,K1),p*x*A*(A+1)*G))
 S=add(scale(mul(U,K1),r*q*Q*G),scale(mul([0,1],K5),p*q*r*x*Q*A))
 T=add(scale(mul([0,1],K3),p*r*(z-1)*x*Q*A),scale(mul(Up,K4),p*r*(z-1)*x*G))
 den=(A-k)*(y+k-1);num=k*(y+k-1);eff=k*w*(A-k)
 scale0=16*A*A
 H2=add(scale(mul([num+eff,den],P),scale0-1),scale(mul([num,den],S),scale0))
 H3=scale(mul([num,den],T),scale0)+[R.zero]
 return R,z,ell,big,A,P,H2,H3

def signs(order):
 R,z,ell,big,A,P,H2,H3=cleared(order);H=add(H2,H3)
 while not H[-1]:H.pop()
 h=len(H)-1;H3=H3[:h+1];assert h==5 and len(H3)==h+1
 g=z*(z+big);n=A*big;tests=[];x=z+ell
 def push(label,f):tests.append((label,f))
 def nonneg(f):return not f or min(f.values())>=0
 def nonpos(f):return not f or max(f.values())<=0
 def pos(f):return bool(f) and min(f.values())>=0 and f.get((0,0,0,0),0)>0
 def options(k,r):
  b=H3[k+1] if k<h else R.zero
  if nonpos(b):return [g*H[k]]
  if nonneg(b):return [g*H[k]-n*r*b]
  return [g*H[k],g*H[k]-n*r*b]
 while not P[-1]:P.pop()
 assert len(P)==4
 for i,f in enumerate(P):push('P'+str(i),f)
 push('H3_0',H3[0]);push('H3_1',H3[1]);push('H3_2',H3[2]);push('H2_0',g*H2[0])
 for k in range(1,h+1):
  push(f'H{k}',g*H[k])
  for b,f in enumerate(options(k,ell-1)):push(f'R{k}_{b}',f)
 for b,R1 in enumerate(options(1,ell-1)):
  push(f'low{b}',2*(x-1)*ell*(g*H2[0]-n*(ell-1)*H3[1])+(ell-1)*(A-x+1)*R1)
  push(f'top0_{b}',4*(x-1)*(g*H[0]-n*ell*H3[1])+ell*(2*(A-z)-ell+1)*R1)
 for k in range(1,h):
  for b,T in enumerate(options(k,ell)):
   if pos(T):push(f'top{k}_{b}',T)
   else:
    for c,R1 in enumerate(options(k+1,ell-1)):
     push(f'top{k}_{b}_{c}',4*(x-1)*T+ell*(2*(A-z)-ell+1)*R1)
 push('toplast',g*H[h])
 for lab,f in tests:assert pos(f),(order,lab)
 ans=len(tests),sum(len(f) for _,f in tests)
 print('SIGNS',order,*ans,flush=True);return ans

def cells(d):
 for a in range(d):
  for b in range(d//2):
   if a+b>=d:continue
   Alo=F(d+a,d);Ahi=F(d+a+1,d)
   Blo=max(Alo/2,F(a+b,d));m=max(a,b)
   bases=[F(1) for _ in range(d)]
   for h in range(a):bases[h]*=1+F(h,d)/Ahi
   for h in range(a+1,d):bases[h]*=1+Alo/F(h+1,d)
   for h in range(b+1):bases[h]*=min(F(1),(Blo+F(h,d))/Ahi)
   for h in range(b+1,m):bases[h]*=1+Blo/F(h+1,d)
   yield (a,b,bases)

def mass_grid(d=16,Q=130):
 n=0
 for a,b,bs in cells(d):
  C=prod(bs)
  assert C*Q**8 >= (Q+d)**8,(a,b,'growth')
  for q in range(Q,Q+d):
   val=prod(x**(((h+1)*q)//d-(h*q)//d) for h,x in enumerate(bs))
   assert val>=4096*q**8,(a,b,q)
   n+=1
 # For v>=j, logarithmic derivative at A>=q+j of D/A^(j+ell+7)
 # is nonnegative by 2q(q+3)/(3q+4)>=q/2+7.
 assert 4*Q*(Q+3)>=(Q+14)*(3*Q+4)
 # Difference q^2-34q-56 is increasing at q>=Q.
 assert Q*Q-34*Q-56>=0 and 2*Q+1>=34
 print('MASS GRID',n,'base checks; exact geometric propagation',flush=True)

def budget(z,i,j,v):
 q=z+i+j;p=z+j+1;r=z+i+v;A=q+v;P=q+1
 return 3*(A+1)*(p*q*A*(A+1)+r*q*P*(P+1))<=(3*(A+1)-4)*P*(P+1)*A*(A+1)

def minprod(A,lo,n,fac):
 # min(A-h,h) over h=lo,...,lo+n-1; split at floor(A/2).
 if n==0:return 1
 t=max(0,min(n,A//2-lo+1))
 return (fac(lo+t-1)//fac(lo-1))*(fac(A-lo-t)//fac(A-lo-n))

def reserve(z,i,j,v,fac,strong=False):
 q=z+i+j;x=z+j;y=z+i;p=x+1;r=y+v;A=q+v;N=p+q+r
 k=min(j,v);ell=min(i,j);m=k+ell;d=m+4
 M=minprod(A,z,ell,fac)*minprod(A,y,k,fac)
 # Use lower bound f_m >= D*x*alpha*M/(16*A^(m+5)) for m<d.
 rhs=16*d*(A if strong else A-1)*A**(m+5)*(q+1)*(q+2)*fac(p)*fac(q)*fac(r)
 return fac(N)*x*p*q*M>=rhs

def numerator(z,i,j,v,Aeval,fac):
 q=z+i+j;x=z+j;y=z+i;p=x+1;r=y+v;A0=q+v;a=A0+1;P=q+1;R=q+v;N=p+q+r
 k=min(j,v);ell=min(i,j);big=max(i,j)
 f=fac(N);c=[f//(fac(p)*fac(q)*fac(r)),f//(fac(P+1)*fac(x-1)*fac(r)),
  f//(fac(p)*fac(R+1)*fac(y-1)),f//(fac(a+2)*fac(q)*fac(z-2)),
  f//(fac(P+1)*fac(R+1)*fac(z-2)),f//(fac(a+2)*fac(x-1)*fac(y-1))]
 A=Aeval;U=pol(A,x,1);V=pol(A,y,k);Up=pol(A,q,1);Vp=pol(A,A0-k,k);WW=pol(A,A0-k,k+1)
 L=pol(A,z,ell);M=pol(A,z+big,ell);K0,K1,_,K3,K4,K5=kernels(A)
 H2=add(scale(mul(mul(U,V),K0),c[0]),scale(mul(mul(Up,V),K1),c[1]),
  scale(mul(mul(U,Vp),K1),c[2]),scale(mul(WW,K5),c[5]))
 H3=add(scale(mul(WW,K3),c[3]),scale(mul(mul(Up,Vp),K4),c[4]))
 return add(mul(L,H2),mul(M,H3))

def endpoint(z,i,j,v,fac):
 A=z+i+j+v;d=min(i,j)+min(j,v)+4
 f=numerator(z,i,j,v,A,fac);assert len(f)==d+1 and f[-1]>=0,(z,i,j,v)
 if min(f[:-1])>=d*(A-1)*A**d:return 1
 terms=defaultdict(int)
 for b,c in enumerate(numerator(z,i,j,v,1,fac)):terms[b,0]=c
 for b in range(d,0,-1):
  for k in range(d-b+1):
   h,r=divmod(terms.pop((b,k),0),A);assert 0<=r<A
   terms[b-1,k]+=(A-1)*h;terms[b-1,k+1]+=h
 assert all(terms[0,k]>=0 for k in range(d+1)),(z,i,j,v)
 return 2

def finite(q):
 facs=[factorial(n) for n in range(5*q+10)]
 def fac(n):return facs[n] if n<len(facs) else factorial(n)
 # Individual case categories: old budget, reserve, endpoint bound, direct carry.
 counts=[0,0,0,0];tail_mass=tail_budget=0
 def individual(z,i,j,v):
  if budget(z,i,j,v):counts[0]+=1
  elif reserve(z,i,j,v,fac):counts[1]+=1
  else:counts[1+endpoint(z,i,j,v,fac)]+=1
 for z in range(2,q-1):
  for i in range(1,q-z):
   j=q-z-i;ell=min(i,j);n0=q+z+1
   for v in range(1,j):individual(z,i,j,v)
   # For v>=j, beta=q(A-j)/(A(A+1)) is decreasing (A>=2j),
   # hence a successful old-budget condition certifies the entire remaining tail.
   # Otherwise the derivative inequality and strong reserve certify its tail.
   for v in range(j,q*q+1):
    A=q+v
    if budget(z,i,j,v):tail_budget+=1;break
    if 2*n0*A >= (ell+6)*(2*A+n0+1) and reserve(z,i,j,v,fac,True):tail_mass+=1;break
    individual(z,i,j,v)
   else:raise AssertionError(('tail did not close',q,z,i,j))
 return q,*counts,tail_mass,tail_budget

if __name__=='__main__':
 ap=ArgumentParser();ap.add_argument('--workers',type=int,default=1);ap.add_argument('--finite-limit',type=int,default=130);ap.add_argument('--skip-signs',action='store_true');args=ap.parse_args()
 if not args.skip_signs:
  ss=list(map(signs,permutations('ijv')));print('SIGN TOTAL',sum(x[0] for x in ss),sum(x[1] for x in ss),flush=True);mass_grid()
 if args.workers>1:
  with ProcessPoolExecutor(max_workers=args.workers) as pool:ans=list(pool.map(finite,range(4,args.finite_limit)))
 else:ans=list(map(finite,range(4,args.finite_limit)))
 print('FINITE TOTAL',*[sum(x[k] for x in ans) for k in range(1,7)],flush=True)
