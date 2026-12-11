#!/usr/bin/env python3
"""Pure rational certificate for weighted reciprocal-degree cut packing at p_min >= 5.
The analytic graph reductions are in weighted-reciprocal-five-agent10.md.
No external libraries, topology census, numerical solver or sampling.
"""
from fractions import Fraction as F
from math import comb
from itertools import product, combinations_with_replacement
class Poly:
    def __init__(self,x=0):
        self.c={k:F(v) for k,v in x.items() if v} if isinstance(x,dict) else ({(0,0):F(x)} if x else {})
    def __add__(self,o):
        o=o if isinstance(o,Poly) else Poly(o); d=self.c.copy()
        for k,v in o.c.items():d[k]=d.get(k,0)+v
        return Poly(d)
    __radd__=__add__
    def __neg__(self):return Poly({k:-v for k,v in self.c.items()})
    def __sub__(self,o):return self+(-o)
    def __rsub__(self,o):return -self+o
    def __mul__(self,o):
        o=o if isinstance(o,Poly) else Poly(o);d={}
        for (i,j),a in self.c.items():
            for (k,l),b in o.c.items():d[i+k,j+l]=d.get((i+k,j+l),0)+a*b
        return Poly(d)
    __rmul__=__mul__
    def __pow__(self,n):
        r=Poly(1)
        for _ in range(n):r=r*self
        return r
    def __truediv__(self,d):return self*F(1,d)
    def bernstein(self):
        n=max(i for i,j in self.c);m=max(j for i,j in self.c)
        b=[sum(v*F(comb(i,k),comb(n,k))*F(comb(j,l),comb(m,l))
               for (k,l),v in self.c.items() if k<=i and l<=j)
           for i,j in product(range(n+1),range(m+1))]
        return (n,m),b
# Two exact normalized-star inequalities; affine endpoint reduction in alpha.
Z=Poly({(1,0):1});W=Poly({(0,1):1});x=Z/4;y=Z*W/4
rho=F(16651,73260);lam=F(19147,73260);c=F(10,9)
D={};M={};beta={}
mins={5:[F(1,60),F(91,1536),F(731,23040),F(7,192)],6:[F(1,360),F(173,3072),F(139,5120),F(17,768)]}
for h,K in [(5,F(2,3)),(6,F(7,10))]:
    beta[h]=c/h;M[h]=F(7,15)+3*beta[h]/5
    D[h]=1+beta[h]-K*F(49,48)
    for (k,l),expected in zip(product([F(3,4),F(4,3)],repeat=2),mins[h]):
        R=1-k*x-l*y;C=F(1,2)-5*R/18;B=beta[h]*R
        P=K*(x*x+y*y)*(1-x*y)**2-C*(x+y-2*x*y)**2-(M[h]-B)*x*y*(2-x-y)*(1-x*y)+beta[h]*(k+l)*x*y*(1-x*y)**2
        assert all(i>=2 for i,j in P.c)
        P=Poly({(i-2,j):16*a for (i,j),a in P.c.items()})
        deg,coeff=P.bernstein()
        assert deg==(4,4) and len(coeff)==25 and min(coeff)==expected>0
        print('h',h,'corner',k,l,'Bernstein minimum',min(coeff),'PASS')
assert D=={5:F(13,24),6:F(2033,4320)}
assert M=={5:F(3,5),6:F(26,45)}
assert F(1,5)+F(5,18)==F(43,90)
assert lam>F(43,450) and 3*lam>F(43,90) and 3*lam>2*lam-rho
# For quotient clusters: j>=max(6,r*m) gives A_X>=1.
for r,t,b,mmax in [(3,F(6,7),F(1,7),7),(5,F(1,6),F(1,15),4)]:
    assert t-b*(mmax+1-2)<=0
    for m in range(1,mmax+1):
        target=t-b*(m-2);assert target<=1
        pmax=(r-2)*m+2
        if pmax>=5:assert (1+t*m)/pmax>=target
        for j in range(2,max(6,r*m)):
            if j<=5 and j*(6-j)>r*m:continue
            pmax=min(j-1+r*m,j*(j-1)+r*m-5*(j-1));assert pmax>=5
            assert F(j*j,j*(j-1)+r*m)+t*F(m,pmax)>=target
    print('r',r,'weighted cluster',t,b,'intercept',t+2*b,'PASS')
# r=4 run packing. Large nodes j>=4; size-two nodes have both p=5.
t=F(43,103);v=(1+3*t)/8;h=(1-t)/32
m=3
while v-h*(m-3)>0:
    target=v-h*(m-3);assert target<=1
    for j in range(2,max(6,4*m)):
        if j<=5 and j*(6-j)>4*m:continue
        assert F(j*j,j*(j-1)+4*m)+t*F(m,j-1+4*m)>=target
    m+=1
