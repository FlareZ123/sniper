#!/usr/bin/env python3
"""Dependency-free exact verification of the simultaneous radical obstruction.

The algebraic interpretation uses Gauss' lemma, the Frobenius factorization
cycle theorem at squarefree primes, and elementary permutation-group theory.
"""
from itertools import permutations
from math import isqrt, prod

SIZES = (2, 2, 3, 2, 2, 2)
# Coefficients in ASCENDING degree order, with (prime, factor-degree pattern).
DATA = {
    "A": ([-96,56,116,-21,-37,-3,1],
          [(11,[6]),(17,[1,5]),(13,[1,2,3])]),
    "D": ([16,52,-48,-233,-113,-11,1],
          [(41,[6]),(47,[1,5]),(43,[1,2,3])]),
    "S": ([-2312,-1,849,2,-74,-1,1],
          [(73,[6]),(23,[1,5]),(79,[1,2,3])]),
    "DQ": ([29622336,-10730624,1588900,-122782,5203,-114,1],
           [(61,[6]),(41,[1,5]),(43,[1,2,3])]),
    "MAX": ([-768,800,48,-100,-8,1],
            [(19,[5]),(17,[2,3])]),
    "MIN": ([-384,-608,1016,44,-114,-9,1],
            [(11,[6]),(13,[1,5]),(7,[1,2,3])]),
    "Q": ([25920,-39816,21992,-5656,723,-44,1],
          [(11,[6]),(13,[1,5]),(7,[1,2,3])]),
    "NA": ([241965480960000,16003008000,-1378036800,-564480,1698,1],
           [(17,[5]),(19,[2,3])]),
}


def quotient(sizes, kind):
    """Independent block-sum definition, no symbolic linear-algebra library."""
    N, m = sum(sizes), len(sizes)
    vertices = [i for i,s in enumerate(sizes) for _ in range(s)]
    # Build the actual graph on vertices. Creation bits alternate by block.
    A = [[int(u != v and vertices[max(u,v)]%2 == 1)
          for v in range(N)] for u in range(N)]
    D = [[0 if u == v else 2-A[u][v] for v in range(N)] for u in range(N)]
    # Connected threshold graph has diameter <=2 by the last dominating run.
    assert all(A[u][-1] for u in range(N-1))
    ecc = [max(row) for row in D]
    if kind == "A": M=A
    elif kind == "D": M=D
    elif kind == "S": M=[[0 if u==v else 1-2*A[u][v] for v in range(N)] for u in range(N)]
    elif kind == "Q": M=[[sum(A[u]) if u==v else A[u][v] for v in range(N)] for u in range(N)]
    elif kind == "DQ": M=[[sum(D[u]) if u==v else D[u][v] for v in range(N)] for u in range(N)]
    elif kind in ("MAX","MIN"):
        f=max if kind=="MAX" else min
        M=[[D[u][v] if D[u][v]==f(ecc[u],ecc[v]) else 0 for v in range(N)] for u in range(N)]
    else: raise ValueError(kind)
    parts=[[i for i in range(N) if vertices[i]==j] for j in range(m)]
    q=[]
    for B in parts:
        rows=[[sum(M[u][v] for v in C) for C in parts] for u in B]
        assert all(r==rows[0] for r in rows)
        q.append(rows[0])
    if kind=="MAX":
        assert all(q[i][-1]==q[-1][i]==0 for i in range(m-1))
        assert q[-1][-1]==sizes[-1]-1
        q=[r[:-1] for r in q[:-1]]
    return q


def trim(a):
    a=list(a)
    while a and a[-1]==0:a.pop()
    return a


def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a):c[i]+=v
    for i,v in enumerate(b):c[i]+=v
    return trim(c)


def mul(a,b):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):c[i+j]+=u*v
    return trim(c)


def charpoly(Q,diag=None):
    """Literal Leibniz determinant over Z[x], at most 720 summands."""
    n=len(Q); c=[]
    if diag is None:diag=[1]*n
    for sigma in permutations(range(n)):
        sign=(-1)**sum(sigma[i]>sigma[j] for i in range(n) for j in range(i+1,n))
        term=[sign]
        for i,j in enumerate(sigma):
            term=mul(term,[-Q[i][j],diag[i]] if i==j else [-Q[i][j]])
        c=add(c,term)
    return c


def reduce(a,p):return trim([x%p for x in a])


def rem(a,b,p):
    a=reduce(a,p);b=reduce(b,p)
    assert b
    inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        k=len(a)-len(b); c=a[-1]*inv%p
        for i,v in enumerate(b):a[i+k]=(a[i+k]-c*v)%p
        a=trim(a)
    return a


