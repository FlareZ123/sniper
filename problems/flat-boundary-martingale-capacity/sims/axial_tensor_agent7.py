"""Independent arithmetic diagnostics for A7's nonaffine axial theorem.
Exact symbolic identities (sympy) and high-precision illustrative limits (mpmath).
The analytic proof does not depend on these numerical samples.
"""
import sympy as sy
import mpmath as mp


def symbolic():
    a, L, u, v, q, t = sy.symbols('a L u v q t', positive=True)
    for p in (2, 3):
        A, B = 1-u*t**p, p-v*t**(p-1)
        N = -(p-1)*v+p*p*u*t-u*v*t**p
        assert sy.simplify(sy.diff(B/A,t) - t**(p-2)*N/A**2) == 0
        assert sy.expand(sy.diff(N,t)-p*u*B) == 0
        A0, A1 = [sy.integrate(t**k*A,(t,0,1)) for k in (0,1)]
        B0, B1 = [sy.integrate(t**k*B,(t,0,1))+q for k in (0,1)]
        D = sy.expand(B1*A0-B0*A1)
        if p==2:
            F = -8*a*a/3+4*v*(sy.Rational(2,3)+a*a/18)-4*q*(4-a*a/3)
            assert sy.expand(F+32*D.subs(u,a*a/2))==0
        else:
            F = v*(20+u)-54*u-2*q*(60-6*u)
            assert sy.expand(F+240*D)==0
    print('PASS: both exact derivative, valley monotonicity, and phase identities')


def moments(s,n):
    # Scaled moments: integral t^k exp(s(t-1)) dt. Integration by parts
    # is stable at moderate/large positive s; quadrature avoids near-zero cancellation.
    if s<mp.mpf('.5'):
        return [mp.quad(lambda t:t**k*mp.exp(s*(t-1)),[0,1]) for k in range(n+1)]
    m=[-mp.expm1(-s)/s]
    for k in range(1,n+1):
        m.append((1-k*m[-1])/s)
    return m


def calc(p,a,L,s):
    u=a**p/mp.factorial(p)
    v=(p-mp.sqrt(p+(a/L)**2))*a**(p-1)/mp.factorial(p-1) if mp.isfinite(L) else (p-mp.sqrt(p))*a**(p-1)/mp.factorial(p-1)
    q=(1-u)/L if mp.isfinite(L) else mp.mpf(0)
    M=moments(s,p+2)
    A=[M[k]-u*M[k+p] for k in (0,1,2)]
    B=[p*M[k]-v*M[k+p-1]+q for k in (0,1,2)]
    R=B[0]/A[0]
    return R, (B[1]-R*A[1])/A[0], B[2]/B[0]-(B[1]/B[0])**2-(A[2]/A[0]-(A[1]/A[0])**2)


def root(p,a,L):
    if calc(p,a,L,mp.mpf(0))[1]>=0:
        return mp.mpf(0)
    lo,hi=mp.mpf(0),mp.mpf(1)
    while calc(p,a,L,hi)[1]<0:
        hi*=2
        assert hi<10**12
    for _ in range(180):
        mid=(lo+hi)/2
        if calc(p,a,L,mid)[1]<0: lo=mid
        else: hi=mid
    return (lo+hi)/2


def diagnostic():
    mp.mp.dps=55
    for p in (2,3):
        c=p-mp.sqrt(p)
        ac=mp.findroot(lambda x:p*x-(p-1)*c-c*x**p/mp.factorial(p), mp.mpf('.5'))
        af=mp.findroot(lambda x:12*x-c*(12+x*x),mp.mpf('.6')) if p==2 else mp.mpf(1)
        print('p=',p,'a*=',mp.nstr(ac,13),'a_f or upper=',mp.nstr(af,13))
        for regime,a in [('I',ac/2),('II',ac),('III',(ac+af)/2)]:
            u=a**p/mp.factorial(p); v=c*a**(p-1)/mp.factorial(p-1)
            r=lambda t:(p-v*t**(p-1))/(1-u*t**p)
            r1=r(1)
            if regime=='I':
                k=-mp.diff(r,1); s_pred=lambda L:mp.sqrt(k*L); R_pred=lambda L:2*mp.sqrt(k/L)
            elif regime=='II':
                k=mp.diff(r,1,2); s_pred=lambda L:(2*k*L)**(mp.mpf(1)/3); R_pred=lambda L:3*(k/4)**(mp.mpf(1)/3)*L**(-mp.mpf(2)/3)
            else:
                si=root(p,a,mp.inf); r1=calc(p,a,mp.inf,si)[0]
                Z=mp.quad(lambda t:(1-u*t**p)*mp.exp(si*(t-1)),[0,1])
                s_pred=lambda L:si; R_pred=lambda L:(1-u)/Z/L
            for L in (mp.mpf('1e5'),mp.mpf('1e8')):
                s=root(p,a,L); R,deriv,var=calc(p,a,L,s)
                assert s>0 and abs(deriv)<mp.mpf('1e-40') and var>0
                x=s/s_pred(L); y=(R-r1)/R_pred(L)
                print(regime,'L=',mp.nstr(L),'s/pred=',mp.nstr(x,10),'gap/pred=',mp.nstr(y,10))
                if L==10**8:
                    assert abs(x-1)<mp.mpf('.02') and abs(y-1)<mp.mpf('.02')
    print('PASS: illustrative six asymptotic regimes and strict tilted variance gaps')


if __name__=='__main__':
    symbolic(); diagnostic()
