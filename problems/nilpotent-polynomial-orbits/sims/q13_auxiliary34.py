#!/usr/bin/env python3
"""Exact two-point auxiliary certificate for quotient 13 (Python 3, SymPy).
No factorization, numerical approximation, or primality oracle is used.
"""
from collections import defaultdict
from math import comb, gcd
from sympy import ZZ, Matrix, Poly, symbols, resultant
from sympy.polys.rings import ring
from sympy.polys.matrices import DomainMatrix

A,c,k=symbols('A c k')
R,x,y=ring('k,c',ZZ)
# F = k(ak-1)[(a-1)(1+ca(a-1))k+1+(a-1)(c-1)]-R12(a)
Fs=[x*x+(y-2)*x-1, -x**3+(-2*y+1)*x*x+(-y+1)*x-1,
    (y+1)*x**3+(3*y-1)*x*x-1,-2*y*x**3-y*x*x-1,y*x**3-1]+[-R.one]*7
F=Poly(sum(f.as_expr()*A**i for i,f in enumerate(Fs)),A,c,k).as_expr()
assert F==Poly(k*(A*k-1)*((A-1)*(1+c*A*(A-1))*k+1+(A-1)*(c-1))-sum(A**i for i in range(12)),A,c,k).as_expr()


def series(center,N):
    """Monic quadratic relation k^2 + q1*k + q0 modulo (A-center)^N,F."""
    f=[sum((comb(j,i)*center**(j-i)*Fs[j] for j in range(i,12)),R.zero) for i in range(12)]
    assert f[0]==(x*x+(y-2)*x-1 if center==0 else x*x-x-12)
    coeff=[x*x]+[R.zero]*(N-1);rem=[]
    for i in range(N):
        h,r=coeff[i].div(f[0]);assert r.degree(x)<=1;rem.append(r)
        for j in range(1,min(12,N-i)):
            coeff[i+j]=coeff[i+j]-h*f[j]
    return [[{l:-int(z) for (j0,l),z in r.items() if j0==j} for r in rem] for j in (0,1)]


def crt_series(q0,q1,n,m):
    # q0 + A^n L(A-1), with L=(q1-q0(1+b))*(1+b)^(-n) mod b^m
    C=[defaultdict(int) for _ in range(m)]
    for i,d in enumerate(q1):
        for l,v in d.items():C[i][l]+=v
    for i,d in enumerate(q0):
        for h in range(min(i+1,m)):
            for l,v in d.items():C[h][l]-=comb(i,h)*v
    L=[defaultdict(int) for _ in range(m)]
    for i in range(m):
        for h in range(i+1):
            t=(-1)**h*comb(n+h-1,h)
            for l,v in C[i-h].items():L[i][l]+=t*v
    res=[defaultdict(int) for _ in range(n+m)]
    for i,d in enumerate(q0):res[i].update(d)
    for i,d in enumerate(L):
        for h in range(i+1):
            t=(-1)**(i-h)*comb(i,h)
            for l,v in d.items():res[n+h][l]+=t*v
    return [dict((l,v) for l,v in d.items() if v) for d in res]


def shifts(n,m,Q):
    N=n+m;out=[Q];poly={n+i:(-1)**(m-i)*comb(m,i) for i in range(m)}
    for i in range(1,N):
        prev=out[-1];cur=[defaultdict(int) for _ in range(N)]
        for h,d in enumerate(prev[:-1]):cur[h+1].update(d)
        for h,t in poly.items():
            for l,v in prev[-1].items():cur[h][l]-=t*v
        out.append([dict((l,v) for l,v in d.items() if v) for d in cur])
    return out


