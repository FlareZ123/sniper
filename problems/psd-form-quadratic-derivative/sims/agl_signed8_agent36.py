#!/usr/bin/env python3
"""Exact standard-library certificate for the affine signed 8-variable lift.
No external packages, numerical tolerance, or precomputed solver output.
"""
from itertools import combinations, permutations, product
from fractions import Fraction as Q
from collections import Counter
from math import prod

N=8
I=range(N)
FOURS=list(combinations(I,4))
PLANES=[p for p in FOURS if p[0]^p[1]^p[2]^p[3]==0]
assert len(PLANES)==14
INDICES=list(product(I,repeat=4))
STRIDES=(512,64,8,1)

def idx(a):
    return sum(i*s for i,s in zip(a,STRIDES))

def f4key(s,p):
    a,b,c,d=(s[i] for i in p)
    return a*b*c*d

def affine_sign(b,c):
    return tuple((-1)**(c+((b&i).bit_count()%2)) for i in I)

def gl3():
    for cols in permutations(range(1,8),3):
        g=tuple((cols[0] if i&1 else 0) ^ (cols[1] if i&2 else 0) ^
                (cols[2] if i&4 else 0) for i in I)
        if len(set(g))==8:
            yield g

# Exact sign-orbit completeness; no assumption about classification of
# Boolean functions is needed in the executable certificate.
AFFSIG=[affine_sign(b,c) for b in I for c in range(2)]
GL=list(gl3()); assert len(GL)==168
AFF=[tuple(g[i]^a for i in I) for g in GL for a in I]
assert len(set(AFF))==1344
PATTERNS=[(1,)*8,(-1,)+(1,)*7,
          tuple((-1)**((i&1)*((i>>1)&1)) for i in I)]
covered=set()
for s in PATTERNS:
    orbit={tuple(s[g[i]]*h[i] for i in I) for g in AFF for h in AFFSIG}
    assert covered.isdisjoint(orbit)
    covered |= orbit
assert covered==set(product((-1,1),repeat=8))

# T is the 4-linear polarization of 24 F, F=R^2+10 sum x_i^4+40 B.
# Full tensor entries: pure 264; two equal pairs 8; signed plane 40.
# In ordered coordinates the only permutation-specific entries are the
# distinct-index plane coefficients, encoded by a 70-entry key.
base=[]
for a in INDICES:
    c=sorted(Counter(a).values())
    base.append(264 if c==[4] else 8 if c==[2,2] else 0)


def ordered_tensor(key):
    T=base.copy()
    for p,s in zip(FOURS,key):
        if s:
            for a in permutations(p):
                T[idx(a)]=40*s
    # Substitute x_i = y_0+...+y_i (sorted nonnegative magnitudes).
    # Each axis is the suffix-sum linear transformation.
    for step in STRIDES:
        for k in range(len(T)-1,-1,-1):
            if (k//step)%8<7:
                T[k]+=T[k+step]
    return T


def replace(T,i,j):
    """Replace basis ray i by ray i+ray j in a symmetric 4-linear tensor."""
    U=T.copy()
    for step in STRIDES:
        for k in range(len(U)):
            if (k//step)%8==i:
                U[k]+=U[k+(j-i)*step]
    return U


def dist2(v,w):
    # squared Euclidean distance after normalizing the last coordinate.
    return Q(sum((a*w[-1]-b*v[-1])**2 for a,b in zip(v,w)),
             (v[-1]*w[-1])**2)


def chamber_keys(s):
    keys=set()
    for p in permutations(I):
        key=[]
        for a,b,c,d in FOURS:
            v=(p[a],p[b],p[c],p[d])
            key.append(f4key(s,v) if v[0]^v[1]^v[2]^v[3]==0 else 0)
        keys.add(tuple(key))
    return sorted(keys)


def check_cut(s):
    keys=chamber_keys(s)
    nodes=leaves=maxdepth=maxray=0
    for key in keys:
        V=tuple(tuple(int(j>=i) for j in I) for i in I)
        stack=[(V,ordered_tensor(key),0)]
        while stack:
            V,T,d=stack.pop()
            nodes+=1; maxdepth=max(maxdepth,d)
            maxray=max(maxray,max(max(v) for v in V))
            assert d<=12, 'certificate depth exceeded'
            m=min(T)
            if m>=0:
                leaves+=1
                continue
            ids=sorted(set(INDICES[T.index(m)]))
            assert len(ids)>=2, 'negative pure ray'
            i,j=max(combinations(ids,2),key=lambda p:dist2(V[p[0]],V[p[1]]))
            v=tuple(a+b for a,b in zip(V[i],V[j]))
            Vi=list(V); Vi[i]=v
            Vj=list(V); Vj[j]=v
            # These two cones cover the parent: subtract min(y_i,y_j)
            # from the two old coefficients, assigning it to the new ray.
            stack.append((tuple(Vi),replace(T,i,j),d+1))
            stack.append((tuple(Vj),replace(T,j,i),d+1))
    return len(keys),nodes,leaves,maxdepth,maxray

# First sign type is automatic: all plane products nonnegative.  Check
# the two remaining types in all distinct ordered magnitude chambers.
cut_stats=[check_cut(s) for s in PATTERNS[1:]]
print('exact lower-cut ordered chambers, nodes, leaves, depth, maxray:',cut_stats)

# Invariant sextic basis P=a*S6+b*S42+c*S222+d*D+e*E.
def features(x):
    return (sum(t**6 for t in x),
            sum(x[i]**4*x[j]**2 for i in I for j in I if i!=j),
            sum(prod(x[i]**2 for i in p) for p in combinations(I,3)),
            sum(prod(x[i] for i in p)*sum(x[i]**2 for i in p) for p in PLANES),
            sum(prod(x[i] for i in p)*sum(x[i]**2 for i in I if i not in p) for p in PLANES))

def lap_target(a,c):
    return (30*a,12+2*a,6-6*a,-3+2*a+8*c,-1+Q(2,3)*a+Q(8,3)*c)

def check_lift(a,c,points):
    assert all(w>0 and any(x) for w,x in points)
    val=tuple(sum(w*features(x)[k] for w,x in points) for k in range(5))
    assert val==lap_target(a,c),(val,lap_target(a,c))

axis=(0,0,0,0,0,0,0,1)
pair=(0,0,0,0,0,0,1,-1)
points=[(Q(1,20),axis),(Q(1,20),pair),
        (Q(9,80),(0,1,0,-1,0,-1,0,1)),
        (Q(3,10),(0,0,0,0,0,1,-1,-1)),
        (Q(9,20),(0,0,0,1,-1,-1,-1,1))]
check_lift(Q(1),Q(1,8),[(Q(16),axis),(Q(7),pair)])
check_lift(Q(1,8),Q(7,40),points)

# Also check the reflected corners directly: W=H/sqrt(8).  Since P is
# homogeneous degree 6, P(Wx)=P(Hx)/512, no irrational arithmetic.
def H(x):
    return tuple(sum((-1)**((i&j).bit_count()%2)*x[j] for j in I) for i in I)
check_lift(Q(1,8),Q(1),[(Q(16,512),H(axis)),(Q(7,512),H(pair))])
check_lift(Q(7,40),Q(1,8),[(w/512,H(x)) for w,x in points])
print('PASS: all sign patterns, complete exact rational cone cover, all four polygon lifts')
