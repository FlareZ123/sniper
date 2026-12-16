#!/usr/bin/env python3
"""Nonrigorous arbitrary-precision diagnostic of the analytic fold theorem.
Uses the defining Mittag-Leffler power series, not the small-cut asymptotic.
Truncation/rounding checked by a second, higher-precision replay. Root samples
are not an exhaustive count or a certificate of a global extremum.
"""
import argparse
import math
import mpmath as mp


def make_coeffs(a, b, n, beta_derivative=False):
    cs = [mp.rgamma(a*k+b) for k in range(n+1)]
    if beta_derivative:
        return cs, [-mp.digamma(a*k+b)*c for k,c in enumerate(cs)]
    return cs


def jet(cs, z):
    p = dp = ddp = mp.mpf(0)
    for c in reversed(cs):
        ddp = ddp*z + 2*dp
        dp = dp*z + p
        p = p*z + c
    return p, dp, ddp


def solve_fold(L, extra=0):
    estimate = L+3*math.log(L)+4
    mp.mp.dps = int(3.2*estimate/math.log(10))+60+extra
    n = int(8*estimate+300+4*extra)
    eps = mp.exp(-L)
    a = 1+eps
    T = mp.mpf(L)+3*mp.log(L)
    for _ in range(5):
        T = L+3*mp.log(T)
    v = 1/T+2/T**2+6/T**3+24/T**4
    # Newton in t and v=(b-a)/epsilon, using literal coefficient jets.
    scale = mp.exp(T)
    tol = mp.mpf('1e-35')
    for it in range(20):
        b = a+eps*v
        Z = -T**a
        cs, bs = make_coeffs(a,b,n,True)
        E,D,DD = jet(cs,Z)
        B,BD,_ = jet(bs,Z)
        dz = -a*T**(a-1)
        res = max(abs(E), abs(D))*scale
        if res < tol:
            break
        u = mp.lu_solve(mp.matrix([[D*dz,eps*B],[DD*dz,eps*BD]]),mp.matrix([-E,-D]))
        T += u[0]
        v += u[1]
    else:
        raise AssertionError(f'Newton did not converge: L={L}, res={mp.nstr(res,12)}')
    assert 0 < v < 2/L
    assert T > L
    assert mp.re(DD)>0
    return a, b, T, v, cs, res


def root_of_H(n):
    y = (2*n+mp.mpf('.5'))*mp.pi
    return mp.findroot(lambda z: mp.exp(-z)+z-1, (-mp.log(y)+1j*y,-mp.log(y)+1j*y+mp.mpf('.01')), tol=mp.mpf('1e-50'))


def complex_root(a, b, T, cs, initial):
    norm = mp.exp(T)
    def ff(t):
        return norm*t**(b-1)*jet(cs,-t**a)[0]
    def df(t):
        E,D,_ = jet(cs,-t**a)
        return norm*t**(b-2)*((b-1)*E-a*t**a*D)
    t = mp.findroot(ff, initial, df=df, solver='newton', tol=mp.mpf('1e-32'), maxsteps=40)
    residual = abs(ff(t))
    assert residual < mp.mpf('1e-27'), mp.nstr(residual,10)
    assert mp.im(t)>0
    return t, residual


def replay(L, extra=0):
    a,b,T,v,cs,fold_res = solve_fold(L,extra)
    cutoff = mp.sqrt(T*mp.log(T))
    count_n = max(3,int(mp.ceil(1.5*cutoff/(2*mp.pi))))
    roots=[]
    for n in range(1,count_n+1):
        t,res=complex_root(a,b,T,cs,T+root_of_H(n))
        assert all(abs(t-u)>mp.mpf('1e-6') for u,_ in roots)
        roots.append((t,res))
    near_n=max(1,int(mp.nint((T-mp.pi)/(2*mp.pi))))
    high=[]
    for n in range(max(1,near_n-2),near_n+3):
        y=(2*n+1)*mp.pi
        ratio=mp.mpf(y)/T
        # First macroscopic cut coefficient C(iv)=iv/(1+iv)^2.
        C=1j*ratio/(1+1j*ratio)**2
        phase=mp.arg(C)
        initial=T-mp.log(T)-mp.log(abs(C))+1j*(y-phase)
        t,res=complex_root(a,b,T,cs,initial)
        assert all(abs(t-u)>mp.mpf('1e-6') for u,_ in high)
        high.append((t,res))
    low_Z=[-t**a for t,_ in roots]
    high_Z=[-t**a for t,_ in high]
    sampled_inside=sum(abs(z)<T**a for z in low_Z)*2
    nearest=min(low_Z,key=abs)
    rightmost=max(low_Z+high_Z,key=mp.re)
    assert sampled_inside>=2
    assert abs(nearest)<T**a
    assert mp.re(rightmost)>-T**a
    return dict(T=T,v=v,fold_res=fold_res,root_res=max(r for _,r in roots+high),
                inside=sampled_inside,cutoff=cutoff,
                radius_error=abs(nearest)-(T**a-mp.log(T)/2+mp.mpf('.5')),
                spectral_error=mp.re(rightmost)-(-T**a+mp.log(T)-mp.log(2)),
                nearest_im=abs(mp.im(nearest))/mp.sqrt(T),
                rightmost_im=abs(mp.im(rightmost))/T,
                nearest=nearest,rightmost=rightmost)


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('L',type=int,nargs='*',default=[24,60,120])
    ap.add_argument('--single',action='store_true',help='omit second precision replay')
    args=ap.parse_args()
    for L in args.L:
        r=replay(L)
        if not args.single:
            s=replay(L,30)
            for k in ['T','v','nearest','rightmost','radius_error','spectral_error']:
                assert abs(r[k]-s[k])<mp.mpf('1e-22'), (L,k,mp.nstr(abs(r[k]-s[k]),15))
            assert r['inside']==s['inside']
            r=s
        print('L',L,*(f'{k}={mp.nstr(v,12)}' for k,v in r.items()),flush=True)
    print('PASS: literal-series fold/root residuals and precision replay; not an exhaustive zero certificate.',flush=True)


if __name__=='__main__':
    main()
