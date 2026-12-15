"""Exact rational certificate for numerical margins in the analytic proof.
No Monte Carlo; the analytic steps are in ../im-results/counterexample-agent41.md.
"""
from fractions import Fraction as F

def check():
    deriv = -F(1,10)+F(19,10)*F(7,8)-1
    assert deriv == F(9,16) and deriv > 0
    assert F(1,10)-3 < -F(3,10)
    assert 16*(1+F(11,5)**2) < 100
    assert (F(1,10)**2+F(21,10)**2)/2 < 3
    assert F(1,25)*F(1,8*27) == F(1,5400)
    deficit = F(1,100)*F(1,5400)
    assert deficit == F(1,540000)
    k=F(1,10**14)
    d=2*10000*4*k
    assert d == F(8,10**10) and d < F(1,10**8)
    failure=F(2,10000**2)+F(2,10**8)
    assert failure == F(4,10**8) and failure < deficit
    assert 1-failure > 1-deficit
    print("Exact rational margins PASS")
    print("upper bound on low-frequency loss:", failure)
    print("strict lower bound on high-frequency loss:", deficit)
    print("certified strict separation:", deficit-failure)

if __name__ == "__main__":
    check()
