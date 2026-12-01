"""High-precision diagnostic only; the analytic proof does not depend on it.
Requires mpmath. Compare six sign witnesses at two increased precisions.
"""
import mpmath as mp

def witness(D, sign, L, extra):
    with mp.workdps(3*L+extra):
        p = mp.mpf('0.5')
        eps = mp.mpf('0.000001')
        d = -2*(D*mp.log(p)+mp.log(1-p))
        R = eps*mp.log(4)+2*(D+1)**2*eps**2
        G = eps*(mp.log(4*eps)-1)+4*(D+1)**2*eps**2
        c = (R-G)/2
        assert R+d*eps < c < -G-d*eps
        A = sign*mp.power(10,-L)
        tau = c/mp.log(1/abs(A))
        k = int(eps/tau)
        ell = D*k
        terms, base, deriv = [], [], []
        for j in range(2*k+1):
            n = 2*ell+j+1
            a = (-1)**j*mp.binomial(2*k,j)
            g = mp.exp(tau*n*(n-1)/2)
            terms.append(a*g*(1-A*p**n)**(n-1))
            base.append(a*g)
            deriv.append(a*g*(n-1)*p**n)
        B, J, Q = map(mp.fsum, (base,deriv,terms))
        assert B>0 and A*J>0 and Q<0
        return k, mp.nstr(mp.log10(B),8), mp.nstr(mp.log10(abs(A*J)),8), mp.nstr(mp.log10(-Q),8)

for D, sign in ((2,1),(0,-1)):
    for L in (50,100,200):
        low, high = (witness(D,sign,L,extra) for extra in (100,150))
        assert low == high, (low,high)
        print(sign,L,high)
print('PASS: 6 witnesses, two precisions')
