"""Exact rational certificate: weighted clique + star fourth moments.
Run from any directory with Python 3; only standard library required.
The input is compact data of affine atom coordinates and Bernstein indices.
The solver reconstructs weights; all 30 invariant polynomials are checked.
"""
import base64, json, zlib, math, itertools
from fractions import Fraction as Q
from functools import reduce
from math import gcd
from pathlib import Path


def partitions(n, lo=1):
    if n == 0:
        yield ()
    else:
        for j in range(lo, n + 1):
            for tail in partitions(n-j, j):
                yield (j,) + tail


PARTS = [(a, pp) for a in range(7) for pp in partitions(6-a)]
assert len(PARTS) == 30


def evaluate(v):
    x, *y = v
    p = [0] + [sum(a**j for a in y) for j in range(1,7)]
    return [x**a*math.prod(p[j] for j in pp) for a, pp in PARTS]


def second(v, w):
    x, *y = v
    z, *h = w
    p = {j: (sum(a**j for a in y),
             j*sum(a**(j-1)*b for a,b in zip(y,h)),
             math.comb(j,2)*sum(a**(j-2)*b*b for a,b in zip(y,h)) if j>=2 else 0)
         for j in range(1,7)}
    out = []
    for a, pp in PARTS:
        u = (x**a, a*x**(a-1)*z if a>=1 else 0,
             math.comb(a,2)*x**(a-2)*z*z if a>=2 else 0)
        for j in pp:
            v0,v1,v2 = p[j]
            u = (u[0]*v0, u[0]*v1+u[1]*v0, u[0]*v2+u[1]*v1+u[2]*v0)
        out.append(u[2]) # coefficient of s^2, i.e. D_w^2/2
    return out


def target(a,b,mode='clique'):
    # u=a/b; scale every direction by b to obtain integer evaluations.
    # C and S are the rescaled orbit directions; K=2 A_C + A_S.
    C, S = [], []
    for i,j in itertools.combinations(range(1,8),2):
        w = [0]*8
        w[i] = w[j] = b if mode=='clique' else a
        if mode=='star': w[0] = -2*b
        C.append(w)
    for i in range(1,8):
        w = [0]*8
        if mode=='clique': w[0],w[i] = b,a
        else: w[i] = b
        S.append(w)
    out = [0]*30
    for v,m in [(C[0],21),(S[0],7)]:
        for w,k in [(w,2) for w in C]+[(w,1) for w in S]:
            out = [x+m*k*y for x,y in zip(out,second(v,w))]
    return out


def atom(p,a,b):
    assert len(p)==15
    return [b*p[0], *[b*y+a*d for y,d in zip(p[1:8],p[8:15])]]


def solve(mat):
    # Fraction-free elimination with exact residual checks.
    A = [list(row) for row in mat]
    m,n = len(A),len(A[0])-1
    scales = [reduce(gcd,(row[j] for row in A)) or 1 for j in range(n+1)]
    A = [[a//g for a,g in zip(row,scales)] for row in A]
    for i,row in enumerate(A):
        g=reduce(gcd,row) or 1
        A[i]=[x//g for x in row]
    prev=1
    for j in range(n):
        i=min((i for i in range(j,m) if A[i][j]),key=lambda i:abs(A[i][j]))
        A[j],A[i]=A[i],A[j]
        pivot=A[j][j]
        for i in range(j+1,m):
            v=A[i][j]
            for h in range(j+1,n+1):
                q,r=divmod(A[i][h]*pivot-v*A[j][h],prev)
                assert r==0
                A[i][h]=q
            A[i][j]=0
        prev=pivot
    assert all(not row[-1] for row in A[n:])
    x=[Q(0)]*n
    for j in reversed(range(n)):
        x[j]=(Q(A[j][-1])-sum(A[j][k]*x[k] for k in range(j+1,n)))/A[j][j]
    x=[v*Q(scales[-1],scales[j]) for j,v in enumerate(x)]
    assert all(sum(a*v for a,v in zip(row[:-1],x))==row[-1] for row in mat)
    return x


def check():
    obj=json.loads(zlib.decompress(base64.b64decode(Path(__file__).with_name('clique_endpoint44.b64').read_text())))
    B=Q(obj['upper']); d=obj['degree']; terms=obj['terms']
    assert B==Q(9,50) and d==1 and len(terms)==107
    rows=[]
    for t in range(d+7):
        u=B*t; a,b=u.numerator,u.denominator
        cols=[]
        for p,k in terms:
            assert 0<=k<=d
            m=math.comb(d,k)*t**k*(1-t)**(d-k)
            cols.append([m*x for x in evaluate(atom(p,a,b))])
        rows.extend([list(z)+[r] for z,r in zip(zip(*cols),target(a,b))])
    weights=solve(rows)
    assert all(w>0 for w in weights)
    # Each equality is between polynomials of degree at most d+6 in t.
    # d+7 distinct arguments therefore suffice, after removal of common b^6.
    print(f'PASS: {len(weights)} positive rational Bernstein weights, {len(rows)} exact identities; 0 <= u <= {B}')


if __name__=='__main__':
    check()
