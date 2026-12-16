"""Exact all-weight Hopf fourth-moment certificate; no numerical sampling."""

import sympy as sp


def run():
    kk, gg, pp, qq, uu, vv, ww = sp.symbols("kk gg pp qq uu vv ww")
    hh = 2*vv+(1-kk)*gg
    C = sp.Matrix([[hh+uu+ww, sp.I*(uu-ww), sp.I*((kk+1)*pp+(kk-1)*qq)],
                   [sp.I*(uu-ww), hh-uu-ww, (kk+1)*pp-(kk-1)*qq],
                   [sp.I*((kk+1)*pp+(kk-1)*qq), (kk+1)*pp-(kk-1)*qq,
                    (1-kk*kk)*gg]])
    sigma2 = sum(C.extract(ix,ix).det() for ix in ((0,1),(0,2),(1,2)))
    aa=(kk*kk+kk-2)/2
    bb=(kk*kk-1)**2/4
    assert sp.expand(sigma2-4*((vv-aa*gg)**2-uu*ww+(kk*kk-1)*pp*qq-bb*gg**2)) == 0
    k, u, v, K, m = sp.symbols("k u v K m")
    alpha = (k**2 + 2*k - 3) / 4
    c0 = (k-1)*(2*k**2 - 3*k - 3) / 4
    mr = (k*k/u - 2*k + u) / 4
    sr = (k*k/u - u) / 4  # sqrt(m(m+k)) after rationalization
    assert sp.factor(sr**2 - mr*(mr+k)) == 0
    delta = (k*k-1)*sr - k*k*mr - c0
    assert sp.factor(delta-(5*k*k-3-k*k/u-(2*k*k-1)*u)/4) == 0
    D = k*(2*mr+k-1)
    assert sp.factor(D-k*(k*k/u+u-2)/2) == 0
    A = K*u + K + u*u - 3*u
    B = 2*K*u*u - 5*K*u + K - u*u + 3*u
    assert sp.factor(A.subs(K,k*k)-4*u*(mr+alpha)) == 0
    assert sp.factor(B.subs(K,k*k)+4*u*delta) == 0
    Hstar = 4*((D*D+delta*delta)/(2*delta)
               -(k-2)*mr-k*(k-1)+2*alpha*mr+alpha*alpha)/(mr+alpha)
    Pi = (K**3*(8*u**3-16*u**2-6*u+18)
          +K**2*(20*u**4-76*u**3+89*u**2-24*u-9)
          +K*(-28*u**4+104*u**3-82*u**2-6*u)
          +17*u**4-72*u**3+63*u**2)
    assert sp.factor(Hstar-(3*k*k-sp.Rational(9,2))
                     +Pi.subs(K,k*k)/(2*A.subs(K,k*k)*B.subs(K,k*k))) == 0
    A4 = 20*K*K-28*K+17
    A3 = 16*K**3+88*K*K-128*K+60
    A2 = 80*K**3+68*K*K+32*K-126
    B1 = 576*K-540
    C1 = 252*K-243
    assert sp.expand(16*Pi.subs(u,(v+3)/2)
                     -(A4*v**4+A3*v**3+A2*v**2+B1*v+C1)) == 0
    L = 32*K**3-196*K*K+416*K-306
    assert sp.expand(L-(A2-3*A3)) == 0
    assert sp.expand(L-64*K*K
                     -(32*(K-9)**3+604*(K-9)**2+3512*(K-9)+5706)) == 0
    assert sp.expand(64*K*K*v*v+576*K*v+2025
                     -((8*K*v+36)**2+729)) == 0
    A0 = (k-1)**2*(2*k+3)/4
    e = k*k-1
    sign_gap = ((k*(k+2)*m+A0)**2-e*e*m*(m+k)
                -((4*k**3+6*k*k-1)*m*m
                  +k*(k-1)**2*(3*k+4)*m/2+A0*A0))
    assert sp.expand(sign_gap) == 0
    # Independent audit of the parent k=3 certificate, now superseded.
    q = 1083*m**4+5396*m**3+4626*m*m-5580*m+1323
    LL, AA, BB = 33+19*m, 256*m*(m+3), (39+13*m)*(15-11*m)
    assert sp.expand(LL*LL-AA-BB-8*(63+90*m+31*m*m)) == 0
    assert sp.expand((LL*LL-AA-BB)**2-4*AA*BB-192*q) == 0
    assert sp.expand(16*q-(17328*m**4+86336*m**3
                          +(1-4*m)*(17694-18504*m)+3474)) == 0
    QQ = 96683*m*m-89280*m+21168
    assert sp.expand(16*q-QQ-m*m*(4*m-1)*(4332*m+22667)) == 0
    assert sp.expand(386732*QQ-(193366*m-89280)**2-215424576) == 0
    print("PASS: universal complex curvature identity, all-weight rationalization,")
    print("      polynomial positivity certificate, and variance sign check.")
    print("PASS: independent exact audit of all parent weight-three identities.")


if __name__ == "__main__":
    run()
