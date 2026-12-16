#!/usr/bin/env python3
"""A113: bounded total positive overhangs, exact symbolic signs and integer carry.
Python 3 + SymPy. No numerical optimization, random sampling, or external data.
Run --max-sum 7 for the theorem; --pair U V checks one ordered pair.
"""
from argparse import ArgumentParser
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
from functools import reduce
from math import factorial
from operator import mul as om
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

def prod(xs): return reduce(om,xs,1)
def add(*ls): return [sum(l[k] if k<len(l) else 0 for l in ls) for k in range(max(map(len,ls)))]
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b): c[i+j]+=x*y
 return c
def scale(a,s):return [s*x for x in a]
def pol(A,lo,n):
 f=[1]
 for k in range(n):f=mul(f,[A-lo-k,lo+k])
 return f
def kernels(A):
 return [(A*A*(A-1), A*A,0,0),(-A*(A*A-1),-2*A,A,0),
  (-A*(A*A-1),-2*A,A,0),(-A*(A+1)*(A+2),A*(3*A+4),-2*A,0),
  (A*(A+1)**2,-2*A*(A+1),A,0),((A*A-1)*(A+2),-2*A*A+2*A+6,-(A+6),2)]

def cleared(u,v):
 """H2,H3 after clearing C=(x)_u(y)_v(q)_(u+v+3)(q)_(min(u,v)+2)."""
 R,I,J,W=ring('I,J,W',ZZ);z=W+2;j=J+1;i=j+I;q=z+i+j
 x=q-i;y=q-j;p=x+u;r=y+v;A=q+u+v-1
 U=pol(A,x,u);V=pol(A,y,v);Up=pol(A,q,u);Vp=pol(A,q,v);WW=pol(A,q,u+v)
 K0,K1,_,K3,K4,K5=kernels(A)
 S=prod(q+k for k in range(u+v+3));T=prod(q+k for k in range(min(u,v)+2))
 du=prod(x+k for k in range(u));dv=prod(y+k for k in range(v))
 H2=add(scale(mul(mul(U,V),K0),S*T),
  scale(mul(mul(Up,V),K1),p*q*du*T*prod(q+k for k in range(u+2,u+v+3))),
  scale(mul(mul(U,Vp),K1),r*q*dv*T*prod(q+k for k in range(v+2,u+v+3))),
  scale(mul(WW,K5),p*q*r*du*dv*T))
 H3=add(scale(mul(WW,K3),p*r*(z-1)*du*dv*T),
  scale(mul(mul(Up,Vp),K4),p*r*q*(z-1)*du*dv*prod(q+k for k in range(max(u,v)+2,u+v+3))))
 return R,z,i,j,q,x,A,H2,H3

