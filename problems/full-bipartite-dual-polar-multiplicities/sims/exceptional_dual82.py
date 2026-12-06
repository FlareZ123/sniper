#!/usr/bin/env python3
"""Exact certificates for all-rank root counts of exceptional dual-polar polynomials.
Uses only the Python standard library. See exceptional-root-counts-agent82.md
for the analytic reductions (finite certificates alone are not all-rank tests).
"""
from fractions import Fraction as F

# Integer/Rational polynomial utilities, ascending powers.
def add(p, r):
    out = [F(0)]*max(len(p), len(r))
    for i, x in enumerate(p): out[i] += x
    for i, x in enumerate(r): out[i] += x
    return out

def scale(p, x): return [x*y for y in p]
def mul(p, r):
    out = [F(0)]*(len(p)+len(r)-1)
    for i, x in enumerate(p):
        for j, y in enumerate(r): out[i+j] += x*y
    return out
def shift(p, s):
    out = [F(0)]
    for a in reversed(p): out = add(mul(out, [s,1]), [a])
    return out
def val(p, x):
    out = F(0)
    for a in reversed(p): out = a+x*out
    return out
def polys(q,E,D):
    R = [[1], [E-1,1]]
    for d in range(2,D+1):
        a=(E-1)*q**(d-1); b=(q**(d-1)-1)*(1+E*q**(d-2))
        R.append(add(mul([a,1],R[-1]),scale(R[-2],b)))
    return R[:D+1]
def rem(p,r):
    p=list(map(F,p)); r=list(map(F,r))
    while len(p)>=len(r):
        c,k=p[-1]/r[-1],len(p)-len(r)
        for i,x in enumerate(r):p[i+k]-=c*x
        while p and not p[-1]:p.pop()
    return p
def sturm_count(p):
    s=[p,[i*p[i] for i in range(1,len(p))]]
    while True:
        r=rem(s[-2],s[-1])
        if not r:break
        s.append(scale(r,-1))
    assert len(s[-1])==1, "not squarefree"
    pos=[1 if a[-1]>0 else -1 for a in s]
    neg=[x*(-1)**(len(a)-1) for a,x in zip(s,pos)]
    changes=lambda signs:sum(a!=b for a,b in zip(signs,signs[1:]))
    return changes(neg)-changes(pos)

# 1. Continued-fraction sign certificates.
# q,E,C, crossing index j=k+offset, baseline ranks d=k+r, depth,
# sign(ell_j*u_(j+1) - b_(j+1)); k>=2 throughout the uniform checks.
CASES=[(2,4,F(5),1,(3,4),3,1), (3,3,F(9,2),1,(3,4),3,1),
       (4,2,F(15,4),1,(3,4),3,1), (2,2,F(3),2,(9,10),4,-1)]

def pivot_expr(q,E,C,o,r,depth):
    # t=q^k. a_(k+h)=(E-1)q^(h-1)t;
    # b_(k+h)=(q^(h-1)t-1)(1+E*q^(h-2)t).
    a=lambda h: (E-1)*F(q)**(h-1)
    b=lambda h: mul([-1,F(q)**(h-1)], [1,E*F(q)**(h-2)])
    # truncated left continued fraction; odd depth lower bound,
    # even depth upper bound. P/Q updated as d + b/(P/Q).
    P,Q=[0,C-a(o-depth+1)],[1]
    for h in range(o-depth+2,o+1):
        P,Q=add(mul([0,C-a(h)],P),mul(b(h),Q)),P
    # exact right pivot, computed from last site toward the crossing.
    U,V=[0,a(r)-C],[1]
    for h in range(r-1,o,-1):
        U,V=add(mul([0,a(h)-C],U),mul(b(h+1),V)),U
    return add(mul(P,U),scale(mul(b(o+1),mul(Q,V)),-1)),mul(Q,V)

def sign_checks():
    n=0
    for q,E,C,o,rs,depth,s in CASES:
        assert (depth % 2 == 1) == (s==1)
        for r in rs:
            num,den=pivot_expr(q,E,C,o,r,depth)
            n1=shift(scale(num,s),q*q); d1=shift(den,q*q)
            assert n1[0]>0 and all(x>=0 for x in n1)
            assert d1[0]>0 and all(x>=0 for x in d1)
            n+=1
        for k in (0,1):
            baselines=(5,6) if (q,E,k)==(4,2,0) else tuple(k+r for r in rs)
            P=polys(q,E,max(baselines))
            for d in baselines:
                assert val(P[d],-C*q**k)*(-1)**(k+1)>0
                n+=1
    return n

