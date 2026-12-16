#!/usr/bin/env python3
"""Exact certificate for pure-sixway-contraction-agent63.md. Standard library only."""
from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations
from math import comb

# Integer coefficient polynomials in a,b,c; no external CAS.
ZERO = (0, 0, 0)
class Poly(dict):
    @staticmethod
    def cast(x):
        return x if isinstance(x, Poly) else Poly({ZERO: x}) if x else Poly()
    def __add__(self, other):
        out = Counter(self)
        out.update(self.cast(other))
        return Poly({m: v for m, v in out.items() if v})
    __radd__ = __add__
    def __neg__(self):
        return Poly({m: -v for m, v in self.items()})
    def __sub__(self, other):
        return self + (-self.cast(other))
    def __rsub__(self, other):
        return self.cast(other) + (-self)
    def __mul__(self, other):
        out = Counter()
        for p, v in self.items():
            for q, w in self.cast(other).items():
                out[tuple(x+y for x, y in zip(p, q))] += v*w
        return Poly({m: v for m, v in out.items() if v})
    __rmul__ = __mul__
    def __pow__(self, n):
        out = self.cast(1)
        for _ in range(n):
            out = out*self
        return out
    def shift_one(self):
        out = Counter()
        for m, v in self.items():
            for k in product(*(range(d+1) for d in m)):
                c = v
                for d, j in zip(m, k): c *= comb(d, j)
                out[k] += c
        return Poly({m: v for m, v in out.items() if v})

def prod(xs):
    out = 1
    for x in xs: out *= x
    return out

T = [Poly({tuple(int(i==j) for i in range(3)): 1}) for j in range(3)]
U = [T[i]+T[(i-1)%3] for i in range(3)]
W = [7+x*x for x in T]
Q = sum((x*x-1)*(2*u*u-w)*prod(U[j]*W[j] for j in range(3) if j!=i)
        for i, (x,u,w) in enumerate(zip(T,U,W)))
P = sum(2*(u-2)**2*W[i]*prod(U[j]*W[j] for j in range(3) if j!=i)
        for i,u in enumerate(U))
R = 20*Q-P
assert len(R)==135 and max(map(sum,R))==10
assert tuple(max(m[i] for m in R) for i in range(3))==(5,5,5)

# Near the unique zero (1,1,1), quadratic part dominates the remainder.
S = R.shift_one()
x,y,z = T
quadratic = 16384*(x*x+y*y+z*z)+36864*(x+y+z)**2
assert Poly({m:v for m,v in S.items() if sum(m)<=2})==quadratic
remainder = [sum(abs(v) for m,v in S.items() if sum(m)==d) for d in range(3,11)]
assert remainder==[1370112,2026752,1671936,903168,345408,91056,16032,1584]
assert sum(F(v,100**(d-2)) for d,v in enumerate(remainder,3)) < 16384

# Tensor Bernstein coefficients of degree (5,5,5) on [0,3]^3,
# scaled by 1000. At each bisection we multiply all child coefficients by 32.
D=5; N=D+1; inds=list(product(range(N), repeat=3))
def idx(i,j,k): return (i*N+j)*N+k
C = [[0 if p>i else (10//comb(D,p))*comb(i,p) for p in range(N)] for i in range(N)]
assert all(10%comb(D,p)==0 for p in range(N))
B = [sum(v*3**sum(m)*C[i][m[0]]*C[j][m[1]]*C[k][m[2]] for m,v in R.items())
     for i,j,k in inds]

def split(B, axis):
    L=[0]*N**3; H=[0]*N**3
    for p,q in product(range(N),repeat=2):
        def index(i):
            v=[p,q]; v.insert(axis,i); return idx(*v)
        V=[B[index(i)] for i in range(N)]
        L[index(0)]=V[0]<<D; H[index(D)]=V[-1]<<D
        for k in range(1,N):
            V=[x+y for x,y in zip(V,V[1:])]
            L[index(k)]=V[0]<<(D-k); H[index(D-k)]=V[-1]<<(D-k)
    return L,H

counts=Counter(); maxdepth=0
stack=[(B,((F(0),F(3)),)*3,0)]
while stack:
    B,box,depth=stack.pop(); maxdepth=max(depth,maxdepth)
    if all(l>=F(99,100) and h<=F(101,100) for l,h in box):
        counts['near']+=1; continue
    if min(B)>=0:
        counts['positive']+=1; continue
    assert depth<60, (box,min(B))
    axis=max(range(3),key=lambda j:box[j][1]-box[j][0]); l,h=box[axis]; m=(l+h)/2
    L,H=split(B,axis); bl=list(box); br=list(box); bl[axis]=(l,m); br[axis]=(m,h)
    counts['split']+=1
    stack.append((H,tuple(br),depth+1)); stack.append((L,tuple(bl),depth+1))
assert dict(counts)=={'positive':137,'near':4,'split':140} and maxdepth==26

# Exact perfect-code ring cover and clip triangle identities.
NBS=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
def add(p,q): return tuple(x+y for x,y in zip(p,q))
def sub(p,q): return tuple(x-y for x,y in zip(p,q))
def mul(n,p): return tuple(n*x for x in p)
def dist(p,q=(0,0)):
    x,y=sub(p,q); return max(abs(x),abs(y),abs(x+y))
def ring(k):
    return {(x,y) for x in range(-k,k+1) for y in range(-k,k+1) if dist((x,y))==k}
R2=ring(2); R3=ring(3)
covers={p:{q for q in R2 if dist(p,q)==1} for p in R3}
solutions=[]
for m in range(6,13):
    for C0 in combinations(sorted(R3),m):
        if any(dist(p,q)<3 for p,q in combinations(C0,2)): continue
        union=set().union(*(covers[p] for p in C0))
        if union==R2: solutions.append(frozenset(C0))
B0={sub(mul(2,NBS[i]),NBS[(i-2)%6]) for i in range(6)}
B1={sub(mul(2,NBS[i]),NBS[(i+2)%6]) for i in range(6)}
assert set(solutions)=={frozenset(B0),frozenset(B1)}
assert not B0&B1
for step in (-2,2):
    for i in range(6):
        h=(0,0); j=i; path=[]
        for _ in range(3):
            p=add(h,NBS[j]); path.append(p)
            h=add(h,sub(mul(2,NBS[j]),NBS[(j+step)%6])); j=(j+step)%6
            assert add(h,NBS[j])==add(p,NBS[(j-step)%6])
        assert h==(0,0) and j==i and len(set(path))==3
        assert all(dist(p,q)==1 for p,q in combinations(path,2))

# Exact isolated six-way star: every radial side is matched, but no global patch claim.
radial=[12,21,20,15,16,22]; clips=[5,19,11,1,15,7]
shapes=[]
for i,t in enumerate(clips):
    a,b=radial[i],radial[(i+1)%6]
    assert 0<t<min(a,b) and 2*a*b-t*t==479
    shapes.append((min(a,b),max(a,b),t))
assert len(set(shapes))==6
print('PASS: Bernstein',dict(counts),'depth',maxdepth,'near remainder',
      float(sum(F(v,100**(d-2)) for d,v in enumerate(remainder,3))))
print('PASS: exactly two ring covers, both clip-cycle orientations, six-way K=479 star')
