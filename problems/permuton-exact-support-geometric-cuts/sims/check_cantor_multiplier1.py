"""Independent cylinder and overlap diagnostics, exact rational arithmetic."""
from collections import Counter
from fractions import Fraction as F
from random import Random
from math import gcd
from cantor_multiplier1 import CantorMultiplier, rational_orbit_moment, balanced_digits, intersection_dimension_ratio


def cylinders(depth):
    a=[0]
    for _ in range(depth):
        a=[3*x+d for x in a for d in (0,2)]
    return a


def circle_gaps(intervals, circumference):
    L=circumference
    pieces=[]
    for a,b in intervals:
        if b-a>=L:return Counter()
        x=a%L
        y=x+b-a
        if y>L:pieces.extend([(x,L),(0,y-L)])
        else:pieces.append((x,y))
    merged=[]
    for a,b in sorted(pieces):
        if merged and a<=merged[-1][1]:
            merged[-1]=(merged[-1][0],max(b,merged[-1][1]))
        else:merged.append((a,b))
    return Counter(g for (a,b),(c,d) in zip(merged,merged[1:]+[(merged[0][0]+L,merged[0][1]+L)]) if (g:=c-b)>0)


def finite_projected(q,depth):
    r=3**depth
    return Counter({F(g,r):n for g,n in circle_gaps([(q*a,q*(a+1)) for a in cylinders(depth)],r).items()})


def finite_orbit(p,q,N,s,depth,drift):
    r=3**depth
    # All endpoints integral in scale q*r times denominator of drift.
    a=drift.denominator
    M=q*r*a
    extra=drift*M
    assert extra.denominator==1
    extra=int(extra)
    offsets={j*p%q for j in range(min(q,N))}
    gaps=circle_gaps([(a*(q*b+r*j),a*(q*(b+1)+r*j)+extra)
                      for b in cylinders(depth) for j in offsets],M)
    return sum((n*F(g,M)**(s+1) for g,n in gaps.items()),F(0))/(2**s*(s+1))


def check():
    rng=Random(26121001)
    k1=k2=k3=k4=0
    for q in range(1,46):
        m=CantorMultiplier(q)
        root=m.starts[0]
        for depth in (6,8,10):
            delta=F(q,3**depth)
            if delta>=1:continue
            direct=finite_projected(q,depth)
            exact=m.gap_counts(root,delta,strict=True)
            assert Counter({g:n for g,n in direct.items() if g>delta})==exact,(q,depth)
            assert all(m.gap_counts(root,g)[g]>=n for g,n in direct.items())
            if exact:
                assert m.largest_gap(root)==max(exact)
            k1+=1
        direct=finite_projected(q,10)
        for s in (1,2,3):
            exact=m.moments(s+1)[root]
            lo=sum((n*g**(s+1) for g,n in direct.items()),F(0))
            assert lo<=exact<=lo+F(q,3**10)**s
            k2+=1
    for _ in range(160):
        q=rng.randrange(1,22); p=rng.randrange(0,q); N=rng.randrange(1,q+3)
        s=rng.randrange(1,4); drift=F(rng.randrange(0,8),rng.randrange(11,100))
        exact=rational_orbit_moment(p,q,N,s,drift)
        finite=finite_orbit(p,q,N,s,7,drift)
        assert finite<=exact<=finite+F(1,3**7)**s/(2**s*(s+1)),(p,q,N,s,drift,exact,finite)
        if drift>F(1,3**7):
            # Adding the arc fills every omitted gap.
            assert finite==exact,(p,q,N,s,drift,exact,finite)
        k3+=1
    for q in range(2,80):
        if q%3==0:continue
        h=0
        while 3**h<q:h+=1
        for a in range(1,q):
            ds=balanced_digits(a,q)
            assert F(sum(d*3**(len(ds)-i-1) for i,d in enumerate(ds)),3**len(ds)-1)==F(a,2*q)
            assert F(ds.count(0),len(ds))<=F(h-1,h)
            k4+=1
    for k in range(1,6):
        q=3**k-1
        assert intersection_dimension_ratio(q)==F(k-1,k)
    # Direct balanced-ternary pair multiplicity for finite prefix differences.
    k5=0
    for depth in range(1,9):
        cs=cylinders(depth)
        actual=Counter(a-b for a in cs for b in cs)
        for m,n in actual.items():
            assert m%2==0
            r=m//2; z=0
            for _ in range(depth):
                d=(r+1)%3-1; r=(r-d)//3; z+=d==0
            assert r==0 and n==2**z
            k5+=1
    print('PASS projected gap spectra',k1,'moments',k2,'rational rotations',k3,
          'balanced periods',k4,'prefix difference counts',k5,'sharp families 5')


if __name__=='__main__':check()
