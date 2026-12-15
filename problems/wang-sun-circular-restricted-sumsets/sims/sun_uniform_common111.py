"""Integer two-by-two transfer matrices and ordered compositions."""
import sympy as S
from functools import reduce

t,z=S.symbols('t z')
def T(x):return S.Matrix([[x*z,-1],[x*(x-1)*z,-x]])
def product(xs):return reduce(lambda a,b:a*b,xs,S.eye(2))
def comp(r,l):
    if l==1:
        yield (r,);return
    for a in range(r,-1,-1):
        for b in comp(r-a,l-1):yield (a,)+b
