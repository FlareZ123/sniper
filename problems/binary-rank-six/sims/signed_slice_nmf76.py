"""Exact finite checks of the matching lift and binary nonnegative augmentation.

No LP or floating-point arithmetic: basis inversion is over Fraction;
all 0/1 affine functions are enumerated by their values on an independent
set of vertex lifts, then checked on all original and fractional vertices.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb, lcm

def basis_rows(X):
    pivots={}
    I=[]
    for i,x in enumerate(X):
        v=list(map(F,x))
        for p,w in sorted(pivots.items()):
            a=v[p]
            if a:
                v=[u-a*z for u,z in zip(v,w)]
        p=next((j for j,z in enumerate(v) if z),None)
        if p is not None:
            a=v[p]
            pivots[p]=[z/a for z in v]
            I.append(i)
    return I

def inverse(A):
    n=len(A)
    B=[list(map(F,row))+[F(int(i==j)) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        p=next(j for j in range(i,n) if B[j][i])
        B[i],B[p]=B[p],B[i]
        a=B[i][i]
        B[i]=[z/a for z in B[i]]
        for j in range(n):
            if j!=i and B[j][i]:
                a=B[j][i]
                B[j]=[u-a*v for u,v in zip(B[j],B[i])]
    return [b[n:] for b in B]

def coefficients(x,Ainv):
    v=[sum((F(a)*Ainv[i][j] for i,a in enumerate(x) if a),F(0)) for j in range(len(x))]
    D=lcm(*(a.denominator for a in v))
    return D,[int(a*D) for a in v]

def sums_for_subset(c):
    s=[0]
    for v in c:
        s += [a+v for a in s]
    return s

def profile(d,k,m):
    E=[(2*j,2*j+1) for j in range(m)]
    rows=list(combinations(range(d),k))
    X=[[int(i in R) for i in range(d)]+[int(i in R and j in R) for i,j in E] for R in rows]
    I=basis_rows(X)
    assert len(I)==d+m, (d,k,m)
    Ainv=inverse([X[i] for i in I])
    # Each affine function is linear in x,y since sum(x)=k>0.
    # Enumerate its possible 0/1 values on the independent basis rows.
    valid=list(range(1<<(d+m)))
    for i,x in enumerate(X):
        if i not in I:
            D,c=coefficients(x,Ainv)
            if len(valid) > (1<<(d+m))//(d+m):
                ss=sums_for_subset(c)
                valid=[b for b in valid if ss[b] in (0,D)]
            else:
                valid=[b for b in valid if sum(a for j,a in enumerate(c) if b>>j&1) in (0,D)]
    affine_count=len(valid)
    # Check every potential new vertex on a pair --/++ crossing.
    # Coordinates are doubled, so the exact nonnegativity test is unchanged.
    fractional=set()
    for e,(i,j) in enumerate(E):
        for R in combinations([a for a in range(d) if a not in (i,j)],k-1):
            x=[2*int(a in R) for a in range(d)]
            x[i]=x[j]=1
            y=[2*int(a in R and b in R) for a,b in E]
            y[e]=1
            z=tuple(x+y)
            assert z not in fractional
            fractional.add(z)
            D,c=coefficients(z,Ainv)
            valid=[b for b in valid if sum(a for j,a in enumerate(c) if b>>j&1)>=0]
    assert len(fractional)==m*comb(d-2,k-1)
    # Compare exact basis-value sets, not just counts.
    expected={0,(1<<len(I))-1}
    def add(f):
        expected.add(sum(int(f(rows[i]))<<j for j,i in enumerate(I)))
    for i in range(d):
        add(lambda r:i in r)
        add(lambda r:i not in r)
    for i,j in E:
        for t in range(16):
            add(lambda r:bool(t>>(2*int(i in r)+int(j in r))&1))
    if min(k,d-k)==3:
        for B in range(1<<m):
            if B.bit_count()>=2:
                add(lambda r:any((B>>e&1) and ((i in r and j in r) if k==3 else (i not in r and j not in r))
                                 for e,(i,j) in enumerate(E)))
    assert set(valid)==expected,(d,k,m,set(valid)-expected,expected-set(valid))
    target=2+2*d+10*m+(2**m-m-1 if min(k,d-k)==3 else 0)
    assert len(expected)==target
    print(f"d={d} k={k} m={m}: dim={d+m-1}, vertices={len(X)+len(fractional)}, binary affine={affine_count}, nonnegative={len(valid)}")

if __name__=="__main__":
    for d,k in [(7,3),(7,4),(8,3),(8,4),(8,5),(9,3),(9,4),(10,5)]:
        for m in range(d//2+1):
            profile(d,k,m)
