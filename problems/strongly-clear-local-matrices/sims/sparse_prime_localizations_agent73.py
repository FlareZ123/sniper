"""Small exact checks for the sparse-prime localization theorem."""
import itertools
import math
import sympy as sp
from sympy.ntheory.modular import crt

t, c = sp.symbols("t c")

def prep(f):
    f = sp.Poly(f, t, domain=sp.ZZ)
    n = f.degree()
    small = list(sp.primerange(3, 4*n+1))
    residues = []
    for p in small:
        fp = sp.Poly(f.as_expr(), t, modulus=p)
        for a in itertools.product(range(p), repeat=n):
            g = sp.Poly(sum(v*t**i for i,v in enumerate(a)), t, modulus=p)
            if fp.gcd(g).degree() == 0 and fp.gcd(sp.Poly(t,t,modulus=p)-g).degree() == 0:
                residues.append(a)
                break
        else:
            raise AssertionError((f,p))
    M = math.prod(small)
    p0 = sum(int(crt(small,[a[i] for a in residues])[0])*t**i for i in range(n))
    w = p0+M*c
    R = sp.Poly(sp.resultant(f.as_expr(),w,t)*sp.resultant(f.as_expr(),t-w,t),c,domain=sp.ZZ)
    assert R.degree() == 2*n and R.LC() == (-1)**n*M**(2*n)
    return f,M,p0,R

tests = [t,t-11,t*t+1,(t-1)*(t-2),t**3+t+2,(t*t+1)**2,t**4-3*t**2+1]
S = {2}
for fx in tests:
    f,M,p0,R = prep(fx)
    X = 29
    retained = [p for p in sp.primerange(3,X+1) if p not in S]
    for v in itertools.count():
        D = int(R.eval(v))
        if D and all(D%p for p in retained):
            break
    P = p0+M*v
    r1 = int(sp.resultant(f.as_expr(),P,t))
    r2 = int(sp.resultant(f.as_expr(),t-P,t))
    assert r1*r2 == D
    add = set(sp.factorint(abs(D)))-S
    assert all(p>X for p in add)
    S.update(add)
    for W in (P,t-P):
        inv = sp.Poly(sp.invert(W,f.as_expr(),domain=sp.QQ),t,domain=sp.QQ)
        assert sp.rem(W*inv.as_expr()-1,f.as_expr(),t,domain=sp.QQ) == 0
        assert all(set(sp.factorint(int(co.q))) <= S for co in inv.all_coeffs())
    print(str(f.as_expr()),v,str(P),r1,r2,sorted(add))
H = {pow(2,k,257) for k in range(16)}
HH = {(a+b)%257 for a in H for b in H}
assert len(H)==16 and len(HH)==97 and 21 not in H|HH
print("PASS",len(tests),"polynomial checks; 256 ordered residue pairs")
