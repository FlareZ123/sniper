#!/usr/bin/env python3
"""Exact 55,511-element unrestricted NCI certificate. Standard library only."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from math import comb, factorial

q=49; v=q*q; b=q*(q+1); r=q+1; h=21
D=36; N=129; H=139; scale=1<<20
Q=1<<40; SUMQ=1<<64
triples=[(3,7,9),(0,1,4),(3,5,8),(4,6,9),(1,5,7),(0,6,7),
         (0,5,9),(2,5,6),(1,2,9),(1,3,6),(2,3,4),(0,2,8)]
used=[e for tr in triples for e in combinations(tr,2)]
assert len(used)==len(set(used))==36
edges=[e for e in combinations(range(10),2) if e not in set(used)]+triples
edges[0]+=tuple(range(10,25))
assert len(edges)==h and sum(len(e)-1 for e in edges)==q-1
assert all(len(set(e)&set(f))<=1 for e,f in combinations(edges,2))
W=Counter(sum(x in e for e in edges)-1 for x in range(q))
assert W==Counter({-1:24,0:15,4:7,5:2,6:1})
assert sum(a*p for a,p in W.items())==h-1

def ceilf(x): return -(-x.numerator//x.denominator)
L=sum((F(2,(2*i+1)*3**(2*i+1)) for i in range(22)),F(0))+F(2,45*3**45)*F(9,8)
assert L<1
@lru_cache(None)
def power2_upper(z):
    z=F(z); m=z.numerator//z.denominator; u=z-m
    if not u: return F(2**m) if m>=0 else F(1,2**(-m))
    t=u*L; term=ans=F(1)
    for j in range(1,19):
        term=term*t/j; ans+=term
    ans+=F(2,factorial(19))
    ans=F(ceilf(ans*(1<<48)),1<<48)
    return ans*2**m if m>=0 else ans/2**(-m)

sd={(0,0):1}; jd={(0,0,0,0):1}
for a,p in sorted(W.items(),key=lambda z:z[1]):
    sn=defaultdict(int); jn=defaultdict(int)
    for i in range(p+1):
        C=comb(p,i)
        for (x,w),n in sd.items(): sn[x+i,w+a*i]+=C*n
        for j in range(p-i+1):
            cc=C*comb(p-i,j)
            for (x,y,w,z),n in jd.items(): jn[x+i,y+j,w+a*i,z+a*j]+=cc*n
    sd,jd=sn,jn
single=[0]*(q+1); single_all=[0]*(q+1)
joint=defaultdict(int); joint_all=defaultdict(int)
for (x,w),n in sd.items():
    single_all[x]+=n
    if -1<=w<=h: single[x]+=n
for (x,y,w,z),n in jd.items():
    joint_all[x,y]+=n
    if -1<=w<=h and -1<=z<=h and -1<=w+z<=h: joint[x,y]+=n
assert all(single_all[x]==comb(q,x) for x in range(q+1))
assert all(joint_all[x,y]==comb(q,x)*comb(q-x,y) for x in range(q+1) for y in range(q+1-x))
del sd,jd,sn,jn
sp=(-506725,506724,-76154)
jp=[(-519216,519215,-79277,-114580),
    (-368236,368235,-79277,36400),
    (-374948,371367,-80172,36848),
    (-535692,451740,-100265,36848)]
def ps(x):
    a,c,d=sp; return F(a+c*x+d*x*(x-1),scale)
def pj(j,x,y):
    a,c,d,g=jp[j]; return F(a+c*(x+y)+d*(x*(x-1)+y*(y-1))+g*x*y,scale)
def es(t):
    a,c,d=sp; return F(a*b+c*r*t+d*t*(t-1),scale)
def ej(j,s,t):
    a,c,d,g=jp[j]; return F(a*b+c*r*(s+t)+d*(s*(s-1)+t*(t-1))+g*s*t,scale)
assert all(single[x]*power2_upper(ps(x))<=single_all[x] for x in range(q+1))
assert all(joint[x,y]*power2_upper(pj(j,x,y))<=joint_all[x,y] for j in range(len(jp))
           for x in range(q+1) for y in range(q+1-x))
print("exact local bounds PASS",flush=True)
rest=v-D*q
U=[ceilf(Q*power2_upper(ps(x))) for x in range(q+1)]
poly=[comb(q,x)*U[x] for x in range(q+1)]
P=[1]
for _ in range(D):
    T=[0]*min(len(P)+q,H+1)
    for x,a in enumerate(P):
        for y in range(min(q,len(T)-x-1)+1): T[x+y]+=a*poly[y]
    P=T
sceil=sum(ceilf(SUMQ*F(sum(a*comb(rest,t-x) for x,a in enumerate(P[:t+1])
                          if t-x<=rest),Q**D)*power2_upper(-es(t))) for t in range(N,H+1))
assert sceil==9754044555998395649
print("single",sceil,flush=True)

def mode(n,a,b,c):
    p=(a,b,c); m=[0,0,0]
    for _ in range(n):
        i=0
        for j in (1,2):
            if p[j]*(m[i]+1)>p[i]*(m[j]+1): i=j
        m[i]+=1
    assert sum(m)==n
    assert all(m[i]==0 or p[i]*(m[j]+1)>=p[j]*m[i] for i in range(3) for j in range(3))
    return m
xy=[(x,y,q-x-y) for x in range(q+1) for y in range(q+1-x)]
coeff=[[comb(q,x)*comb(q-x,y)*ceilf(Q*power2_upper(pj(j,x,y))) for x,y,z in xy]
       for j in range(len(jp))]
pairs=[(s,t) for t in range(1,N) for s in range(1,t+1) if s+t>H]
assert len(pairs)==3481
jceil=0
for ix,(s,t) in enumerate(pairs):
    a,b0,c=s,t,v-s-t; m=mode(rest,a,b0,c)
    assert all(m0<=p for m0,p in zip(m,(a,b0,c)))
    common_num=comb(rest,m[0])*comb(rest-m[0],m[1])
    common_den=Q**D*a**(a-m[0])*b0**(b0-m[1])*c**(c-m[2])
    ax=[a**x for x in range(q+1)]; by=[b0**y for y in range(q+1)]; cz=[c**z for z in range(q+1)]
    powers=[ax[x]*by[y]*cz[z] for x,y,z in xy]
    bounds=[]
    for j in range(len(jp)):
        val=sum(p*w for p,w in zip(powers,coeff[j]))
        bounds.append(F(val**D*common_num,common_den)*power2_upper(-ej(j,s,t)))
    jceil+=ceilf(SUMQ*min(bounds))
    if ix%1000==0: print("pairs",ix,"/",len(pairs),flush=True)
assert jceil==5615966734559506595
assert sceil+jceil<SUMQ
order=v+(h+1)*(b-D)+2
assert order==55511
print("PASS",order,sceil,jceil,SUMQ,flush=True)
