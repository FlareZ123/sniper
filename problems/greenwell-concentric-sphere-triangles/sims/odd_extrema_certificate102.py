"""Exact polynomial antiderivatives and monotonicity certificates in odd d.
No floating point calculations are used. Requires SymPy.
"""
from math import comb, factorial
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from functools import lru_cache
from time import time

R,x,y=ring('x,y',QQ)
ONE=R.one; ZERO=R.zero


def role_numerator(m, a,b,c,role):
    """Return even,odd polynomials in h modulo h^2=b^2+c^2-a^2.
    Divide their sum even+h*odd by (abc)^(2m-1).
    """
    a,b,c=map(R, (a,b,c))
    H=b*b+c*c-a*a
    E=2*a*a-b*b-c*c
    U=b+c; V=c-b
    cd=QQ(factorial(2*m),4**m*factorial(m)*factorial(m-1))
    pref=cd/4**(m-1)
    def mul(p,q):
        p0,p1=p; q0,q1=q
        return p0*q0+H*p1*q1,p0*q1+p1*q0
    def add(p,q):return p[0]+q[0],p[1]+q[1]
    def sub(p,q):return p[0]-q[0],p[1]-q[1]
    def scale(p,k):return p[0]*k,p[1]*k
    def powers(p,n):
        out=[(ONE,ZERO)]
        for i in range(n):out.append(mul(out[-1],p))
        return out
    @lru_cache(None)
    def ordinary_power(which,n):
        return {'a':a,'U':U,'V':V,'E':E}[which]**n
    endpoint_defs={
        'U':((U,ZERO),None), 'V':((V,ZERO),None),
        'ap':((a,ONE),(a,-ONE)), 'am':((a,-ONE),(a,ONE)),
        'hp':((a,ONE),(a,-ONE)), 'hm':((-a,ONE),(-a,-ONE))
    }
    keys={'small':['hm','hp','V'],'middle':['U','V'],'large':['ap','am']}[role]
    power_cache={key:(powers(endpoint_defs[key][0],6*m),powers(endpoint_defs[key][1],2*m) if endpoint_defs[key][1] else None) for key in keys}
    # Coefficients of ((U^2-s^2)*(s^2-V^2))^(m-1).
    D=[ZERO for _ in range(2*m-1)]
    for i in range(m):
        for j in range(m):
            c0=QQ((-1)**(i+m-1-j)*comb(m-1,i)*comb(m-1,j))
            D[i+j]+=c0*ordinary_power('U',2*(m-1-i))*ordinary_power('V',2*(m-1-j))
    # G: primitive of density. J: primitive of odd-cap correction.
    # All coefficients are multiplied by common denominator (abc)^(2m-1).
    G={2*j+2:pref*a**(2*m-1)*dj/(2*j+2) for j,dj in enumerate(D)}
    J={}
    for k in range(m):
        c1=-pref*cd*QQ((-1)**k*comb(m-1,k),(2*k+1)*2**(2*k+1))
        apow=ordinary_power('a',2*m-2*k-2)
        for l in range(2*k+2):
            coeff=c1*comb(2*k+1,l)*apow*ordinary_power('E',2*k+1-l)
            for j,dj in enumerate(D):
                p=2*(j+l-k)+1
                J[p]=J.get(p,ZERO)+coeff*dj/p
    @lru_cache(None)
    def evaluate(which,key):
        ans=(ZERO,ZERO); po,conj=power_cache[key]
        for p,coeff in (G if which=='G' else J).items():
            if p>=0:
                term=po[p]
            elif key in ('U','V'):
                coeff=coeff.exquo(ordinary_power(key,-p)); term=(ONE,ZERO)
            else:
                coeff=coeff.exquo(ordinary_power('E',-p)); term=conj[-p]
            ans=add(ans,scale(term,coeff))
        return ans
    def Gval(key):return evaluate('G',key)
    def Jval(key):return evaluate('J',key)
    if role=='small':
        return add(sub(scale(add(Gval('hm'),Gval('hp')),QQ(1,2)),Gval('V')),sub(Jval('hp'),Jval('hm')))
    if role=='middle':
        return add(scale(sub(Gval('U'),Gval('V')),QQ(1,2)),sub(Jval('U'),Jval('V')))
    if role=='large':
        return add(scale(sub(Gval('ap'),Gval('am')),QQ(1,2)),sub(Jval('ap'),Jval('am')))
    raise ValueError(role)


def forms(m):
    small=role_numerator(m,x,y,1,'small')
    mid=role_numerator(m,y,x,1,'middle')
    large=role_numerator(m,1,x,y,'large')
    assert small[1]==mid[1]==large[0]==ZERO
    return small[0]+mid[0],large[1]


# Exact certificates of total-probability monotonicity on ordered radii.
S,s,t=ring('s,t',QQ)
H,u,v,w=ring('u,v,w',QQ)


def even_poly(P):
    assert all(i%2==0 and j%2==0 for i,j in P)
    return S.from_dict({(i//2,j//2):c for (i,j),c in P.items()})


def homogen(P,s_form,t_form,one_form):
    n=max(sum(e) for e in P)
    powers=[[H.one] for _ in range(3)]
    for pp,form in zip(powers,(s_form,t_form,one_form)):
        for i in range(n):pp.append(pp[-1]*form)
    out=H.zero
    for (i,j),c in P.items():
        out+=c*powers[0][i]*powers[1][j]*powers[2][n-i-j]
    return out


def positive_coefficients(P):
    assert P and all(c>0 for c in P.values())


def certificate(m):
    """Returns a verified finite certificate, or raises on a missing sign."""
    start=time(); B,G=forms(m); k=2*m-1; delta=x*x+y*y-1
    bx=x*B.diff(x)-k*B
    rx=delta*(x*G.diff(x)-k*G)+x*x*G
    A=homogen(even_poly((-bx).exquo(x)),u,u+v,u+v+w)
    C=homogen(even_poly((-bx-x*rx.exquo(delta)).exquo(x)),u+w,u+v+w,2*u+v+w)
    positive_coefficients(A); positive_coefficients(C)
    assert any(i>0 and j==l==0 for i,j,l in A)
    assert any(i>0 and j==0 for i,j,l in C)
    assert any(j>0 and i==0 for i,j,l in C)
    # Substitute x=y in numerators without changing the positive denominator.
    diag=lambda P:sum((c*y**(i+j) for (i,j),c in P.items()),ZERO)
    Bd,Gd=diag(B),diag(G); delta1=2*y*y-1
    by=y*Bd.diff(y)-2*k*Bd
    ry=delta1*(y*Gd.diff(y)-2*k*Gd)+2*y*y*Gd
    A1=homogen(even_poly((-by).exquo(y)),H.zero,u,u+w)
    C1=homogen(even_poly((-by-y*ry.exquo(delta1)).exquo(y)),H.zero,u+w,2*u+w)
    positive_coefficients(A1); positive_coefficients(C1)
    assert any(i>0 and j==l==0 for i,j,l in A1)
    assert any(i>0 and j==0 for i,j,l in C1)
    equal=B.evaluate([(x,1),(y,1)])+G.evaluate([(x,1),(y,1)])
    print(f'd={2*m+1}: monomial counts {len(A)},{len(C)},{len(A1)},{len(C1)}; minimum {equal}; {time()-start:.3f}s',flush=True)
    return equal


if __name__ == '__main__':
    import sys
    for m in map(int,sys.argv[1:] or range(2,11)):
        assert m>=2
        certificate(m)
