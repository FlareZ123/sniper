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
    for arg in sys.argv[1:]:
        if ':' in arg:
            from finite_extension_sharded_agent1 import shard
            shard(*map(int,arg.split(':')))
        else:
            ext.verify_row(int(arg))
