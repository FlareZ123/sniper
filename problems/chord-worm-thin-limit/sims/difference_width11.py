"""Exact rational scalar comparisons for the A11 difference-body width cut."""
from fractions import Fraction as F

def rhs(t):
    q = 2*t+8*t*t-F(5,3)
    assert q >= 0
    return F(9,8)*q*q

def cap(t):
    q=rhs(t)
    return next(F(k,1000) for k in range(1001) if F(k,1000)**3>q)

if __name__ == "__main__":
    for t, w in [(F(369,1000),F(327,250)),(F(37,100),F(659,500)),(F(3,8),F(683,500))]:
        assert 4*t<=F(3,2)
        assert cap(t)==w-1
        assert (w-1)**3>rhs(t)
        print(f"A <= {t}: W < {w}; exact cubic slack {(w-1)**3-rhs(t)}")
