#!/usr/bin/env python3
"""Exact scalar elimination checks for the ten-vertex sphere theorem.
Python 3 + SymPy. No floating-point, graph enumeration, numerical rank tests,
modular Groebner transfer, or external executables. The geometric proof is
in im-results/ten-vertex-immersion-lower-bound-agent27.md.
"""
from itertools import combinations
import sympy as s
from sympy.polys.rings import ring
from sympy.polys.domains import GF, ZZ

x, y, z, w, u = s.symbols('x y z w u')
p = 101

def num(f):
    return s.cancel(f).as_numer_denom()[0]

def L(k,X):
    return s.cancel((4-X)/2*(1-s.chebyshevt(k,(2-X)/(4-X))))

def H(A,B,C,W):
    return (4-W)*(2*A*B+2*A*C+2*B*C-A*A-B*B-C*C)-4*A*B*C

def path_checks():
    assert L(3,L(5,s.Integer(1)))-1 == s.Rational(311696,104329)
    cases={
      'd7-3,4':(num(L(4,z)-L(3,x)),num(H(x,z,1,L(3,x)))),
      'path-2,0,4,0':(num(L(4,z)-L(2,x)),num(H(x,z,L(2,L(2,x)),L(2,x)))),
      'path-3,0,3,0':(num(L(3,z)-L(3,x)),num(H(x,z,L(2,L(3,x)),L(3,x)))),
      'path-2,0,3,1':(num(H(L(3,x),z,1,L(3,z))),num(H(x,L(3,z),1,L(3,x))))}
    specs=[(1,3,2,16),(1,3,2,47),(3,2,2,-14),(1,4,4,25)]
    for (name,(P,Q)),(a,d,e,r) in zip(cases.items(),specs):
        assert (s.degree(P,z),s.degree(Q,z)) == (d,e)
        pp=s.Poly(P.subs(x,a),z,modulus=p);qq=s.Poly(Q.subs(x,a),z,modulus=p)
        assert (pp.degree(),qq.degree()) == (d,e)
        assert int(pp.resultant(qq)) % p == r % p
        assert s.gcd(pp,qq).degree()==0
        print('PASS',name,'degrees',(d,e),'x=',a,'res mod101=',r%p,flush=True)

def arc_poly(k,x,y,z):
    # X=x, Y=y, Z=z are v-center squares; center triangle edges=1.
    m=(x+y-1)/2;n=(x+z-1)/2;l=(y+z-1)/2
    b2=y-m*m/x;c2=z-n*n/x;bc=l-m*n/x;G=b2*c2-bc*bc
    a=(y-m)/2;b=(z-n)/2;R=1-x/4
    C=s.chebyshevt(k,(2-x)/(4-x));m0=C*bc;d2=(1-C*C)*G
    t=s.cancel(R*(b2*c2-m0*m0-d2)-a*a*c2-b*b*b2+2*a*b*m0)
    v=s.cancel(2*(a*b-R*m0))
    return s.factor(s.cancel(t*t-v*v*d2))

def triangle_checks():
    polys={}
    for k,D in [(1,4),(2,12),(3,13)]:
        f,d=arc_poly(k,x,y,z).as_numer_denom()
        # Denominator only nonzero constant and powers of x and x-4.
        assert all(g in (x,x-4) for g,e in s.factor_list(d)[1])
        polys[k]=s.Poly(f,x,y,z,domain=ZZ)
        assert polys[k].degree_list()==(D,4,4)
    for lengths,t,expected in [((1,2,3),2,(64,68,160)),((2,3,1),5,(68,32,62)),((3,1,2),5,(32,64,56)),((2,2,2),2,(64,64,140))]:
        expr=[polys[k].as_expr().xreplace({x:a,y:b,z:c}) for k,a,b,c in zip(lengths,[x,y,z],[y,z,x],[z,x,y])]
        deg=[s.degree(f,z) for f in expr]
        R,Z,Y=ring('z,y',GF(p));q=[R.from_expr(f.subs(x,t)) for f in expr]
        assert [f.degree(0) for f in q]==deg
        res=[q[i].resultant(q[j]) for i,j in combinations(range(3),2)]
        got=tuple(f.degree() for f in res)
        assert got==expected
        bound=deg[1]*s.degree(expr[0],y)+deg[0]*s.degree(expr[1],y)
        assert got[0]==bound  # degree preservation, not mere modular gcd
        assert res[0].gcd(res[1]).gcd(res[2]).degree()==0
        print('PASS inner triangle',lengths,'x=',t,'res degrees',got,'preserved bound',bound,'gcd=1',flush=True)

