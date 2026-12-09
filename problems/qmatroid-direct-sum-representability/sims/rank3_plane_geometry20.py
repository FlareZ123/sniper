#!/usr/bin/env python3
"""Exact Frobenius/base scheme census for quinary constant-rank-three planes.

Usage: python rank3_plane_geometry20.py < rank3_plane_census20.out
Requires SymPy. All ideals, quotient reductions, and linear algebra over F5.
"""
import collections
import itertools
import sys
import sympy as sp

q = 5
X = sp.Matrix([[0,1,0,0],[0,0,1,0],[0,0,0,1]])
Y = sp.Matrix([[-1,0,0,0],[0,-1,0,0],[0,0,-1,0]])
x,y = sp.symbols('x y')
bv = sp.symbols('b0:4')

def rank(a):
    a = [list(map(lambda x: int(x)%q,row)) for row in a]
    r=0
    for c in range(len(a[0]) if a else 0):
        i=next((i for i in range(r,len(a)) if a[i][c]),None)
        if i is None: continue
        a[i],a[r]=a[r],a[i]
        k=pow(a[r][c],-1,q)
        a[r]=[(v*k)%q for v in a[r]]
        for i in range(r+1,len(a)):
            if a[i][c]:
                k=a[i][c]
                a[i]=[(u-k*v)%q for u,v in zip(a[i],a[r])]
        r+=1
    return r

def mul(a,b):
    n=len(a)
    return [[sum(a[i][k]*b[k][j] for k in range(n))%q for j in range(n)] for i in range(n)]

def scheme(polys,vars):
    if not vars:
        return (0,()) if any(int(p)%q for p in polys) else (1,(1,))
    G=sp.groebner(polys,*vars,modulus=q,order='grevlex')
    if len(G.polys)==1 and G.polys[0].is_one: return 0,()
    if not G.is_zero_dimensional: raise RuntimeError(f'not zero dimensional: {G}')
    lm=[tuple(p.LM(order=G.order).exponents) for p in G.polys]
    nvars=len(vars)
    def standard(m):
        return not any(all(a>=b for a,b in zip(m,l)) for l in lm)
    S={(0,)*nvars}; todo=list(S)
    while todo:
        m=todo.pop()
        for i in range(nvars):
            c=list(m);c[i]+=1;c=tuple(c)
            if c not in S and standard(c):
                S.add(c);todo.append(c)
    bas=sorted(S);n=len(bas)
    index={m:i for i,m in enumerate(bas)}
    assert n<=30, n
    # Frobenius on the finite quotient. Its stable image is the reduced
    # quotient; fixed dimensions ignore the nilpotent ideal automatically.
    F=[[0]*n for _ in range(n)]
    for j,m in enumerate(bas):
        mon=sp.prod(v**(q*e) for v,e in zip(vars,m))
        rem=sp.Poly(G.reduce(mon)[1],*vars,modulus=q)
        for mm,co in rem.terms():
            if co: F[index[mm]][j]=int(co)%q
    power=[[int(i==j) for j in range(n)] for i in range(n)]
    fixed=[0]
    for k in range(1,n+1):
        power=mul(power,F)
        fixed.append(n-rank([[(power[i][j]-int(i==j))%q for j in range(n)] for i in range(n)]))
    # fixed[k] = sum_d gcd(k,d) * m_d, use divisor inversion.
    multiples=[0]*(n+1)
    for k in range(1,n+1):
        val=fixed[k]-sum(int(sp.totient(d))*multiples[d] for d in range(1,k) if k%d==0)
        phi=int(sp.totient(k));assert val%phi==0
        multiples[k]=val//phi
    count=[0]*(n+1)
    for d in range(n,0,-1):
        count[d]=multiples[d]-sum(count[j] for j in range(2*d,n+1,d))
        assert count[d]>=0
    degrees=tuple(d for d in range(1,n+1) for _ in range(count[d]))
    assert sum(degrees)==rank(power)
    assert len(degrees)==fixed[1]
    return n,degrees

