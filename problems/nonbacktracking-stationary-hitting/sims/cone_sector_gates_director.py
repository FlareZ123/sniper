from fractions import Fraction as F
from collections import Counter
from functools import lru_cache
import sys
from sympy import factorint
TRIALS=[
[100000,57735],
[100000,74536,33333],
[100000,81650,50000,20412],
[100000,85385,59359,33333,13013],
[100000,87620,65159,41828,22395,8520],
[100000,89078,69022,47686,29206,15180,5681],
[100000,90088,71739,51899,34262,20350,10369,3837],
[100000,90822,73730,55033,38108,24400,14186,7127,2616],
[100000,91373,75236,57432,41099,27614,17298,9902,4922,1796],
[100000,91799,76407,59312,43469,30200,19851,12234,6921,3413,1239]]
def sums(a):
 c=[1]+[3*2**(j-1) for j in range(1,len(a))]
 N=sum(i*j*j for i,j in zip(c,a));S=sum(i*j for i,j in zip(c,a));E=3*N-2*sum(c[j]*a[j-1]*a[j] for j in range(1,len(a)))
 return N,S,E
T=[sums(a) for a in TRIALS]
@lru_cache(None)
def ub(X):return min(F(E*X,3*(N*X-S*S)) for N,S,E in T if N*X>S*S)
@lru_cache(200000)
def factors(n):return tuple(map(int,factorint(n)))
def val(f,p):
 if f==0:return float('inf')
 a,b=f.numerator,f.denominator; v=0
 while a%p==0:a//=p;v+=1
 while b%p==0:b//=p;v-=1
 return v

def gate(X,b,a,Y,g,v0):
 u=X-4;t=F(1,X+Y);h=F(X,X+Y);w=F(1,u+a+1);v=F(1,v0+b+1);eta=1/(h/w+(1-h)/v)
 Gi=1/(1-t-w);Go=1/(1-t-v);ci=1/(1-2*w);co=1/(1-2*v);c=1/(1-w-v)
 L=Gi+X*ci+a*c;Lam=L-3*ci;D=(1-t-w)*(w+t-2*t*eta/(1+eta));U=(1-2*t)*t/(1+eta)+(w-t)**2;W=(1-2*t)*t/(1+eta)+(v-t)**2
 Q=(1-t-w)*(h+(1-h)*w/(1-t));A=Q-X*U;ds=1/L-A;s0=D-U-A-3*ci/L**2
 K=c*c/((Go+b*c+2*v0*co)*L**2);H=a*F(X-2*b,X) # low density, codegree >=0
 Bc=s0-(1-F(2,X))*ds-K*H
 if ds<=0:return ('strict-margin-input-failure',0)
 if s0<=0 or 3*Bc<s0:return ('trace-or-row',0)
 # trace inequality, independent of weights
 if X*s0<(X-1)*ds+K*a*(X-b):return ('trace',0)
 upper=ub(X)
 if ds>upper*s0 and ds>2*upper*Bc:return ('cover',0)
 # pole transfer in A71, A57; finite prime set includes all primes for z<r
 go=Go+b*c+v0*co;gi=Lam-ci
 ps=set(factors(Go.denominator))|set(factors(c.denominator))|set(factors(co.denominator))|set(factors(co.numerator))
 for p in sorted(ps):
  z,r=val(go,p),val(co,p)
  if z>=r:continue
  gam,al,la=val(c,p),val(ci,p),val(Lam,p);m=min(val(D,p),val(U,p),val(Q,p));ex=2*gam-z;C=max(al+(p==2),la)
  if val(gi,p)<min(al,ex) and val(D,p)<-val(gi,p):return ('diagonal-pole',p)
  if ex>C:
   j=m+al-C
   if val(W,p)<-2*z+min(r,2*gam+j):return ('W-pole',p)
 return ('survive',0)

if __name__=='__main__':
 cnt=Counter()
 for line in open(sys.argv[1]):
  x=tuple(map(int,line.split()));s,p=gate(*x);cnt[s]+=1
  if p: print(*x,p,s)
  assert s not in ('survive','strict-margin-input-failure'), (s,x)
 print(cnt,file=sys.stderr)
 assert cnt == Counter({'cover':74228,'trace-or-row':41164,'W-pole':252,'diagonal-pole':11})