def anti_polys():
    N=lambda x:(1-x)**2/(4*(1-u))+(2*u-x)**2/(4*u*(4*u-1))+x*x/(4*u)
    DA=lambda x,y:(x-y)**2/(4*u*(1-u))+(4*u-x-y)**2/(4*u*(4*u-1))
    DB=lambda x,y:(2-x-y)**2/(4*(1-u))+(x-y)**2/(4*u-1)
    DO=lambda x,y:(2-x-y)**2/(4*(1-u))+(4*u-x-y)**2/(4*u*(4*u-1))+(x-y)**2/(4*u)
    A=num(DA(x,y)-N(x)*N(y));B=num(DB(x,y)-N(x)*N(y))
    O=num((4*N(x)*N(z)-DO(x,z))*(4*N(y)*N(w)-DO(y,w))-4*N(x)*N(z)*N(y)*N(w))
    assert s.Poly(A,u,x,y,domain=ZZ).degree_list()==(5,2,2)
    assert s.Poly(B,u,x,y,domain=ZZ).degree_list()==(4,2,2)
    assert s.Poly(O,u,x,y,z,w,domain=ZZ).degree_list()==(10,2,2,2,2)
    return A,B,O

def anti_mod(A,B,O,t):
    # R=Res_y(A(x,y),B(z,y)); C=Res_y(Res_w(O,B(x,w)),A(x,y)).
    # The second elimination takes at most 4 coefficients of A and 2 of
    # the first resultant, so deg_x C<=24, deg_z C<=8.
    T,Y,Z,X=ring('y,z,x',GF(p));a=T.from_expr(A.subs(u,t));b=T.from_expr(B.xreplace({x:z}).subs(u,t))
    assert a.degree(0)==b.degree(0)==2
    r=a.resultant(b)
    R,Z,X=ring('z,x',GF(p));r=R.from_expr(r.as_expr());rr=R.from_expr(r.as_expr().xreplace({x:z,z:x}))
    assert r.degrees()==rr.degrees()==(4,4)
    T,W,Y,Z,X=ring('w,y,z,x',GF(p));o=T.from_expr(O.subs(u,t));b=T.from_expr(B.xreplace({y:w}).subs(u,t))
    assert o.degree(0)==b.degree(0)==2
    c=o.resultant(b);assert c.degrees()==(4,4,8)
    a=c.ring.from_expr(A.subs(u,t));assert a.degree(0)==2
    c=c.resultant(a);c=R.from_expr(c.as_expr());assert c.degrees()==(8,24)
    s0=r.resultant(rr);s1=r.resultant(c);s2=rr.resultant(c)
    assert s1.degree()==s2.degree()==128 # 8*4+4*24, maximal
    if t==2:
        assert s0.degree()==28
        assert s0.gcd(s1).gcd(s2).degree()==0
        print('PASS antiprism u=2 mod101: degrees 28,128,128; gcd=1',flush=True)
    else:
        assert t==51 and not s0
        print('PASS antiprism u=1/2 mod101: degree-128 nonzero second resultant',flush=True)

def anti_checks():
    A,B,O=anti_polys()
    anti_mod(A,B,O,2);anti_mod(A,B,O,51)
    # For every real u in (1/4,1), except u=1/2, rule out identically
    # zero x-resultant using exact characteristic-zero coefficient gcd.
    full=s.resultant(A,B.xreplace({x:z}),y)
    f=s.cancel(full/(768*(u-1)**3*(4*u-1)**3))
    assert s.Poly(f,u,x,z,domain=ZZ).degree_list()==(8,4,4)
    T,Z,X,U=ring('z,x,u',ZZ);r=T.from_expr(f);rr=T.from_expr(f.xreplace({x:z,z:x}))
    s0=r.resultant(rr);assert s0.degrees()==(28,56)
    coeff=s.Poly(s0.as_expr(),x)
    g=s.gcd_list([coeff.nth(i) for i in range(24,29)])
    want=(u-1)**4*(2*u-1)**6*(4*u-1)**4
    assert s.Poly(g,u,domain=s.QQ).monic()==s.Poly(want,u,domain=s.QQ).monic()
    print('PASS antiprism char0 coefficient gcd (x^24..x^28):',s.factor(g),flush=True)

if __name__=='__main__':
    path_checks();triangle_checks();anti_checks()
    print('ALL EXACT TEN-VERTEX ELIMINATION CHECKS PASS',flush=True)
