#!/usr/bin/env python3
"""Exact finite proof extension for 6 <= s < 81.
All pruning is rational; no floating point or optimization is used.
The S gap is certified separately. The five final covering cases are symbolic.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, factorial, prod

Q = 10**14

def exp_interval(x):
    """Outward rational enclosure using 24 positive Taylor terms and tail."""
    x=F(x)
    if x<0:
        l,h=exp_interval(-x)
        return 1/h,1/l
    assert x<=3
    lo=sum((x**k/factorial(k) for k in range(25)),F())
    hi=lo+x**25/factorial(25)/(1-x/F(26))
    return F(lo.numerator*Q//lo.denominator,Q),F(-(-hi.numerator*Q//hi.denominator),Q)

E1L,E1H=exp_interval(-1);E2L,E2H=exp_interval(-2)
PLOW=1-E1H;CLOW=E1L-E2H
W0=F(11,16)

def U(s):return s**s-2*(s-1)**s+(s-2)**s+s*(s-2)**(s-2)

def poly_add(a,b):
    p=[F(0)]*max(len(a),len(b))
    for i,x in enumerate(a):p[i]+=x
    for i,x in enumerate(b):p[i]+=x
    return p

def poly_mul(a,b):
    p=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):p[i+j]+=x*y
    return p

def bernstein(a):
    n=len(a)-1
    return [sum((a[k]*F(comb(i,k),comb(n,k)) for k in range(i+1)),F()) for i in range(n+1)]

def certify_positive(b,depth=0):
    """Exact de Casteljau subdivision at 1/2, bounding each subinterval."""
    if min(b)>0:return depth
    assert depth<20
    r=[b];n=len(b)-1
    for i in range(n):r.append([(x+y)/2 for x,y in zip(r[-1],r[-1][1:])])
    left=[r[i][0] for i in range(n+1)];right=[r[n-i][i] for i in range(n+1)]
    return max(certify_positive(left,depth+1),certify_positive(right,depth+1))

def structural(s):
    u=F(U(s),s**s)
    assert u<F(451,1000)
    assert u<W0**2
    if s>=9:
        assert u<W0*PLOW
    else:
        m=s-1
        prob=[F(comb(m,k)*(m-1)**(m-k),m**m) for k in range(m+1)]
        f=poly_add([W0-u],poly_mul([-W0,F(3,4),F(-1,3),F(1,27)],prob))
        depth=certify_positive(bernstein(f))
        print('finite T positive',s,'subdivision depth',depth,flush=True)

def allowed(s):
    """Necessary row-mass test from preserving one row, diffusing all others."""
    u=F(U(s),s**s);t=F(1,s)
    f=[max(F(0),1-(1-i*t)*exp_interval(i*t)[1]) for i in range(s+1)]
    pairs={(i,j) for i in range(s+1) for j in range(s+1)
           if PLOW**2+CLOW*(f[i]+f[j])+E2L*f[i]*f[j]<=u}
    return pairs

def direct_patterns(s,pairs):
    """All unordered original rows and exterior groups, including overlap."""
    t=F(1,s);u=F(U(s),s**s)
    gs=[g for g in range(s+1) if 1-2*E1H+exp_interval(-2+g*t)[0]<=u]
    types=sorted((x,y,z) for x,y,z in product(range(s+1),repeat=3)
                 if 0<x+y+z<=s and (x+z,y+z) in pairs)
    for g in gs:
        for x0,y0,z0 in product(range(s-g+1),range(s-g+1),range(g+1)):
            if (x0,0) not in pairs or (0,y0) not in pairs or (z0,z0) not in pairs:continue
            X,Y,Z=s-g-x0,s-g-y0,g-z0
            def walk(i,k,X,Y,Z,rows):
                if X==Y==Z==0:
                    yield tuple(sorted(rows+[(0,0,0)]*k));return
                if k==0 or X+Y+Z>k*s:return
                for j in range(i,len(types)):
                    x,y,z=types[j]
                    if x<=X and y<=Y and z<=Z:
                        yield from walk(j,k-1,X-x,Y-y,Z-z,rows+[types[j]])
            for rows in walk(0,s,X,Y,Z,[]):yield (x0,y0,z0),rows

def defect_bound(s,pairs):
    """After binary splitting excludes overlap, bound the integer defect D."""
    t=F(1,s);u=F(U(s),s**s)
    assert all(2*max(i,j)<s for i,j in pairs)
    disjoint=[(i,j) for i,j in pairs if i+j<=s]
    A=max(max(i,j) for i,j in disjoint);m=t*max(i+j for i,j in disjoint)
    P0=(1-t)**s;c0=P0*(1-P0);K=exp_interval(-2+2*m)[1]/2
    gap=(u-(1-P0)**2)/t**2
    surviving=[]
    for D in range(0,2*s*(A-1)+1,2):
        lower=c0*(F(D,2)-D*D*t*t/8)-K*(1+D*t/2)**2
        if lower<=gap:surviving.append(D)
    cap=4 if s<=15 else 2
    assert surviving==list(range(0,cap+1,2)),(s,surviving)
    return cap

def defect_patterns(s,Dmax):
    """D<=4 implies counts <=2; exhaust repeated rows, then binary rows."""
    repeats=[(2,0),(2,1),(2,2),(0,2),(1,2)]
    for a0,b0 in product(range(3),repeat=2):
        d0=a0*(a0-1)+b0*(b0-1)
        if d0>Dmax:continue
        for nums in product(range(Dmax//2+1),repeat=len(repeats)):
            D=d0+sum(n*(a*(a-1)+b*(b-1)) for n,(a,b) in zip(nums,repeats))
            if D>Dmax:continue
            rem=s-sum(nums);A=s-a0-sum(n*a for n,(a,b) in zip(nums,repeats));B=s-b0-sum(n*b for n,(a,b) in zip(nums,repeats))
            if not (0<=A<=rem and 0<=B<=rem):continue
            for k in range(max(0,A+B-rem),min(A,B)+1):
                rows=[(a,b,0) for n,(a,b) in zip(nums,repeats) for _ in range(n)]+[(1,1,0)]*k+[(1,0,0)]*(A-k)+[(0,1,0)]*(B-k)+[(0,0,0)]*(rem-A-B+k)
                yield (a0,b0,0),tuple(sorted(rows))

def weight_scaled(s,ext,rows):
    """s^s W of the unpadded family; includes common exterior colors."""
    x0,y0,z0=ext
    assert len(rows)==s
    assert x0+z0+sum(x+z for x,y,z in rows)==s
    assert y0+z0+sum(y+z for x,y,z in rows)==s
    c=[s-x-y-z for x,y,z in rows];assert min(c)>=0
    P=prod(s-x-z for x,y,z in rows);Q=prod(s-y-z for x,y,z in rows);C=prod(c)
    forced=s**s-P-Q+C
    doubled=sum(x*y*prod(c[j] for j in range(s) if j!=i) for i,(x,y,z) in enumerate(rows))
    EA=x0*(P-C);ED=y0*(Q-C);EZ=z0*(P+Q-C);EAD=x0*y0*C
    return F(forced)+F(doubled+EA+ED+EZ,s)+F(EAD,s*s)

def expected(s):
    p=(1,1,0);a=(1,0,0);b=(0,1,0);z=(0,0,0)
    def key(ext,rows):return ext,tuple(sorted(rows))
    return {key(z,[p]*s),key(a,[b]+[p]*(s-1)),key(b,[a]+[p]*(s-1)),key((1,1,0),[z]+[p]*(s-1)),key((1,1,0),[a,b]+[p]*(s-2)),key(z,[b,(2,1,0)]+[p]*(s-2)),key(z,[a,(1,2,0)]+[p]*(s-2))}

if __name__=='__main__':
    total=0
    for s in range(6,81):
        structural(s);pairs=allowed(s)
        patterns=direct_patterns(s,pairs) if s<=8 else defect_patterns(s,defect_bound(s,pairs))
        checked=set();survivors=set()
        for ext,rows in patterns:
            key=ext,rows;assert key not in checked;checked.add(key)
            if weight_scaled(s,ext,rows)<=U(s):survivors.add(key)
        assert survivors==expected(s),(s,survivors^expected(s))
        total+=len(checked)
        print('PASS',s,'patterns',len(checked),'weight survivors',len(survivors),flush=True)
    print('PASS all 75 finite sizes; total',total,'patterns; five incidence types up to exchange')
