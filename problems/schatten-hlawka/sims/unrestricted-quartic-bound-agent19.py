#!/usr/bin/env python3
"""Exact rational certificate for C_4 <= 357/200 from weighted and unweighted quartic supports.
All accepted tetrahedra are verified with Fraction arithmetic; floats only choose candidate certificates.
"""
from fractions import Fraction as F
from itertools import combinations
from math import ceil
from functools import lru_cache

C=F(357,200); S0=F(47,100); K=3*S0-1
# Coordinates u=a-b, v=b-c, w=s-a. Domain is 2u+v+3w<=K.
V=((F(0),F(0),F(0)),(K/2,F(0),F(0)),(F(0),K,F(0)),(F(0),F(0),K/3))
@lru_cache(None)
def lengths(p):
    u,v,w=p;c=(1-u-2*v)/3;b=c+v;a=b+u;s=a+w
    assert a>=b>=c>0 and s>=a and s<=S0
    return a,b,c,s
@lru_cache(None)
def target(p):return 2-(1-lengths(p)[3])/C

def coeff(r):
    al=(4*r*r+2*r+1)/(r*r-r+1)
    be=(4*r**5-6*r**4+5*r**3-8*r*r+6*r+2)/(9*r**3*(r*r-r+1))
    assert al>0 and be>0
    return al,be
supports=[(F(j,100),k,*coeff(F(j,100))) for j in range(1,101) for k in (2,3)]
fsupports=[(float(al),float(be),k) for r,k,al,be in supports]

def unweighted(p,sup):
    _,k,al,be=sup;l=lengths(p);return al*sum(l[i]**4 for i in range(4) if i!=k)+be*l[k]**4

def weighted(p):return 1+lengths(p)[3]**4

def weights(p):return tuple(1-x for x in lengths(p)[:3])

@lru_cache(None)
def flengths(p):return tuple(float(x) for x in lengths(p))

def exact_unweighted(T,j):return all(27*unweighted(p,supports[j])<=target(p)**4 for p in T)

def exact_weighted(T):return all(8*weighted(p)<=target(p)**4 for p in T)

def combined(T,j,rho,t,q):
    # rho, 1-rho are nonnegative multipliers; t,q are unweighted and weighted tangency points.
    h=min(4*(rho*q[i]**3+(1-rho)*t[i]**3) for i in range(3))
    assert h>0
    return all(rho*weighted(p)+(1-rho)*unweighted(p,supports[j])+3*sum(rho*q[i]**4*weights(p)[i]+(1-rho)*t[i]**4 for i in range(3))<=h*target(p) for p in T)

def certify(T):
    if exact_weighted(T):return 'w'
    # Choose the best few unweighted supports by maximum vertex violation.
    lls=[flengths(p) for p in T]; targets=[float(target(p))**4 for p in T]
    L4=[tuple(x**4 for x in l) for l in lls];tot=[sum(l) for l in L4]
    def gap(j):
        al,be,k=fsupports[j]
        return max(27*(al*(tot[i]-L4[i][k])+be*L4[i][k])-targets[i] for i in range(4))
    j=min(range(len(supports)),key=gap)
    if gap(j)<1e-10 and exact_unweighted(T,j):return 'u'
    # Pick best support at centroid and use a grid of mixture multipliers.
    l=[sum(a[i] for a in lls)/4 for i in range(4)];l4=[x**4 for x in l]; tot4=sum(l4)
    U=[al*(tot4-l4[k])+be*l4[k] for al,be,k in fsupports]
    js=sorted(range(len(supports)),key=lambda j:U[j])[:3]
    if j not in js:js.append(j)
    w=[1-l[i] for i in range(3)];W=1+l[3]**4
    for j in js:
        u=U[j]
        def obj(r):
            c=[r/wi**3+1-r for wi in w];v=sum(ci**(-1/3) for ci in c)
            return v**3*(r*W+(1-r)*u)
        # Golden search, including endpoints, only selects a rational candidate.
        lo,hi=0.,1.;phi=(5**.5-1)/2
        for _ in range(30):
            x=hi-phi*(hi-lo);y=lo+phi*(hi-lo)
            if obj(x)<obj(y):hi=y
            else:lo=x
        rf=min([0.,1.,(lo+hi)/2],key=obj)
        r=F(round(rf*10000),10000);rf=float(r)
        cs=[rf/wi**3+1-rf for wi in w];vs=[ci**(-1/3) for ci in cs];v=sum(vs)
        B=(v**3*(rf*W+(1-rf)*u))**.25
        ts=[B*z/v for z in vs]
        t=tuple(F(ceil(z*100000),100000) for z in ts);q=tuple(F(ceil(ts[i]/w[i]*100000),100000) for i in range(3))
        # Fast screening before exact checks. All actual acceptance is exact.
        tf=[float(z) for z in t];qf=[float(z) for z in q];h=min(4*(rf*qf[i]**3+(1-rf)*tf[i]**3) for i in range(3));al,be,k=fsupports[j]
        if all(rf*(1+ll[3]**4)+(1-rf)*(al*(tot[i]-L4[i][k])+be*L4[i][k])+3*sum(rf*qf[z]**4*(1-ll[z])+(1-rf)*tf[z]**4 for z in range(3))<=h*float(target(T[i]))+1e-12 for i,ll in enumerate(lls)) and combined(T,j,r,t,q):return 'm'
    return None

# Weighted bound covers s>=S0: exact fourth-power comparison at S0 and monotone ratio.
assert 8*(1+S0**4)<(2-(1-S0)/C)**4
stack=[(V,0)];counts={'w':0,'u':0,'m':0};nodes=0;depth=0
while stack:
    T,d=stack.pop();nodes+=1;depth=max(depth,d)
    c=certify(T)
    if c:
        counts[c]+=1;continue
    assert d<36, ('subdivision depth exceeded',T)
    # Longest edge in actual norm-coordinate Euclidean metric; exact choice irrelevant to coverage.
    i,j=max(combinations(range(4),2),key=lambda ij:sum((lengths(T[ij[0]])[k]-lengths(T[ij[1]])[k])**2 for k in range(4)))
    M=tuple((T[i][k]+T[j][k])/2 for k in range(3));U=list(T);U[i]=M;Q=list(T);Q[j]=M
    stack.append((tuple(U),d+1));stack.append((tuple(Q),d+1))
    if nodes%1000==0:print(nodes,counts,'depth',depth,flush=True)
assert nodes==2*sum(counts.values())-1
print('PASS',nodes,counts,'max depth',depth)
