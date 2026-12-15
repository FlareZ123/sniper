#!/usr/bin/env python3
"""Exact divisor-and-square integrality test for every four-run threshold word.

No numerical roots, graph-order cutoff, or assumption of simple roots in the
criterion. Finite tests below compare it with independent exact splitting.
"""
from itertools import permutations, product, combinations_with_replacement
from math import isqrt

KINDS=("A","D","S","DQ","MAX","MIN")


def divisors(n):
    assert n>0
    low=[];high=[]
    for i in range(1,isqrt(n)+1):
        if n%i==0:
            low.append(i)
            if i*i!=n:high.append(n//i)
    return low+high[::-1]


def square(n):
    if n<0:return None
    r=isqrt(n)
    return r if r*r==n else None


def quadratic(m,b):
    z=square(m*m-4*b)
    if z is None:return None
    assert (m+z)%2==0
    return ((m+z)//2,(m-z)//2)


def integer_roots(T,U,V,W):
    """Return all four integer roots, or None, from the coefficient criterion."""
    K=T*T*T-4*T*U+8*V
    if K==0:
        if T%2:return None
        m=T//2;B=U-m*m
        z=square(B*B-4*W)
        if z is None:return None
        assert (B+z)%2==0
        b,d=(B+z)//2,(B-z)//2
        r,s=quadratic(m,b),quadratic(m,d)
        return tuple(sorted(r+s)) if r is not None and s is not None else None
    for h in divisors(abs(K)):
        if (T+h)%2:continue
        m,n=(T+h)//2,(T-h)//2
        B=U-m*n
        z=T*h-K//h
        if z%4:continue
        z//=4
        if (B+z)%2:continue
        b,d=(B+z)//2,(B-z)//2
        if b*d!=W:continue
        r,s=quadratic(m,b),quadratic(n,d)
        if r is not None and s is not None:
            return tuple(sorted(r+s))
    return None


def coeffs(a,b,c,d,kind):
    """T,U,V,W of x^4-T*x^3+U*x^2-V*x+W after integral shift."""
    h=a+c-2
    if kind in ("A","D","S","MAX"):
        l={"A":-1,"D":1,"S":-2,"MAX":2}[kind]
        v1=l*h;v2=-l*l*(a+b*c+c-1);v3=-l**3*b*c*(a-1)
        if kind=="MAX":return v1,v2,v3,0
        u1=a+b+c+l*h
        u2=l*(b*(a-2)-(l+1)*(a+b*c+c-1)-1)
        u3=-b*l*l*(a-1)*((l+1)*c+1)
    elif kind=="DQ":
        v1=a+b+2*c+2*h;v2=(a+h)*(b+c+h)+c*(c+2*h);v3=2*c*h*(h+1)
        u1=2*a+2*b+3*c+2*h
        u2=(2*a+h)*(b+c)-a*b+(2*a+h)*(b+2*c+h)-4*a*c+(b+c)*(b+2*c+h)-4*b*c
        u3=(2*a+h)*((b+c)*(b+2*c+h)-4*b*c)-a*b*(b-2*c+h)-4*a*c*c
    elif kind=="MIN":
        v1=a-b+c-1;v2=-2*b*(a+c-1)-1;v3=-b*(2*a-1)*(2*c-1)-(a+c-1)
        u1=2*a+2*c-1;u2=-4*b*c-1;u3=-4*b*c*(2*a-1)-2*a-2*c+1
    else:raise ValueError(kind)
    return u1+d,u2+d*v1,u3+d*v2,d*v3


def direct_matrix(a,b,c,d,kind):
    s=(a,b,c,d);N=sum(s)
    A=[[int(max(i,j)%2==1)*(s[j]-(i==j)) for j in range(4)] for i in range(4)]
    C=[[s[j]-(i==j)-A[i][j] for j in range(4)] for i in range(4)]
    D=[[s[j]+C[i][j]-(i==j) for j in range(4)] for i in range(4)]
    if kind=="A":return [[A[i][j]+(i==j) for j in range(4)] for i in range(4)]
    if kind=="D":return [[D[i][j]+(i==j) for j in range(4)] for i in range(4)]
    if kind=="S":return [[2*(i==j)+2*A[i][j]-s[j] for j in range(4)] for i in range(4)]
    if kind=="DQ":return [[D[i][j]+(sum(D[i])-N+2)*(i==j) for j in range(4)] for i in range(4)]
    if kind=="MAX":return [[2*C[i][j] if i<3 and j<3 else 0 for j in range(4)] for i in range(4)]
    if kind=="MIN":return [[2*C[i][j]+(i==j) if i<3 and j<3 else s[j] for j in range(4)] for i in range(4)]
    raise ValueError(kind)


PERMS=[(p,(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))) for p in permutations(range(4))]


def determinant_coeffs(M):
    """Independent Leibniz determinant, ascending polynomial arithmetic."""
    f=[0]*5
    for p,sign in PERMS:
        u=[sign]
        for i,j in enumerate(p):
            v=[0]*(len(u)+int(i==j))
            for k,x in enumerate(u):
                v[k]-=M[i][j]*x
                if i==j:v[k+1]+=x
            u=v
        for k,x in enumerate(u):f[k]+=x
    assert f[4]==1
    return -f[3],f[2],-f[1],f[0]


def direct_split(f,bound):
    """Independent exact synthetic division through a rigorous root bound."""
    f=list(f);roots=[]
    for r in range(-bound,bound+1):
        while len(f)>1:
            q=[f[0]]
            for x in f[1:-1]:q.append(x+r*q[-1])
            if f[-1]+r*q[-1]!=0:break
            roots.append(r);f=q
    return tuple(roots) if len(f)==1 else None


def replay_graphs(N=9):
    count=0;hits={k:0 for k in KINDS};zero=0
    for a,b,c,d in product(range(1,N+1),repeat=4):
        for kind in KINDS:
            f=coeffs(a,b,c,d,kind);M=direct_matrix(a,b,c,d,kind)
            assert f==determinant_coeffs(M),(a,b,c,d,kind,f)
            T,U,V,W=f;K=T**3-4*T*U+8*V
            zero+=K==0
            # Eigenvalues of any matrix have absolute value <= max row 1-norm.
            bound=max(sum(abs(x) for x in row) for row in M)
            got=integer_roots(*f);want=direct_split([1,-T,U,-V,W],bound)
            assert got==want,(a,b,c,d,kind,f,got,want)
            hits[kind]+=got is not None;count+=1
    print('Exact graph quotient comparisons:',count,'K=0 cases:',zero,'integral counts:',hits)


def replay_arbitrary():
    count=0;zero=0
    for T,U,V,W in product(range(-6,7),repeat=4):
        got=integer_roots(T,U,V,W)
        want=direct_split([1,-T,U,-V,W],1+max(map(abs,(T,U,V,W))))
        assert got==want,(T,U,V,W,got,want)
        count+=1;zero+=T**3-4*T*U+8*V==0
    for r in combinations_with_replacement(range(-12,13),4):
        T=sum(r);U=sum(r[i]*r[j] for i in range(4) for j in range(i+1,4))
        V=sum(r[i]*r[j]*r[k] for i in range(4) for j in range(i+1,4) for k in range(j+1,4))
        W=r[0]*r[1]*r[2]*r[3]
        assert integer_roots(T,U,V,W)==r
        count+=1;zero+=T**3-4*T*U+8*V==0
    print('Arbitrary quartic comparisons:',count,'K=0 cases:',zero)


if __name__=="__main__":
    replay_arbitrary();replay_graphs()
    print('PASS: exact four-run divisor-and-square criterion, all matrices')
