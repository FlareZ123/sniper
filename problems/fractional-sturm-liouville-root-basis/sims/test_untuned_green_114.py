"""Finite high-precision tests of complex-level spectral pairings.
Tests are not an analytic proof of completeness or basisness.
"""
import mpmath as mp
mp.mp.dps = 50
TOL = mp.mpf('1e-23')
CHECKS = 0

def close(got, expected, label):
    global CHECKS
    err = abs(got-expected)
    if err > TOL*max(1, abs(expected)):
        raise AssertionError(f'{label}: error={mp.nstr(err, 15)}, got={mp.nstr(got, 15)}')
    CHECKS += 1

def integral(fun):
    return mp.quad(fun, [0, mp.mpf('.25'), mp.mpf('.5'), mp.mpf('.75'), 1])

def e1(b, z):
    return mp.hyp1f1(1, b, z)/mp.gamma(b)

def eh(b, z):
    return e1(b,z*z)+z*e1(b+mp.mpf('.5'),z*z)

def uh(b, w, x):
    return (w*x)**(b-1)*eh(b,mp.sqrt(w*x))

def e2(b, z):
    return mp.hyp1f2(1,b/2,(b+1)/2,z/4)/mp.gamma(b)

def f2(b, r):
    return r**(b-1)*e2(b,-r*r)

def check_coefficient(gamma, zeta, level, efunc, z):
    c=1/(mp.gamma(gamma)*(1/mp.gamma(zeta)-level))
    # z L f_gamma = E_(a,zeta)(z)-1/Gamma(zeta).
    close(1+c*mp.gamma(gamma)*(efunc(zeta,z)-1/mp.gamma(zeta)),0,'rank-one characteristic')

def fractional_complex():
    a=mp.mpf('.5'); g=d=mp.mpf('.75'); C=mp.mpc('.6','.4')
    nodes=[]
    for n in (-3,-1,1,3):
        guess=mp.log(a*C)+2j*mp.pi*n
        w=mp.findroot(lambda v:mp.exp(v)*mp.erfc(-mp.sqrt(v))-C,(guess,guess+mp.mpf('.1')))
        nodes.append(w)
    for i, wi in enumerate(nodes):
        zi=mp.sqrt(wi)
        close(eh(1,zi),C,f'fractional level {i}')
        check_coefficient(g,1,C,eh,zi)
        di=2*C+2/(mp.sqrt(mp.pi)*zi)
        for j,wj in enumerate(nodes):
            value=integral(lambda x:uh(g,wi,x)*uh(d,wj,1-x))
            close(value,di if i==j else 0,f'fractional complex pairing {i},{j}')
    print('fractional complex level: PASS',flush=True)

def second_subunit():
    g=mp.mpf('1.25'); d=mp.mpf('1.5'); zeta=g+d-2; C=mp.mpc('.4','.2')
    rs=[]
    for n in (2,4):
        guess=mp.pi*(n+zeta/2)
        rs.append(mp.findroot(lambda r:e2(zeta,-r*r)-C,(guess,guess+mp.mpc('.1','.1'))))
    for i,ri in enumerate(rs):
        close(e2(zeta,-ri*ri),C,f'subunit level {i}')
        check_coefficient(g,zeta,C,e2,-ri*ri)
        di=((zeta-1)*C*ri**(zeta-2)-mp.diff(lambda r:f2(zeta,r),ri))/2
        for j,rj in enumerate(rs):
            value=integral(lambda x:f2(g,ri*x)*f2(d,rj*(1-x)))
            close(value,di if i==j else 0,f'subunit complex pairing {i},{j}')
    print('second-order subunit zeta: PASS',flush=True)

def second_two_lattices():
    g=mp.mpf('1.25'); d=mp.mpf('1.75'); C=mp.mpc('.3','.4')
    r0=mp.acos(C)
    rs=[2*mp.pi*n+s*r0 for n in (1,2) for s in (-1,1)]
    for i,ri in enumerate(rs):
        close(e2(1,-ri*ri),C,f'two-lattice level {i}')
        check_coefficient(g,1,C,e2,-ri*ri)
        di=mp.sin(ri)/2
        for j,rj in enumerate(rs):
            value=integral(lambda x:f2(g,ri*x)*f2(d,rj*(1-x)))
            close(value,di if i==j else 0,f'two-lattice pairing {i},{j}')
    print('second-order two complex lattices: PASS',flush=True)

def f_deriv(b,r,x,k):
    return x*f2(b-1,r*x) if k else f2(b,r*x)

def second_negative_double():
    g=mp.mpf('1.25'); d=mp.mpf('1.75'); C=-1
    rs=[mp.pi,3*mp.pi]
    for i,ri in enumerate(rs):
        close(e2(1,-ri*ri),C,f'double level {i}')
        check_coefficient(g,1,C,e2,-ri*ri)
        for k in (0,1):
            for j,rj in enumerate(rs):
                for l in (0,1):
                    value=integral(lambda x:f_deriv(g,ri,x,k)*f_deriv(d,rj,1-x,l))
                    expect=mp.mpf('-.25') if i==j and k!=l else 0
                    close(value,expect,f'negative double pairing {i},{k},{j},{l}')
    print('second-order negative double sign: PASS',flush=True)

if __name__=='__main__':
    fractional_complex()
    second_subunit()
    second_two_lattices()
    second_negative_double()
    print(f'PASS: {CHECKS} finite high-precision checks (not analytic proof)')