# 2. Finite squarefree counts in ranks below the uniform inequalities.
def finite_counts():
    cases=[(2,2,[0,2,2,4,4,6,6,6]),(2,4,[0,2]),
           (3,3,[0,2]),(4,2,[0,2,2,4])]
    n=0
    for q,E,expected in cases:
        for d,(p,m) in enumerate(zip(polys(q,E,len(expected))[1:],expected),1):
            assert d-sturm_count(p)==m
            n+=1
    return n

# 3. Rational Rouché certificate for four persistent conjugate pairs (q=E=2).
def cmul(x,y): return x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]
def cadd(x,y): return x[0]+y[0],x[1]+y[1]
def upper(x): return abs(x[0])+abs(x[1])
def lower(x): return max(abs(x[0]),abs(x[1]))

def taylor(p,c):
    h=[]
    for a in reversed(p):
        g=[(a,0)]+[(0,0)]*len(h)
        for i,b in enumerate(h):
            g[i]=cadd(g[i],cmul(c,b)); g[i+1]=cadd(g[i+1],b)
        h=g
    return h

def limit(N):
    a=[F(1),F(-2)]
    for n in range(2,N+1):
        a.append((-F(1,2**(n-1))*a[-1]+F(1,4**(n-2))*a[-2])/(1-F(1,2**n)))
    return a

DISKS=[((F(4244,10000),F(6711,10000)),F(1,10)),
       ((F(24114,10000),F(21976,10000)),F(1,4)),
       ((F(112247,10000),F(55043,10000)),F(1,2)),
       ((F(473795,10000),F(45433,10000)),F(1,2))]

def gap(a,c,r):
    h=taylor(a,c)
    return lower(h[1])*r-upper(h[0])-sum(upper(x)*r**i for i,x in enumerate(h[2:],2))

def B_bound(R,N=16):
    # product_{i>=0}(1+R*2^-i+R^2*4^-i); tail product <= 1/(1-sum tail).
    B=F(1)
    for i in range(N): B*=1+R*F(1,2**i)+R*R*F(1,4**i)
    tail=R*F(1,2**(N-1))+R*R*F(4,3*4**N)
    assert tail<1
    return B/(1-tail)

def tail_bound(R,N):
    # |l_n| <= 4*2^n*2^-binom(n,2), majorant ratio 2R/2^n.
    first=4*(2*R)**(N+1)*F(1,2**(N*(N+1)//2))
    rat=2*R*F(1,2**(N+1));assert rat<1
    return first/(1-rat)

def diff_bound(R,D):
    return B_bound(R)*(R*F(1,2**(D-1))+R*R*F(1,4**(D-1))*(D-1+F(4,3)))

def disjoint(disks):
    # All four in upper half-plane and their real projections disjoint.
    assert all(c[1]>r for c,r in disks)
    assert all(c[0]+r < d[0]-s for (c,r),(d,s) in zip(disks,disks[1:]))

def rouche_checks():
    n=0
    disjoint(DISKS)
    a=limit(30)
    for c,r in DISKS:
        R=upper(c)+r
        assert gap(a,c,r)>tail_bound(R,30)+diff_bound(R,38)
        n+=1
    P=polys(2,2,37)
    for d in range(9,38):
        # det(I-t M_D/2^(D-1)) from R_d(x)=det(xI+M_D).
        p=[F(c*(-1)**i,2**((d-1)*i)) for i,c in enumerate(P[d][::-1])]
        disks=DISKS[:]
        if d==9:disks[-1]=((F(4601,100),F(324,100)),F(1,2))
        if d==10:disks[-1]=((F(47035,1000),F(4216,1000)),F(1,2))
        disjoint(disks)
        for c,r in disks:
            assert gap(p,c,r)>0
            n+=1
    return n

if __name__=='__main__':
    print('PASS',sign_checks(),'uniform/boundary sign certificates,',
          finite_counts(),'small-rank squarefree Sturm counts,',
          rouche_checks(),'Rouche inequalities')