assert 3*(6-3)>8
for j in range(4,8):assert F(j*j,j*(j-1)+8)>=F(4,5)
sm=(1+2*t)/6;Lg=F(4,5);pair=F(2,5)*(1+t)
assert t>=sm
lc=1-h+2*sm-3*t;bc=v+h+2*sm-3*t;xc=Lg+2*sm-3*t;pc=pair-t
const=t+2*lc+2*(t-sm)+2*h
assert (lc,bc,xc,pc,const)==(F(281,824),-F(281,824),F(82,515),F(77,515),F(140,103))
print('r4 weighted run',t,'coefficients',lc,bc,xc,pc,'intercept',const,'PASS')
# T2 <= A-1, T3 <= (7/6)(A-1), T4 <= (103/43)(A-1), T5 <= 6A-9/5.
Y=c*(F(1,6)+F(7,72)+F(103,860))
assert Y==F(5939,13932)
root=F(5,72);entrance=1+lam+F(1,30)
c5=Y-D[5];c6=Y+F(2,9)-D[6]
I5=-M[5]-Y+entrance+root;I6=-M[6]-Y-F(1,15)+entrance+root
wt=c6/(c6-c5);assert wt==F(99143,163443) and 0<wt<1
assert wt*c5+(1-wt)*c6==0
slope=wt*(beta[5]-rho)+(1-wt)*(beta[6]-rho);intercept=wt*I5+(1-wt)*I6
assert (slope,intercept)==(-F(705314059,35921502540),F(535255313,1670767560))
assert slope<0 and 17*slope+intercept==-F(137814221,10263286440)<0
print('all q>=17 convex weight',wt,'slope',slope,'intercept',intercept,'gap at 17',17*slope+intercept,'PASS')
# No low cut: baseline 6, T5 <= 6A-9/5 and root charge 1/90.
assert F(2,9)-D[6]<0
for q in range(10,17):
    gap=(beta[6]-rho)*q-M[6]+(F(2,9)-D[6])*F(q,q-1)-F(1,15)+entrance+F(1,90)
    assert gap<0
    print('no low cut q',q,'gap',gap,'PASS')
# Low cut at q<17: quotient path, two leaves of size >=6, <=4 other vertices.
assert all(j*(6-j)>4 for j in range(2,6))
assert all(j*(6-j)>6 for j in range(2,5))
for q in range(12,17):
    W5=c*(1-F(2,q-1))*(F(1,6)+F(1,12)+F(min(q-11,3),20))
    gap=(beta[5]-rho)*q-M[5]-2*D[5]+W5+entrance+root
    assert gap<0
    print('low cut q',q,'gap',gap,'PASS')
def comps(n,k):
 if k==1:yield (n,);return
 for i in range(n+1):
  for p in comps(n-i,k-1):yield (i,)+p
def eval_q(q):
 ps=list(range(5,q));pairs=list(combinations_with_replacement(range(len(ps)),2))
 def share(p):
  a=F(1,p);r=(1-a)/(1-a-F(1,5));return 1/(1+(p-1)*r)
 coeff=[]
 for i,j in pairs:
  p,p2=ps[i],ps[j];R=1-F(1,p)-F(1,p2);C=F(1,2)-5*R/18;B=2*R/9
  x,y=share(p),share(p2);l=(x+y-2*x*y)/(1-x*y)
  cn=max(0,p+p2-q);U=min((1+R)/(1+(cn+1)*R),F(q-1)/(q-1+4*R))
  coeff.append((C*(l+U)+B,-C*l*U,l,U))
 order=sorted(range(len(pairs)),key=lambda k:coeff[k][0],reverse=True)
 profiles=0;counts=0;feas=0;best=None;worst=None
 for ns in comps(q,len(ps)):
  if sum(p*n for p,n in zip(ps,ns))%2:continue
  if not ns[0]:continue
  profiles+=1;res=[p*n for p,n in zip(ps,ns)];ms=[0]*len(pairs)
  caps=[ns[i]*ns[j] if i!=j else ns[i]*(ns[i]-1)//2 for i,j in pairs]
  def rec(k):
   nonlocal counts,feas,best,worst
   if k==len(pairs):
    if any(res):return
    counts+=1
    lo=sum(c[2]*m for c,m in zip(coeff,ms));hi=sum(c[3]*m for c,m in zip(coeff,ms))
    if not lo<=q-1<=hi:return
    feas+=1;remain=q-1-lo
    J=sum((c[0]*c[2]+c[1])*m for c,m in zip(coeff,ms))
    for i in order:
     c=coeff[i];v=min(remain,(c[3]-c[2])*ms[i]);J+=c[0]*v;remain-=v
    assert remain==0
    gap=J-sum(F(n,p) for n,p in zip(ns,ps))-rho*q+1+lam+F(1,30)+F(1,90)
    if best is None or gap>best:best=gap;worst=(ns,tuple(ms))
    return
   i,j=pairs[k];cap=min(caps[k],res[i]//2 if i==j else min(res[i],res[j]))
   if cap<0:return
   for m in range(cap+1):
    ms[k]=m;res[i]-=m;res[j]-=m
    if all(res[v]<=sum(caps[h]*((a==v)+(b==v)) for h,(a,b) in enumerate(pairs) if h>k) for v in range(len(ps))):rec(k+1)
    res[i]+=m;res[j]+=m
  rec(0)
 assert best is not None and best<0
 print(q,'profiles',profiles,'pair count cases',counts,'Foster feasible',feas,'worst',worst,'gap',best,float(best),'PASS',flush=True)
for q in range(6,10):eval_q(q)
