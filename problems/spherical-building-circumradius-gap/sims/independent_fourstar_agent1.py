"""Independent A1 review of A15's finite four-star crossing theorem.

No use of the original checker, representative-pair reduction, numerical
optimization, or all-triples cone enumeration.  Build all 428 orbit rays
from the manuscript, examine EVERY unordered ray pair and conflicting
coordinate, and find rational membership witnesses using the convex hull
of the positive l1-normalized compatible rays (dimension at most 2).
Verify the resulting nonnegative rational coefficients against all four
literal coordinate equations.
"""
from itertools import permutations, combinations
from functools import lru_cache
from fractions import Fraction as F
from math import gcd

ROWS = """
0000 2999 1000 1000 1000
0004 500 167 306 0
0004 1000 429 530 0
0044 1000 897 0 0
0444 1 0 0 0
0244 200 167 0 0
0234 1000 479 388 0
0234 1000 279 584 0
0234 1000 584 279 0
0234 1000 341 526 0
0034 1000 650 279 0
0034 250 139 91 0
0034 1000 771 144 0
0034 1000 429 476 0
0034 500 367 93 0
0014 500 404 47 0
0014 1000 650 251 0
0014 1000 697 206 0
0242 1000 279 0 596
0242 250 75 0 144
"""
N = 4
REPS = tuple((tuple(map(int, a[0])), tuple(map(int, a[1:])))
             for a in map(str.split, ROWS.strip().splitlines()))

def transform(ray, p):
    b, v = ray
    out = [None] * N
    for i, j in enumerate(p):
        out[j] = (p[b[i]] if v[i] else N, v[i])
    return tuple(x[0] for x in out), tuple(x[1] for x in out)

R = sorted({transform(r,p) for r in REPS for p in permutations(range(N))})
assert len(R) == 428
assert all(sum(v)>0 and all((v[i]>0 and 0<=b[i]<4) or (v[i]==0 and b[i]==4)
                             for i in range(N)) for b,v in R)
assert all((tuple(j if i==j else 4 for i in range(N)),
            tuple(1 if i==j else 0 for i in range(N))) in R for j in range(N))
assert all(((j,)*4, tuple(2999 if i==j else 1000 for i in range(N))) in R
           for j in range(N))

def crossing(r,s,k):
    b,v=r
    c,w=s
    # Embed in a common signed Euclidean apartment; first active branch
    # is positive, second is negative when distinct.
    q=[]
    for i in range(N):
        a=v[i]*w[k]
        d=w[i]*v[k]
        if a==0:
            q.append((c[i],d) if d else (4,0))
        elif d==0:
            q.append((b[i],a))
        else:
            t=a+d if b[i]==c[i] else a-d
            q.append((b[i],t) if t>0 else (c[i],-t) if t<0 else (4,0))
    return tuple(x[0] for x in q),tuple(x[1] for x in q)

def orient(a,b,c):
    return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])

def normpoint(v,I):
    # two-coordinate projection of the l1 slice; 1D uses second coordinate 0
    d=sum(v)
    return F(v[I[0]],d), F(v[I[1]],d) if len(I)==3 else F(0)

@lru_cache(None)
def hull(pattern):
    I=[i for i in range(N) if pattern[i]!=4]
    candidates=[v for b,v in R if all(v[i]==0 or b[i]==pattern[i] for i in range(N))]
    assert 1 <= len(I) <= 3 and candidates, (pattern,I)
    bypoint={normpoint(v,I):v for v in candidates}
    pts=sorted(bypoint)
    if len(pts)<=2:
        return I, tuple((p,bypoint[p]) for p in pts)
    def chain(pts):
        H=[]
        for p in pts:
            while len(H)>=2 and orient(H[-2],H[-1],p)<=0:
                H.pop()
            H.append(p)
        return H
    polygon=chain(pts)[:-1]+chain(reversed(pts))[:-1]
    return I,tuple((p,bypoint[p]) for p in polygon)

def normalized_weights(point, H):
    # At most 3 points of a triangulation of the convex polygon.
    if len(H)==1:
        if point==H[0][0]:
            return [(F(1),H[0][1])]
        return None
    if len(H)==2:
        a,A=H[0]; b,B=H[1]
        j=0 if a[0]!=b[0] else 1
        t=(point[j]-a[j])/(b[j]-a[j])
        if 0<=t<=1 and all(point[k]==(1-t)*a[k]+t*b[k] for k in (0,1)):
            return [(1-t,A),(t,B)]
        return None
    a,A=H[0]
    for i in range(1,len(H)-1):
        b,B=H[i]; c,C=H[i+1]
        D=orient(a,b,c)
        assert D>0
        alpha=orient(point,b,c)
        beta=orient(a,point,c)
        gamma=orient(a,b,point)
        if min(alpha,beta,gamma)>=0:
            return [(alpha/D,A),(beta/D,B),(gamma/D,C)]
    return None

@lru_cache(None)
def check_crossing(pattern,v):
    I,H=hull(pattern)
    weights=normalized_weights(normpoint(v,I),H)
    assert weights is not None, (pattern,v)
    # Convert normalized convex weights to coefficients on ORIGINAL rays.
    w=[(alpha*F(sum(v),sum(a)),a) for alpha,a in weights]
    assert all(c>=0 for c,a in w)
    assert any(c>0 for c,a in w)
    assert all(sum(c*a[i] for c,a in w)==v[i] for i in range(N))
    return True

def primitive(v):
    d=gcd(*v)
    return tuple(x//d for x in v)

def verify():
    count=0
    patterns=set()
    for r,s in combinations(R,2):
        for k in range(N):
            if r[1][k]>0 and s[1][k]>0 and r[0][k]!=s[0][k]:
                b,v=crossing(r,s,k)
                assert v[k]==0 and any(v)
                assert all((v[i]==0)==(b[i]==4) for i in range(N))
                check_crossing(b,primitive(v))
                count+=1
                patterns.add(b)
    print(f"PASS: {len(REPS)} representatives; {len(R)} orbit rays; "
          f"{len(R)*(len(R)-1)//2} unordered pairs; {count} crossings; "
          f"{len(patterns)} branch patterns; "
          f"{check_crossing.cache_info().misses} distinct primitive crossings.")
    print("All rational coefficients nonnegative and all four equations checked.")
    print("Hull shapes:", sorted((len(I),len(H)) for I,H in map(hull,patterns))[:8],
          "max hull vertices", max(len(hull(b)[1]) for b in patterns))
    assert 2999 - 3*1000 == -1
    assert 1000 - (2999+2*1000) == -3999

if __name__=="__main__":
    verify()
