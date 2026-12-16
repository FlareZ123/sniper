"""Exact rational-function certificate for the harmonic surplus at p=8."""
import sympy as s
n,t=s.symbols('n t',positive=True)
lam=[3/(n*(n+2)),12/(n*(n+2)*(n+4)),24/(n*(n+2)*(n+4)*(n+6))]
K=[lam[0],6/(n+4)*(t*t-1/n),t**4-6/(n+4)*t*t+3/((n+2)*(n+4))]
c=105/(n*(n+2)*(n+4)*(n+6))
P=s.Poly(sum(2/(lam[i]+lam[j])*K[i]*K[j] for i in range(3) for j in range(3)),t)
def ev(k,l):
    if k<l or (k-l)%2:return 0
    return s.factor(s.factorial(k)/(2**((k-l)//2)*s.factorial((k-l)//2)*s.prod(n+2*j for j in range((k+l)//2))))
expected={0:0,2:0,4:(n+2)*(n+4)*(n*n+10*n+36)/(2*(n+6)*(n+8)*(n*n+10*n+32)),6:3*(n+3)/(2*(n+8)),8:s.Rational(27,8)}
assert s.expand(sum(K)-t**4)==0
for l in expected:
    e=s.factor(sum(P.nth(k)*ev(k,l) for k in range(l,9,2)))
    delta=s.factor(c*e/ev(8,l)-1)
    assert s.cancel(delta-expected[l])==0
    if l>=4:
        num,den=s.fraction(delta)
        for p in (num,den):
            coeffs=s.Poly(s.expand(p.subs(n,t+2)),t).all_coeffs()
            assert all(x>0 for x in coeffs)
    print(l,delta)
print("PASS: 5 exact harmonic identities; all three relevant surpluses strictly positive for n>=2.")