def gcd(a,b,p):
    a=reduce(a,p);b=reduce(b,p)
    while b:a,b=b,rem(a,b,p)
    return reduce([x*pow(a[-1],-1,p) for x in a],p) if a else []


def power(a,k,f,p):
    b=[1]
    while k:
        if k&1:b=rem(mul(b,a),f,p)
        a=rem(mul(a,a),f,p);k//=2
    return b


def factor_degrees(f,p):
    """Exact degree pattern by gcd(f, x^(p^j)-x), without factoring."""
    assert p>=2 and all(p%d for d in range(2,isqrt(p)+1))
    f=reduce(f,p);n=len(f)-1
    assert len(gcd(f,[i*f[i] for i in range(1,len(f))],p))==1
    h=[0,1];counts={};ds=[];gcd_degrees=[]
    for j in range(1,n+1):
        h=power(h,p,f,p)
        G=gcd(f,add(h,[0,-1]),p);d=len(G)-1
        gcd_degrees.append(d)
        m=d-sum(i*counts[i] for i in range(1,j) if j%i==0)
        assert m>=0 and m%j==0
        counts[j]=m//j;ds.extend([j]*(m//j))
    assert sum(ds)==n
    return ds,gcd_degrees


def normalized_scaled(A):
    """Monic polynomial of a*lambda, lambda != 1 of normalized adjacency.
    a is the leading coefficient of the primitive residual generalized determinant.
    """
    from math import gcd as integer_gcd
    diag=[sum(row) for row in A]
    f=charpoly(A,diag);n=len(f)-1
    # Synthetic division by t-1; f(1)=0 by row sums.
    q=[0]*n;q[-1]=f[-1]
    for i in range(n-2,-1,-1):q[i]=f[i+1]+q[i+1]
    assert f[0]+q[0]==0
    g=integer_gcd(*q);q=[v//g for v in q];a=q[-1]
    return [v*a**(len(q)-2-i) for i,v in enumerate(q[:-1])]+[1],a


def main():
    primes=set()
    for kind,(f,certs) in DATA.items():
        if kind=="NA":
            got,a=normalized_scaled(quotient(SIZES,"A"));assert a==2520 and got==f
        else:assert charpoly(quotient(SIZES,kind))==f
        print(kind, "quotient degree",len(f)-1, "coefficients",f)
        for p,want in certs:
            got,degrees=factor_degrees(f,p)
            assert got==want,(kind,p,got,want)
            primes.add(p)
            print("  prime",p,"gcd degrees",degrees,"factor degrees",got)
    M=prod(primes)
    print("Common congruence modulus:", M)
    # A size-preserving-residue deformation in every block.
    shifted=tuple(s+M*(i+1) for i,s in enumerate(SIZES))
    # Quotients for huge graphs are handled directly by block formula below.
    for kind,(f,certs) in DATA.items():
        # NA is a rational pencil; use the unscaled residual with leading unit
        # modulo p. All block degrees remain nonzero modulo the witness primes.
        if kind=="NA":
            q=direct_quotient(shifted,"A");fshift,a=normalized_scaled(q)
            assert all(a%p for p,_ in certs)
        else:fshift=charpoly(direct_quotient(shifted,kind))
        assert all(factor_degrees(fshift,p)[0]==want for p,want in certs)
    print("All 22 prime certificates and 8 exact determinants pass; congruence deformation passes.")


def direct_quotient(sizes,kind):
    N,m=sum(sizes),len(sizes)
    A=[[int(max(i,j)%2==1)*(sizes[j]-(i==j)) for j in range(m)] for i in range(m)]
    C=[[int(max(i,j)%2==0)*(sizes[j]-(i==j)) for j in range(m)] for i in range(m)]
    if kind=="MAX":return [[2*C[i][j] for j in range(m-1)] for i in range(m-1)]
    if kind=="MIN":return [[2*C[i][j] if max(i,j)<m-1 else sizes[j]-(i==j) for j in range(m)] for i in range(m)]
    J=[[sizes[j] for j in range(m)] for i in range(m)]
    if kind=="A":return A
    if kind=="Q":return [[A[i][j]+sum(A[i])*(i==j) for j in range(m)] for i in range(m)]
    if kind=="D":return [[J[i][j]+C[i][j]-(i==j) for j in range(m)] for i in range(m)]
    if kind=="S":return [[J[i][j]-2*A[i][j]-(i==j) for j in range(m)] for i in range(m)]
    if kind=="DQ":return [[J[i][j]+C[i][j]+(N-2+sum(C[i]))*(i==j) for j in range(m)] for i in range(m)]
    raise ValueError(kind)


if __name__=="__main__": main()