def proj_scheme(polys,vars):
    length=0;degrees=[]
    for i,v in enumerate(vars):
        sub={a:0 for a in vars[:i]};sub[v]=1
        l,ds=scheme([p.subs(sub) for p in polys],vars[i+1:])
        length+=l;degrees.extend(ds)
    support=tuple(sorted(degrees))
    if not support: return 0,()
    # The disjoint strata determine support, but cutting earlier coordinates
    # to zero can truncate nilpotent thickening. Find one F-rational affine
    # chart containing the entire support to obtain the actual scheme length.
    forms=[]
    for i in range(len(vars)):
        forms.append(tuple(int(j==i) for j in range(len(vars))))
    forms.extend(a for a in itertools.product(range(q),repeat=len(vars))
                 if any(a) and next(x for x in a if x)==1)
    for a in forms:
        i=next(i for i,v in enumerate(a) if v)
        other=vars[:i]+vars[i+1:]
        v=pow(a[i],-1,q)*(1-sum(a[j]*vars[j] for j in range(len(vars)) if j!=i))
        n,ds=scheme([p.subs(vars[i],v) for p in polys],other)
        if ds==support:
            assert n>=length
            return n,ds
    raise RuntimeError('No affine chart containing support')

def maxmin(A):
    return [(-1)**i*A[:,[j for j in range(4) if j!=i]].det() for i in range(4)]

def code_matrix(code):
    entries=[0,0]
    for _ in range(10):entries.append(code%5);code//=5
    assert code==0
    return sp.Matrix(3,4,entries)

def geom(code):
    P=code_matrix(code)
    R=x*X+y*Y+P
    Z=scheme(maxmin(R),(x,y))
    assert Z[0]==6 and 1 not in Z[1]
    # Swap the matrix parameter and row factors, compute on all patches.
    s=sp.symbols('s0:3')
    M=sp.Matrix.vstack(*[sp.Matrix([s])*A for A in [X,Y,P]])
    Z2=proj_scheme(maxmin(M),s)
    assert Z2[0]==6 and Z2[1]==Z[1],(code,Z,Z2)
    # No rank-one base points; verify their literal affine ideal is empty.
    assert scheme([R[list(i),list(j)].det() for i in itertools.combinations(range(3),2) for j in itertools.combinations(range(4),2)],(x,y))==(0,())
    # For determinant surface rank-one locus use 2-minors of N(b).
    b=sp.Matrix(bv)
    N=sp.Matrix.hstack(*[A*b for A in [X,Y,P]])
    minors=[N[list(i),list(j)].det() for i in itertools.combinations(range(3),2) for j in itertools.combinations(range(3),2)]
    D=proj_scheme(minors,bv)
    assert sum(D[1])<=6
    det=N.det()
    J=proj_scheme([sp.diff(det,b) for b in bv],bv)
    return Z,D,J

def main():
    reps=[]
    for line in sys.stdin:
        x=line.split()
        if len(x)==5 and all(v.isdigit() for v in x): reps.append(tuple(map(int,x)))
    assert len(reps)==216,len(reps)
    stats=collections.Counter();zstat=collections.Counter();dstat=collections.Counter();jstat=collections.Counter()
    for code,marked,pure,quad,common in reps:
        Z,D,J=geom(code)
        assert Z[1].count(2)==quad
        assert D[1].count(1)==common
        k=(Z,D,J)
        stats[k]+=1;zstat[Z]+=1;dstat[D]+=1;jstat[J]+=1
        print(code,marked,pure,quad,common, Z,D,J,flush=True)
    for title,d in [('base',zstat),('rank-one',dstat),('singular',jstat),('joint',stats)]:
        print(title,len(d))
        for k,v in sorted(d.items()):print(k,v)
if __name__=='__main__':main()
