"""Exact finite replays for Agent82's homogeneous basepoint/saturation theorem.
These are examples and sharpness checks, not a proof of the analytic theorem.
Run with Python 3 and SymPy 1.14.0.
"""
from functools import reduce
from itertools import product
import sympy as s


def membership(forms, variables, field, label):
    forms = [s.Poly(f, *variables, domain=field) for f in forms]
    assert all(not f.is_zero for f in forms)
    d = forms[0].total_degree()
    assert all(f.is_homogeneous and f.total_degree() == d for f in forms)
    ideal = s.groebner([f**3 for f in forms], *variables, domain=field, order="grevlex")
    target = s.Poly(1, *variables, domain=field)
    for f in forms:
        target *= f**2
    assert target.total_degree() == 8*d
    _, remainder = ideal.reduce(target.as_expr())
    assert remainder == 0, (label, remainder)
    print(f"{label}: degree {d}, Groebner basis size {len(ideal.polys)}, exact remainder zero")


def fermat_secants():
    # Two skew lines of X0^3+X1^3+X2^3+X3^3=0.
    x, y, z, w = s.symbols("x y z w")
    omega = (-1+s.sqrt(3)*s.I)/2
    field = s.QQ.algebraic_field(omega)
    p = [x, -x, y, -y]
    q = [z, -omega*z, w, -omega*w]
    ell = sum(a*b*b for a,b in zip(p,q))
    mu = sum(a*a*b for a,b in zip(p,q))
    forms = [s.expand(ell*a-mu*b) for a,b in zip(p,q)]
    assert s.Poly(sum(f**3 for f in forms), x,y,z,w,domain=field).is_zero
    membership(forms, (x,y,z,w), field, "Fermat universal secant (four variables)")
    # Independent P^2 specialization, P=(x,-x,w,-w), Q=(z,-omega*z,w,-omega*w).
    reduced = [s.expand(f.subs(y,w)) for f in forms]
    polys = [s.Poly(f,x,z,w,domain=field) for f in reduced]
    assert reduce(s.gcd,polys).total_degree()==0
    assert all(f.as_expr().subs({x:1,z:0,w:0})==0 for f in polys)
    assert s.Poly(sum(f**3 for f in reduced),x,z,w,domain=field).is_zero
    membership(reduced,(x,z,w),field,"Fermat quartic plane parametrization")


def fatpoint_examples():
    x,y,z=s.symbols("x y z")
    for d,m in [(4,1),(5,1),(6,2),(8,2)]:
        forms=[
            x**d+y**m*z**(d-m),
            y**d+x**m*z**(d-m),
            x**(d-m)*y**m+(x+y)**m*z**(d-m),
            x**m*y**(d-m)+(x+2*y)**m*z**(d-m),
        ]
        polys=[s.Poly(f,x,y,z,domain=s.QQ) for f in forms]
        assert reduce(s.gcd,polys).total_degree()==0
        for f in forms:
            affine=s.Poly(f.subs(z,1),x,y)
            assert min(sum(exponent) for exponent,coefficient in affine.terms())==m
        assert d<3*m+3
        membership(forms,(x,y,z),s.QQ,f"fat point degree {d}, multiplicity {m}")


def sharpness():
    # J=(x^(3d), y^(3d), x^3 z^(3d-3)).
    # Saturation at z is (x^3,y^(3d)); z is the only projective chart
    # needed because x^(3d),y^(3d) are already in J.
    for d in range(2,13):
        D=3*d
        defects=[]
        for a,b,c in product(range(D),range(D),range(D-3)):
            # Precisely those bounded monomials in J^sat but not J.
            if a>=3:
                defects.append(a+b+c)
        assert len(defects)==D*(D-3)**2
        assert max(defects)==3*D-6
        assert ((8*d)>max(defects))==(d<6)
    print("sharpness: all eleven exact monomial defect maxima equal 9d-6")


if __name__=="__main__":
    sharpness()
    fermat_secants()
    fatpoint_examples()
    print("PASS: exact finite replays; analytic proof remains separate")
