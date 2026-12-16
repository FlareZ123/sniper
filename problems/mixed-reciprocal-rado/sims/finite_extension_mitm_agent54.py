"""Apply the general exact two-denominator optimizer to the finite extension certificate."""
import agent54_finite_extension as ext
from general_rounding_agent54 import optimum
from fractions import Fraction as F
import sys
from functools import lru_cache

@lru_cache(None)
def pair_witness(t,rho):
    w=optimum(t,rho.numerator,rho.denominator)
    if w:
        X,Y,z=w
        assert X==min(x for m,x in z) and Y==max(x for m,x in z)
        assert sum(m for m,x in z)==t
        assert sum(F(m,x) for m,x in z)==rho
    return w

ext.pair_witness=pair_witness

if __name__=='__main__':
    for ell in map(int,sys.argv[1:]):
        ext.verify_row(ell)
