"""Independent numerical comparison, not a rigorous interval certificate."""
import mpmath as mp
mp.mp.dps = 100
for n in range(1,7):
    a = 2*mp.pi*n
    D = mp.euler + mp.log(a) - mp.ci(a)
    S = mp.si(a)
    c = 1+a*S/(2*D)
    v = a*mp.ci(a)/2-(c-mp.mpf(1)/2)*S
    def w2(t):
        return (c-1)**2*(1-mp.cos(t))+(c-mp.mpf(3)/4)*t*mp.sin(t)+t*t*mp.cos(t)/4
    z = a*a/4
    F2 = ((mp.log(a)+mp.euler)**2-mp.pi**2/6)*z + 2*mp.quad(lambda u:(mp.log(u)+mp.euler)*(w2(a-u)-z)/u, [0,a/2,a])
    # Independently differentiate the defining Gamma series; truncate much
    # further than needed for n<=6 at 100 digits.
    deriv=[]; second=[]
    for k in range(650):
        m=2*k+2
        term=(-1)**k*a**m/mp.factorial(m)
        H=mp.log(a)-mp.digamma(m+1)
        deriv.append((k+c)*term*(m*H+1)/a)
        second.append((k+c)**2*term*(H**2-mp.polygamma(1,m+1)))
    v_series=mp.fsum(deriv); F2_series=mp.fsum(second)
    assert abs(v-v_series)<mp.mpf('1e-70')
    assert abs(F2-F2_series)<mp.mpf('1e-65')
    d=(v*v-F2)/(2*D)
    print(n, 'c=',mp.nstr(c,18),'v=',mp.nstr(v,18),'d=',mp.nstr(d,18),flush=True)
