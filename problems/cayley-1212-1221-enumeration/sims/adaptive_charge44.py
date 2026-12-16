"""Exact rational certificate for Agent 44's refinement of the adaptive packet potential.

This keeps the analytic interval/tail checker of A36's adaptive_charge126.py
and replaces only the rational potential matrix and lambda. No floating point
is used in any acceptance test. Python 3 standard library only.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product

# Type 0 is exterior; D0,D1,D2 then U0,U1,U2.
D=(F(25,23),F(19,16),F(14,11))
U=tuple(1/x for x in D)
rec=(F(0),)+U+D
tri=(0,12713,2308,0,65435,106210,149168,
     24820,14911,12713,75518,113865,155222,
     4507,2308,67194,107309,150267,
     0,65435,106210,149168,
     117344,152017,192851,
     184108,227147,
     265083)
P=[[F(0) for _ in range(7)] for _ in range(7)]
for (i,j),v in zip(((i,j) for i in range(7) for j in range(i,7)),tri):
    P[i][j]=P[j][i]=F(v,1000000)
assert P[0][0]==0 and all(P[i][j]>=0 and P[i][j]==P[j][i]
                          for i,j in product(range(7),repeat=2))
LAM=F(7869,10000)
R0=F(4096)
scale=1<<60

@lru_cache(None)
def log_bounds_unit(x):
    assert 1<=x<=2
    z=(x-1)/(x+1); z2=z*z; power=z; s=F(0)
    for k in range(40):
        s+=power/(2*k+1); power*=z2
    lo=2*s; hi=lo+2*power/(81*(1-z2))
    return lo,hi

@lru_cache(None)
def log_bounds(x):
    assert x>=1
    k=0
    while x>2:
        x/=2; k+=1
    lo,hi=log_bounds_unit(x); l2,h2=log_bounds_unit(F(2))
    lo+=k*l2; hi+=k*h2
    return (F(lo.numerator*scale//lo.denominator,scale),
            F((hi.numerator*scale+hi.denominator-1)//hi.denominator,scale))

@lru_cache(None)
def phi_lo(r):
    return log_bounds(1+r)[0]+r*log_bounds(1+1/r)[0]

@lru_cache(None)
def edge_hi(u,v,r):
    if r>=u/v:
        return u+v*log_bounds(v*(1+r)/(u+v))[1]
    return r*(v+u*log_bounds(u*(1+r)/((u+v)*r))[1])

nend=0; ntangent=0; nsplit=0; maxdepth=0; minmargin=None

def accept(value):
    global minmargin
    assert value<=0, ('failed exact scalar inequality',str(value))
    m=-value
    minmargin=m if minmargin is None else min(minmargin,m)

def check_local(i,j,k,lo,hi):
    global nend,ntangent,nsplit,maxdepth
    u=max(D[k],rec[j]); v=max(U[k],rec[i])
    x=P[i][4+k]-P[i][j]; y=P[j][1+k]-P[i][j]
    def fhi(r):
        return edge_hi(u,v,r)+x+y*r-LAM*phi_lo(r)
    def derivative(r):
        l,h=log_bounds(1+1/r)
        z=v/(1+r)+y
        return z-LAM*h,z-LAM*l
    def endpoint(r):
        global nend
        nend+=1; accept(fhi(r))
    def concave(a,b,depth=0):
        global ntangent,nsplit,maxdepth
        assert a>=u/v and v>LAM and a>=LAM/(v-LAM)
        maxdepth=max(maxdepth,depth)
        if derivative(a)[1]<=0:
            endpoint(a); return
        if derivative(b)[0]>=0:
            endpoint(b); return
        m=(a+b)/2; l,h=derivative(m)
        upper=fhi(m)+max(F(0),l*(a-m),h*(b-m))
        if upper<=0:
            ntangent+=1; accept(upper); return
        assert depth<24, ('tangent subdivision depth',i,j,k,a,b)
        nsplit+=1; concave(a,m,depth+1); concave(m,b,depth+1)
    switch=u/v
    if lo<switch:
        end=min(hi,switch)
        assert LAM*(1+lo)>=u
        endpoint(lo); endpoint(end); lo=end
    if lo>=hi: return
    assert lo>=switch
    if v<=LAM:
        endpoint(lo); endpoint(hi); return
    inflect=LAM/(v-LAM)
    if lo<inflect:
        end=min(hi,inflect); endpoint(lo); endpoint(end); lo=end
    if lo<hi:
        concave(lo,hi)

for i,j in product(range(7),repeat=2):
    for k,(lo,hi) in enumerate(((F(1),F(4)),(F(4),F(20)),(F(20),R0))):
        check_local(i,j,k,lo,hi)
    u=max(D[-1],rec[j]); v=max(U[-1],rec[i])
    x=P[i][6]-P[i][j]; y=P[j][3]-P[i][j]
    assert R0>=u/v and y<=0 and y+max(F(0),v-LAM)/(1+R0)<=0
    accept(edge_hi(u,v,R0)+x+y*R0-LAM*phi_lo(R0))

print('candidate adaptive packet analytic tree certificate PASS')
print('147 ordered-state/class inequalities; 49 unbounded tails')
print('endpoint checks',nend,'tangent checks',ntangent,'splits',nsplit,'max depth',maxdepth)
print('minimum certified slack (diagnostic)',float(minmargin))
print('K <=',LAM/2,'27 K^2 <=',27*(LAM/2)**2)
