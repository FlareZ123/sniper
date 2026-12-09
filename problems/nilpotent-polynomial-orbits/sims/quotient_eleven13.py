#!/usr/bin/env python3
"""Exact two-point auxiliary certificate, normalized quotient 11.
Python 3 + SymPy. All searches are followed by exact certificate checks.
No factorization, numerical approximation or primality oracle is used.
"""
from collections import defaultdict
from math import comb, gcd
from sympy import ZZ, Poly, symbols, resultant
from sympy.polys.rings import ring
from sympy.polys.matrices import DomainMatrix

A,c,k=symbols('A c k')
R,x,y=ring('k,c',ZZ)
Fs=[x*x+(y-2)*x-1, -x**3+(-2*y+1)*x*x+(-y+1)*x-1,
    (y+1)*x**3+(3*y-1)*x*x-1,-2*y*x**3-y*x*x-1,y*x**3-1]+[-R.one]*5
F=Poly(sum(f.as_expr()*A**i for i,f in enumerate(Fs)),A,c,k).as_expr()
assert F==Poly(k*(A*k-1)*((A-1)*(1+c*A*(A-1))*k+1+(A-1)*(c-1))-sum(A**i for i in range(10)),A,c,k).as_expr()

def series(center,N):
    f=[sum((comb(l,i)*center**(l-i)*Fs[l] for l in range(i,10)),R.zero) for i in range(10)]
    assert f[0]==(x*x+(y-2)*x-1 if center==0 else x*x-x-10)
    coeff=[x*x]+[R.zero]*(N-1);rem=[]
    for i in range(N):
        h,r=coeff[i].div(f[0]);assert r.degree(x)<=1;rem.append(r)
        for l in range(1,min(10,N-i)):
            coeff[i+l]=coeff[i+l]-h*f[l]
    return [[{l:-int(z) for (j0,l),z in r.items() if j0==j} for r in rem] for j in (0,1)]

def crt_series(q0,q1,n,m):
    C=[defaultdict(int) for _ in range(m)]
    for i,d in enumerate(q1):
        for l,v in d.items():C[i][l]+=v
    for i,d in enumerate(q0):
        for h in range(min(i+1,m)):
            for l,v in d.items():C[h][l]-=comb(i,h)*v
    L=[defaultdict(int) for _ in range(m)]
    for i in range(m):
        for h in range(i+1):
            v0=(-1)**h*comb(n+h-1,h)
            for l,v in C[i-h].items():L[i][l]+=v0*v
    res=[defaultdict(int) for _ in range(n+m)]
    for i,d in enumerate(q0):res[i].update(d)
    for i,d in enumerate(L):
        for h in range(i+1):
            v0=(-1)**(i-h)*comb(i,h)
            for l,v in d.items():res[n+h][l]+=v0*v
    return [dict((l,v) for l,v in d.items() if v) for d in res]

def shifts(n,m,Q):
    N=n+m;out=[Q];poly={n+i:(-1)**(m-i)*comb(m,i) for i in range(m)}
    for i in range(1,N):
        prev=out[-1];cur=[defaultdict(int) for _ in range(N)]
        for h,d in enumerate(prev[:-1]):cur[h+1].update(d)
        for h,t0 in poly.items():
            for l,v in prev[-1].items():cur[h][l]-=t0*v
        out.append([dict((l,v) for l,v in d.items() if v) for d in cur])
    return out

def auxiliary():
    n=m=13;N=n+m;qs0=series(0,n);qs1=series(1,m)
    ss=[shifts(n,m,crt_series(qs0[z],qs1[z],n,m)) for z in (0,1)]
    # weight i+(5/3)j+(19/6)max(0,l-j/3) <= 26-1/3
    def allowed(i,l,j):return 18*i+30*j+19*max(0,3*l-j)<=462
    cols=[]
    for i in range(N):
        for l in range(12):
            if allowed(i,l,2):cols.append((i,l))
    rows=defaultdict(dict)
    for ix,(i,l) in enumerate(cols):
        for z in (0,1):
            for h,d in enumerate(ss[z][i]):
                for p,b in d.items():
                    if not allowed(h,l+p,z):rows[(z,h,l+p)][ix]=b
    M=DomainMatrix(dict(enumerate(rows.values())),(len(rows),len(cols)),ZZ)
    assert M.shape==(674,109)
    ns=M.nullspace().to_Matrix();assert ns.shape==(2,109)
    Hs=[]
    for vec in ns.tolist():
        g=gcd(*vec);vec=[int(v//g) for v in vec]
        D={(i,l):v for (i,l),v in zip(cols,vec) if v}
        H={(i,l,2):v for (i,l),v in D.items()}
        for z in (0,1):
            d=defaultdict(int)
            for (i,l),v in D.items():
                for h,p in enumerate(ss[z][i]):
                    for p0,b in p.items():d[(h,l+p0,z)]+=v*b
            for key,v in d.items():
                if v:assert allowed(*key);H[key]=v
        hp=Poly.from_dict(H,(A,c,k));assert all(allowed(*mon) for mon,v in hp.terms())
        assert hp.degree(k)==2
        # Directly check local congruences, using the monic reductions above.
        for center,qs in [(0,qs0),(1,qs1)]:
            D0=Poly(hp.as_expr(),k).nth(2)
            for z in (0,1):
                Q=sum(A**h*sum(v*c**l for l,v in d.items()) for h,d in enumerate(qs[z]))
                diff=Poly(Poly(hp.as_expr(),k).nth(z).subs(A,A+center)-D0.subs(A,A+center)*Q,A,c)
                assert all(i>=13 for (i,l),v in diff.terms() if v)
        Hs.append(hp)
    return Hs

def verify(Hs):
    L=max(sum(abs(int(v)) for v in H.coeffs()) for H in Hs)
    assert L==1997894063255494360987905347539427592
    assert 3**233<=(8*L)**3<3**234
    rs=[]
    for H in Hs:
        r=Poly(resultant(F,H.as_expr(),k),A,c)
        r=r.exquo(Poly(A**27*(A-1)**26,A,c)).primitive()[1]
        assert r.degree_list()==(32,8)
        rs.append(r)
    # Constant terms of the c-resultant at A=0. Specialization preserves
    # the degrees in c, so ordinary resultant of the two specializations
    # is the constant coefficient of their Sylvester determinant.
    s0,s1=[r.as_expr().subs(A,0) for r in rs]
    assert Poly(s0,c).degree()==Poly(s1,c).degree()==8
    z=int(resultant(s0,s1,c))
    assert z%3**8==0 and z%3**9!=0
    # Exact cutoffs for the elementary height/norm estimates.
    assert 3**(7*133)*2**114 <= 9**114*(2*106**10)**18 < 3**(7*134)*2**114
    assert 2*26**13>27**13
    assert 51*27<=106*13
    print('two exact auxiliaries, each 178 terms; L1 max =',L)
    print('constant resultant valuation 8; norm threshold 134; auxiliary threshold 234: PASS')

if __name__=='__main__':
    verify(auxiliary())
