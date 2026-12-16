#!/usr/bin/env python3
"""Exact diagnostics for all rank lags and parity curvature (not a continuum proof)."""
from fractions import Fraction as F


def C_sequence(Q,a,N):
    C=[F(1)]
    for n in range(1,N+1):
        C.append(((1-a)*C[-1]+(a*C[-2] if n>1 else 0))/(1-Q**n))
    return C


def z_sequence(Q,a,N):
    b=a/Q
    z=[b]
    for n in range(1,N+1):
        z.append(b*(1-z[-1])/(1-Q**n*z[-1]))
    return z


def sign(x):
    return (x>0)-(x<0)


def main():
    cases=curves=lag_tests=parity_tests=0
    for i in range(1,17):
        Q=F(i,32)
        last={m:None for m in range(1,14,2)}
        for j in range(1,17):
            a=F(j,32); N=32
            C=C_sequence(Q,a,N)
            v=[None]+[C[n]/C[n-1] for n in range(1,N+1)]
            assert all(x>0 for x in C)
            if a<Q:
                z=z_sequence(Q,a,N)
                b=a/Q
                assert all(z[n]==b*(1-1/v[n])/Q**n for n in range(1,N+1))
                assert all(v[n]>v[n+2] for n in range(1,N-1))
                if a>Q*Q:
                    s=b/(1+b)
                    assert all(0<z[n]<s and z[n+2]>z[n] for n in range(1,N-1,2))
                    assert all(z[n]>s and z[n+2]<z[n] for n in range(0,N-1,2))
                for m in last:
                    # Threshold crossings of the first comparison as a increases.
                    S=v[1]-v[1+m]
                    if last[m] is not None and last[m]<0:
                        assert S<0
                    last[m]=S
                    # The exact analytic threshold test (boundary m=1).
                    if m==1:
                        assert sign(S)==sign(Q*(1-a)**2-a*(1-Q))
                    curves+=1
            for m in range(1,14):
                global_ok=(a<Q and (m%2==0 or v[1]>=v[1+m])) or (a==Q and m%2==0)
                for D in (1,2,3,7,16):
                    # For increasing j, compare C_(D+m-j)/C_(D-j).
                    ratios=[C[D+m-j]/C[D-j] for j in range(D+1)]
                    actual=all(ratios[j]<=ratios[j+1] for j in range(D))
                    assert actual==global_ok,(Q,a,m,D)
                    if not global_ok: assert ratios[-2]>ratios[-1]
                    if a<Q and global_ok:
                        assert all(ratios[j]<ratios[j+1] for j in range(D-1))
                    lag_tests+=1
            # Positive parity curvature except the even-deficit sequence when a>Q.
            for k in (0,1):
                x=C[k::2]
                signs=[sign(x[n]**2-x[n-1]*x[n+1]) for n in range(1,len(x)-1)]
                if a<=Q or k==1:
                    assert all(s==1 for s in signs)
                else:
                    assert all(signs[n]>=signs[n+1] for n in range(len(signs)-1))
                    assert signs.count(0)<=1
                parity_tests+=len(signs)
            if a>Q:
                assert all(v[n]>v[1] for n in range(2,N+1))
                # More than one even jump: single-valley ratios on even deficits.
                for m in (1,2,3,4,5):
                    x=[C[t+2*m]/C[t] for t in range(0,N+1-2*m,2)]
                    inc=[sign(x[n+1]-x[n]) for n in range(len(x)-1)]
                    assert all(inc[n]<=inc[n+1] for n in range(len(inc)-1))
                    parity_tests+=len(inc)
            cases+=1
    print(f'{cases} parameter pairs; {curves} threshold comparisons; {lag_tests} rank-lag tests; {parity_tests} parity-curvature/valley tests: PASS')

if __name__=='__main__':
    main()
