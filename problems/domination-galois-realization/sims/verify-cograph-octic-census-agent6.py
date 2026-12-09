# Run: ./census 16 > survivors.txt ; python verify-cograph-octic-census-agent6.py survivors.txt
# SymPy exact rational and finite-field factorization. No numerical roots.
import sys
import warnings
import sympy as s
from sympy.utilities.exceptions import SymPyDeprecationWarning
warnings.simplefilter('ignore', SymPyDeprecationWarning)
x,y=s.symbols('x y')
rows=[tuple(map(int,l.split())) for l in open(sys.argv[1]) if l.strip()]
assert len(rows)==len(set(rows))==44
octics=set()
for q in rows:
    p=sum(c*x**i for i,c in enumerate(q))
    for f,m in s.factor_list(p)[1]:
        if s.degree(f,x)==8:
            octics.add(s.Poly(f.subs(x,y-1),y))
assert len(octics)==16
cyclotomic={s.Poly(s.cyclotomic_poly(i,y),y) for i in (15,16)}
assert cyclotomic <= octics
for f in sorted(octics,key=lambda f:tuple(f.all_coeffs())):
    if f in cyclotomic:
        print(f.as_expr(),'cyclotomic; group C4 x C2')
        continue
    for p in (2,3,5,7,11,13,17,19,23,29,31):
        if f.discriminant()%p==0:
            continue
        fac=s.factor_list(f.as_expr(),modulus=p)[1]
        assert all(m==1 for g,m in fac)
        degrees=sorted(s.degree(g,y) for g,m in fac)
        if len(set(degrees))>1:
            print(f.as_expr(),p,degrees)
            break
    else:
        raise AssertionError(('unexcluded octic',f))
print('All 16 irreducible octics excluded for full C8/Q8.')