def certificate(u,v):
 R,z,i,j,q,x,A,H2,H3=cleared(u,v);H=add(H2,H3);h=len(H)-1
 g=z*(z+i);n=A*i;tests=[]
 def push(label,f):tests.append((label,f))
 def nonneg(f):return not f or min(f.values())>=0
 def nonpos(f):return not f or max(f.values())<=0
 def pos(f):return bool(f) and min(f.values())>=0 and f.get((0,0,0),0)>0
 def options(k,r):
  b=H3[k+1] if k<h else R.zero
  if nonpos(b):return [g*H[k]]
  if nonneg(b):return [g*H[k]-n*r*b]
  return [g*H[k],g*H[k]-n*r*b]
 push('H3_0',H3[0]);push('H3_1',H3[1]);push('H3_2',H3[2]);push('H2_0',g*H2[0])
 for k in range(1,h+1):
  push(f'H{k}',g*H[k])
  for b,f in enumerate(options(k,j-1)):push(f'R{k}_{b}',f)
 for b,R1 in enumerate(options(1,j-1)):
  push(f'low{b}',2*(x-1)*j*(g*H2[0]-n*(j-1)*H3[1])+(j-1)*(A-x+1)*R1)
  push(f'top0_{b}',4*(x-1)*(g*H[0]-n*j*H3[1])+j*(2*(A-z)-j+1)*R1)
 for k in range(1,h):
  for b,T in enumerate(options(k,j)):
   if pos(T):push(f'top{k}_{b}',T)
   else:
    for c,R1 in enumerate(options(k+1,j-1)):
     push(f'top{k}_{b}_{c}',4*(x-1)*T+j*(2*(A-z)-j+1)*R1)
 push('toplast',g*H[h])
 for lab,f in tests:assert pos(f),(u,v,lab,[(t,c) for t,c in f.items() if c<0][:10])
 rel=[f for lab,f in tests if not lab.startswith('H3_')]
 kmax=min(min(max(t[ax] for t in f if all(t[b]==0 for b in range(3) if b!=ax)) for ax in range(3)) for f in rel)
 e=2*(u+v)+min(u,v)+14;best=None
 for k in range(max(0,kmax-8),kmax+1):
  qp=q**k;c=min(Fraction(f.get(t,0),b) for f in rel for t,b in qp.items())
  if c<=0:continue
  for Q in range(4,301):
   if (c.numerator*Q**k * 2**(Q+Q//2)>=4*c.denominator*(2*Q+1)*(Q+u+v+2)**e
       and (2*Q+3)*(Q+u+v+3)**e < 2*(2*Q+1)*(Q+u+v+2)**e):break
  else:raise AssertionError('no threshold')
  if best is None or Q<best[0]:best=Q,k,c
 assert best is not None
 Q,k,c=best;qp=q**k
 assert all(c.denominator*f.get(t,0)>=c.numerator*b for f in rel for t,b in qp.items())
 return Q,k,c,len(tests),sum(len(f) for _,f in tests)

def numerator(z,i,j,u,v,Aeval,fac):
 q=z+i+j;x=q-i;y=q-j;p=x+u;r=y+v;a=q+u+v;P=q+u;R=q+v;N=p+q+r
 f=fac[N];c=[f//(fac[p]*fac[q]*fac[r]),f//(fac[P+1]*fac[x-1]*fac[r]),
  f//(fac[p]*fac[R+1]*fac[y-1]),f//(fac[a+2]*fac[q]*fac[z-2]),
  f//(fac[P+1]*fac[R+1]*fac[z-2]),f//(fac[a+2]*fac[x-1]*fac[y-1])]
 A=Aeval;U=pol(A,x,u);V=pol(A,y,v);Up=pol(A,q,u);Vp=pol(A,q,v);W=pol(A,q,u+v)
 L=pol(A,z,j);M=pol(A,y,j);K0,K1,_,K3,K4,K5=kernels(A)
 H2=add(scale(mul(mul(U,V),K0),c[0]),scale(mul(mul(Up,V),K1),c[1]),
  scale(mul(mul(U,Vp),K1),c[2]),scale(mul(W,K5),c[5]))
 H3=add(scale(mul(W,K3),c[3]),scale(mul(mul(Up,Vp),K4),c[4]))
 return add(mul(L,H2),mul(M,H3))

def carry(z,i,j,u,v,fac):
 A=z+i+j+u+v-1;d=j+u+v+3;terms=defaultdict(int)
 for b,c in enumerate(numerator(z,i,j,u,v,1,fac)):terms[b,0]=c
 for b in range(d,0,-1):
  for k in range(d-b+1):
   h,r=divmod(terms.pop((b,k),0),A);assert 0<=r<A
   terms[b-1,k]+=(A-1)*h;terms[b-1,k+1]+=h
 assert all(terms[0,k]>=0 for k in range(d+1)),(z,i,j,u,v)

def finite(u,v,Q):
 count=direct=outside=0;fac=[factorial(k) for k in range(3*Q+u+v+4)]
 for q in range(4,Q):
  a=q+u+v;A=a-1;P=q+u;R=q+v
  for z in range(2,q-1):
   for j in range(1,(q-z)//2+1):
    i=q-z-j;p=q-i+u;r=q-j+v;d=j+u+v+3
    f=numerator(z,i,j,u,v,A,fac);assert len(f)==d+1 and f[-1]>=0,(z,i,j,u,v)
    if min(f[:-1])<d*(A-1)*A**d:carry(z,i,j,u,v,fac);direct+=1
    count+=1
    if 3*a*(p*q*R*(R+1)+r*q*P*(P+1))>(3*a-4)*P*(P+1)*R*(R+1):outside+=1
 return count,direct,outside

def run_pair(pair):
 u,v=pair;Q,k,c,nterms,nsigns=certificate(u,v)
 print('SIGNS',u,v,Q,k,str(c),nterms,nsigns,flush=True)
 count,direct,outside=finite(u,v,Q);print('FINITE',u,v,count,direct,outside,flush=True)
 return u,v,Q,k,str(c),nterms,nsigns,count,direct,outside

if __name__=='__main__':
 ap=ArgumentParser();ap.add_argument('--max-sum',type=int,default=7);ap.add_argument('--pair',nargs=2,type=int)
 ap.add_argument('--workers',type=int,default=1);args=ap.parse_args()
 pairs=[tuple(args.pair)] if args.pair else [(u,s-u) for s in range(3,args.max_sum+1) for u in range(1,s)]
 if args.workers>1:
  with ProcessPoolExecutor(max_workers=args.workers) as pool:ans=list(pool.map(run_pair,pairs))
 else:ans=list(map(run_pair,pairs))
 print('RESULTS',ans,flush=True)
 print('TOTAL',len(ans),sum(x[5] for x in ans),sum(x[6] for x in ans),sum(x[7] for x in ans),sum(x[8] for x in ans),sum(x[9] for x in ans),flush=True)