def auxiliary():
    n=m=12;N=n+m;qs0=series(0,n);qs1=series(1,m)
    ss=[shifts(n,m,crt_series(qs0[j],qs1[j],n,m)) for j in (0,1)]
    # For 1<=|c|<=|A|^2, |k|<2 |A|^(7/3)|c|^(-1/3).
    # Require every monomial to have weight at most 71/3.
    def allowed(i,l,j):return 3*i+7*j+2*max(0,3*l-j)<=71
    cols=[]
    for i in range(N):
        for l in range(max(0,(71-3*i-14+4)//6)+1):
            if allowed(i,l,2):cols.append((i,l))
    rows=defaultdict(dict)
    for j in (0,1):
        for ix,(i,l) in enumerate(cols):
            for h,d in enumerate(ss[j][i]):
                for z,b in d.items():
                    if not allowed(h,l+z,j):rows[(j,h,l+z)][ix]=b
    M=DomainMatrix(dict(enumerate(rows.values())),(len(rows),len(cols)),ZZ)
    assert M.shape==(649,120)
    ns=M.nullspace().to_Matrix();assert ns.shape==(5,120)
    Hs=[]
    for vec in ns.tolist():
        g=gcd(*vec);vec=[int(v//g) for v in vec]
        D={(i,l):v for (i,l),v in zip(cols,vec) if v}
        H={(i,l,2):v for (i,l),v in D.items()}
        for j in (0,1):
            d=defaultdict(int)
            for (i,l),v in D.items():
                for h,p in enumerate(ss[j][i]):
                    for z,b in p.items():d[(h,l+z,j)]+=v*b
            for key,v in d.items():
                if v:assert allowed(*key);H[key]=v
        hp=Poly.from_dict(H,(A,c,k));assert hp.degree(k)==2
        # All weights, and exact congruence checked directly by monic reduction.
        assert all(allowed(*mon) for mon,v in hp.terms())
        for center,qs in [(0,qs0),(1,qs1)]:
            D0=Poly(hp.as_expr(),k).nth(2)
            for j in (0,1):
                Q=sum(A**h*sum(v*c**l for l,v in d.items()) for h,d in enumerate(qs[j]))
                diff=Poly(Poly(hp.as_expr(),k).nth(j).subs(A,A+center)-D0.subs(A,A+center)*Q,A,c)
                assert all(i>=12 for (i,l),v in diff.terms() if v)
        Hs.append(hp)
    return Hs


def determinant_check(Hs):
    # Pair 0,1 of the exact integer nullspace gives the frozen certificate.
    # Resultants vanish at any common root of F and H.
    Rs=[]
    for H in Hs[:2]:
        R0=Poly(resultant(F,H.as_expr(),k),A,c)
        R0=R0.exquo(Poly(A**24*(A-1)**24,A,c)).primitive()[1]
        assert R0.degree_list()==(30,10)
        # Both top coefficients are divisible by A^2.
        assert all(i>=2 for (i,j),v in R0.terms() if j==10)
        Rs.append(R0)
    # The 20x20 Sylvester determinant in c is divisible by A^2.
    # Evaluating at A=3^50 modulo 3^150 proves that its A^2 coefficient
    # has 3-adic valuation 19. All higher terms vanish mod 3^150.
    mod=3**150;av=3**50;co=[]
    for r in Rs:
        pp=[0]*11
        for (i,j),v in r.terms():pp[10-j]=(pp[10-j]+int(v)*pow(av,i,mod))%mod
        co.append(pp)
    mat=Matrix([[0]*i+pp+[0]*(9-i) for pp in co for i in range(10)])
    z=int(mat.det(method='bareiss'))%mod
    assert z%3**119==0 and z%3**120!=0
    L=max(sum(abs(v) for v in H.coeffs()) for H in Hs[:2])
    assert 3**370 <= (8*L)**3 < 3**371
    print('exact two-point certificate: 5 auxiliaries; selected L1 =',L)
    print('Sylvester coefficient v3 = 19; threshold s >= 371')


def neighborhood_check():
    # Independently check the two roots modulo a^3 with c=2+a*d.
    d,z=symbols('d z');Q=F.subs(c,2+A*d)
    Np=8+4*(6-d)*A+(d*d-8*d+56)*A*A
    Nm=-8-4*(d+2)*A-d*(d+8)*A*A
    for N in (Np,Nm):
        P=Poly(512*Q.subs(k,N/8),A,d)
        assert all(i>=3 for (i,j),v in P.terms() if v)
    hits=[]
    for s in range(6,12):
        for a in (3**s,-3**s):
            for d0 in range(-15,16):
                if d0==0:continue
                for n0 in (d0*d0-12*d0+88,-d0*d0-12*d0-16):
                    if (n0-32)*(n0+24)%(a-1)==0:hits.append((s,a,d0,n0))
    assert not hits
    assert max(abs((n-32)*(n+24)) for d0 in range(-15,16) for n in (d0*d0-12*d0+88,-d0*d0-12*d0-16))==238337
    # If c=2 mod a^2, the positive first-order root k=1+3a
    # must divide (3^12-1)/4=132860. Test the only possible s>=3.
    hits=[]
    for s in range(3,12):
        for a in (3**s,-3**s):
            k0=1+3*a
            if 132860%k0==0:hits.append((a,k0))
    assert hits==[(243,730)]
    a,k0=hits[0];assert sum(a**i for i in range(12))%(k0*(a*k0-1))!=0
    print('coefficient neighborhood and exceptional residue tests PASS')


if __name__=='__main__':
    determinant_check(auxiliary())
    neighborhood_check()
