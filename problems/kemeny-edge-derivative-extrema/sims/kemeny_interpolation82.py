#!/usr/bin/env python3
"""Independent exact integer DP and Newton-binomial positivity certificates."""
from fractions import Fraction as Q
from itertools import product
from math import lcm
from kemeny_strict_blocks82 import prefix,Lscore

def upper_dp(k,d):
    slots=[1]*d+[0]*(k-1-d)
    opts=[]
    for adj in slots:
        row=[]
        for e in range(2,k-1+adj):
            c=2*adj+max(0,d+e-k+2*(1-adj))
            row.append((e,e*min(Q(k,4),Q(2,c)) if c else e*Q(k,4)))
        opts.append(row)
    scale=lcm(*(x.denominator for row in opts for _,x in row))
    m={0:0}
    for row in opts:
        nxt={}
        for x,v in m.items():
            for e,c in row:
                value=v+int(c*scale)
                nxt[x+e]=max(nxt.get(x+e,-1),value)
        m=nxt
    return {i:Q(v,scale) for i,v in m.items()}

def check_scalar():
    count=0; margin=None
    for k in range(3,16):
        assert prefix(k,100)>Q(k,2)
        if k<5: continue
        dp={d:upper_dp(k,d) for d in range(2,k)}
        for s in range(2*k,k*(k-1)+1,2):
            for t in range(0,100,2):
                if t==0 and k<=6: continue
                q=s+t; K=Q(k,4)
                bounds=[min(Q(q-d,q*q)*(row[s-d]+t*K),K*Q(q-d,q)**2) for d,row in dp.items() if s-d in row]
                if not bounds: continue
                value=(prefix(k,t) if t else max(Lscore(k,r) for r in range(1,k)))-(2*max(bounds)-Q(1,k))
                assert value>0,(k,s,t,value)
                count+=1; margin=value if margin is None else min(margin,value)
    assert (count,margin)==(22534,Q(947,11858))
    print('PASS independent scaled-integer DP',count,margin,flush=True)

def S(x):
    p=4*x**3-x; assert p%3==0
    return p//3

def E(N,r):
    return S(N+r*(r-1)//2)-S(r*(r+1)//2)+r**3

def I(N,r,j):
    return E(N,r)+j*(4*N*N+4*N*r*r-5*r**3-10*r*r-8*r-3)

def P(r,l,j,d,case):
    N=r+l; s=2*N+r*(r-1)+2*j
    rr,jj=(r,j-d+1) if case=='A' else (r-1,r-d+j)
    return d*r*(I(N,r,j)-I(N-1,rr,jj))-r*(s-d)**2-d*r*(s-3*d+1)-d*j*(r-j)*(4*r*(l-1)+1)

def diffs(v):
    out=[]
    while v:
        out.append(v[0]); v=[y-x for x,y in zip(v,v[1:])]
    return out

def newton_grid(fn,degree,dim):
    # Polynomial degree in each variable <= degree.  The tensor finite differences
    # are the coefficients in the product of falling-binomial bases.
    space=range(degree+1)
    grid={a:fn(*a) for a in product(space,repeat=dim)}
    for j in range(dim):
        for a in product(space,repeat=dim-1):
            keys=[a[:j]+(i,)+a[j:] for i in space]
            for key,v in zip(keys,diffs([grid[k] for k in keys])): grid[key]=v
    return grid

def check_interp():
    cases=[lambda a,b,c,t:P(2+b+a+c,2+t,1+b+a,2+b,'A'),lambda a,b,c,t:P(3+b+c,1,1+b,2+b,'A'),lambda a,b,c,t:P(2+a+b+c,1+t,a,2+a+b,'B')]
    for f,constant,terms in zip(cases,[194,92,104],[126,26,143]):
        c=newton_grid(f,8,4)
        assert min(c.values())>=0 and c[(0,)*4]==constant and sum(x>0 for x in c.values())==terms
        print('PASS independent binomial-basis orthant',terms,constant,flush=True)
    identities=[(lambda N,r:E(N,r+1)-E(N,r)-r*(4*N*N+4*N*r*r-5*r**3-10*r*r-8*r-3),6,2), (lambda N,r:E(N,r)-E(N-1,r)-(2*N+r*(r-1)-1)**2,6,2), (lambda n:I(n-1,n-2,n-3)-(n-2)*(n*n+1)-n*(n-3)*(n-2),6,1)]
    for fn,d,v in identities:
        assert not any(newton_grid(fn,d,v).values())

def A(k): return 12*k**4-12*k**3-72*k*k+36*k-28
def B(k): return 12*k**5+24*k**4-24*k**3-28*k*k+72*k-56
def C(k): return 3*k**7+3*k**6-6*k**5-12*k**4+21*k**3-3*k*k-18*k+12
def quartic(k,b): return 16*b**4+32*(k*k-1)*b**3+A(k)*b*b-B(k)*b-C(k)

def check_threshold():
    # Quartic formula for consecutive-core scores, equality of cleared polynomials.
    def numerator(k,b):
        q=k*(k-1)+2*b; q1=q+2*(k-1)
        def N(k,b,q): return 6*b*q*q-12*b*b*q+2*b*(4*b*b-1)-6*q*q+9*q+6*(k-1)**3
        return N(k+1,b-1,q1)*q*q-N(k,b,q)*q1*q1-2*(k-1)*quartic(k,b)
    assert not any(newton_grid(numerator,12,2).values())
    for f,d in [(B,5),(C,7)]:
        c=diffs([f(2+i) for i in range(d+1)]); assert c[0]>0 and min(c)>=0
    tests=[(lambda k:B(k+1)-B(k),5),(lambda k:B(k+1)*(k*k-1)-B(k)*((k+1)**2-1),7),(lambda k:A(k)*B(k+1)-A(k+1)*B(k),9),(lambda k:C(k+1)*B(k)-C(k)*B(k+1),12)]
    for f,d in tests:
        c=diffs([f(6+i) for i in range(d+1)]); assert c[0]>0 and min(c)>=0
    for k,b in [(2,2),(3,4),(4,5),(5,7),(6,9)]:
        assert quartic(k,b)<0<quartic(k,b+1)
    print('PASS strict single-crossing certificate',flush=True)

if __name__=='__main__':
    check_scalar(); check_interp(); check_threshold()
