"""Independent exact binomial coefficient checks plus numerical illustration.
The manuscript's all-degree bound and limiting sign argument, not this finite
script, prove the existence of infinitely many fixed points.
"""
from fractions import Fraction as F
import mpmath as mp


def check_coefficients(N=1024):
    b = [F(0), F(1,2)]
    for j in range(1,N+3):
        b.append(b[-1]*F(2*j-1,2*j+2))
    a, d = F(1), F(0)
    max_r2 = F(0)
    for j in range(N+1):
        p = 2*b[j+3]
        assert a*a+d*d <= 64**2*p*p
        assert p+a/128 >= p/2
        if j>=1:
            assert a*a+d*d <= 100*b[j]*b[j]
        if j>=2:
            assert (a*a+d*d)*j*j <= 100*(j-1)**2*b[j]*b[j]
        if j>0:
            max_r2 = max(max_r2, (a*a+d*d)/(p*p))
        a,d = ((F(2*j-1,2)*a+d)/(j+1),
               (F(2*j-1,2)*d-a)/(j+1))
    print(f'PASS exact rational bounds for shifted coefficient degrees 3..{N+3}; max observed norm/base {float(max_r2)**.5:.9g}')


def sign_checks(N=24):
    mp.mp.dps = 240
    eps=mp.mpf(1)/128
    def G(x):
        return (1-mp.sqrt(1-x))**2 + eps*x**3*mp.sqrt(1-x)*mp.cos(mp.log(1-x))
    def ff(x):
        return 1-G(1-G(x))
    print('j    x_j                     (f(x_j)-x_j)/x_j')
    for j in range(5, N+1):
        x=2*mp.exp(-mp.pi*j/2)
        q=(ff(x)-x)/x
        assert mp.sign(q)==(-1)**(j+1)
        if j<=10 or j==N:
            print(f'{j:2d}   {mp.nstr(x,18):>20}    {mp.nstr(q,18):>20}')
    print('PASS illustrative alternating signs; expected limiting magnitude',mp.nstr(eps/2,18))


if __name__=='__main__':
    check_coefficients()
    sign_checks()
