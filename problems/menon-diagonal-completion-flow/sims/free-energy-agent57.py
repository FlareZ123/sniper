#!/usr/bin/env python3
"""Floating-point checks for the exact width-two free-energy equations.

Not a proof. Tests signed-chart velocities against the original matrix vector
field, long-time slopes and loss constants, and the reduced slow exit law.
Requires numpy, scipy. Run with Python 3.
"""
import math
import numpy as np
from scipy.integrate import solve_ivp


def quantities(N, s, v, d):
    p = 1 - 2/N
    lam = s**(2/N)
    u = (v/s)**(2/N)
    Q = sum(u**j for j in range(N))
    Qp = sum(j*u**(j-1) for j in range(1, N))
    dl = ((N-1)*Q-u*Qp)/(lam*Q)
    dm = Qp/(lam*Q)
    A = s**(1+p)*Q
    m = N*(s**(1+p)+v**(1+p))/2
    n = N*(s**(1+p)-v**(1+p))/2
    f = (s*dl+d*v*dm)/2
    g = (s*dl-d*v*dm)/2
    return p, dl, dm, A, m, n, f, g


def chart(W):
    x, y = (W[0,0]+W[1,1])/2, (W[0,0]-W[1,1])/2
    z, w = (W[0,1]+W[1,0])/2, (W[1,0]-W[0,1])/2
    r, q = math.hypot(x,w), math.hypot(y,z)
    s, h = r+q, r-q
    assert min(r,q,abs(h),abs(w),abs(z)) > 1e-8
    return np.array([math.log(s), math.log(abs(h)), x-1, y]), int(np.sign(h)), int(np.sign(w)), int(np.sign(z))


def chart_rhs(N, d, beta, Y):
    ls, lv, e, y = Y
    s, v = math.exp(ls), math.exp(lv)
    r, q = (s+d*v)/2, (s-d*v)/2
    x = 1+e
    p, dl, dm, A, m, n, f, g = quantities(N,s,v,d)
    cp, cs = x/r, y/q
    U, V = -e*cp, y*cs
    C = m*cp**2+A*(1-cp**2)
    qdot = n*U-m*V+g/beta
    return np.array([N*s**p*(U-V)+dl/beta,
                     d*N*v**p*(U+V)+dm/beta,
                     -C*e+(f/beta-n*V)*cp,
                     y*(qdot/q-A*(1-cs**2))])


def direct_rhs(N, beta, W):
    U, sv, Vt = np.linalg.svd(W)
    s,v = sv
    _, dl, dm, _, _, _, _, _ = quantities(N,s,v,1)
    D = np.diag(np.diag(W)-1)
    Df = U.T @ D @ Vt.T
    mult = sum(np.outer(sv**(2*(N-1-j)/N),sv**(2*j/N)) for j in range(N))
    return U @ (-mult*Df+np.diag(sv*np.array([dl,dm])/beta)) @ Vt


def check_velocity():
    rng=np.random.default_rng(20261204)
    worst=0.; cases=0
    for N in [2,3,4,8]:
        for _ in range(50):
            W=rng.normal(size=(2,2))
            if abs(np.linalg.det(W))<1e-6: continue
            Y,d,xi,eta=chart(W)
            S=direct_rhs(N,1.3,W)
            x,y=(W[0,0]+W[1,1])/2,(W[0,0]-W[1,1])/2
            z,w=(W[0,1]+W[1,0])/2,(W[1,0]-W[0,1])/2
            xd,yd=(S[0,0]+S[1,1])/2,(S[0,0]-S[1,1])/2
            zd,wd=(S[0,1]+S[1,0])/2,(S[1,0]-S[0,1])/2
            r,q=math.hypot(x,w),math.hypot(y,z)
            rd,qd=(x*xd+w*wd)/r,(y*yd+z*zd)/q
            direct=np.array([(rd+qd)/(r+q),(rd-qd)/(r-q),xd,yd])
            exact=chart_rhs(N,d,1.3,Y)
            err=np.linalg.norm(exact-direct)/(1+np.linalg.norm(direct))
            worst=max(worst,err);cases+=1
            assert err < 2e-10,(N,W,err)
            ls,lv,e,y=Y
            Bdot=(2/N)*(math.exp(2*ls/N)*exact[0]+math.exp(2*lv/N)*exact[1])
            pred=2*(N-1)/(N*1.3)-4*((1+e)*e+y*y)
            assert abs(Bdot-pred)<1e-9*(1+abs(pred))
    print(f"signed chart vs SVD direct: {cases} cases, max relative discrepancy {worst:.3g}")


def scaled_rhs(N,d,beta,Y):
    ls,lv,R,y=Y
    s2=math.exp(2*ls)
    dot=chart_rhs(N,d,beta,[ls,lv,R/s2,y])
    dot[2]=s2*dot[2]+2*R*dot[0]
    return dot


def check_escape():
    # Both determinant signs, no invariant hyperplanes.
    starts=[np.array([[.9,.2],[.6,1.3]]),np.array([[.5,1.2],[1.5,.4]])]
    beta=1.0
    for N in [3,4,5,8]:
        for W in starts:
            Y,d,xi,eta=chart(W)
            ts=np.array([25.,50.,100.,200.,400.,1000.,2000.,4000.])
            Y[2]*=math.exp(2*Y[0])
            sol=solve_ivp(lambda t,Y:scaled_rhs(N,d,beta,Y),(0,ts[-1]),Y,method='Radau',
                          t_eval=ts,rtol=3e-9,atol=[1e-11,1e-11,1e-11,1e-18])
            assert sol.success,(N,d,sol.message)
            ls,lv,R,y=sol.y
            s,v=np.exp(ls),np.exp(lv)
            c=2*(N-1)/(N*beta)
            B=(s**(2/N)+v**(2/N))
            slope=(lv[-1]-lv[-2])/math.log(ts[-1]/ts[-2])
            target=N/(2*(N-1))
            ratio=R[-1]*beta/(N-1)
            print(f"N={N},d={d:+d}: B/(ct)={B[-1]/(c*ts[-1]):.6f}, v/s={v[-1]/s[-1]:.5g}, v exponent={slope:.6f} (target {target:.6f}), diag coefficient ratio={ratio:.6f}")
            assert abs(B[-1]/(c*ts[-1])-1)<.1
            assert 0 < ratio < 2.0
            assert v[-1]/s[-1] < v[-3]/s[-3]


def reduced_rhs(N,d,Y):
    lw,lv=Y
    w,v=math.exp(lw),math.exp(lv)
    r=math.hypot(1,w);s=2*r-d*v
    p,dl,dm,A,m,n,f,g=quantities(N,s,v,d)
    C=m/r**2+A*(1-1/r**2)
    return np.array([f*A/(r*C),dm-d*N*v**p*f/(r*r*C)])


def check_shadow():
    # The deterministic theorem supplies w0~Cw eps^(2/N), v0~Cv eps.
    # These are arbitrary nonzero fixed coefficients, not a random endpoint fit.
    for N in [3,4,8]:
        for d in [1,-1]:
            coeff=2**(2/N)/(N-1)
            ans=[]
            for L in [40.,100.,250.,500.]:
                Y=np.array([math.log(.7)-(2/N)*L,math.log(1.4)-L])
                def event(t,Y):return Y[0]-math.log(.1)
                event.terminal=True;event.direction=1
                sol=solve_ivp(lambda t,Y:reduced_rhs(N,d,Y),(0,4*L),Y,
                              events=event,rtol=2e-10,atol=1e-10,max_step=1.0)
                assert sol.success and len(sol.t_events[0])==1
                ans.append(sol.t_events[0][0]/L)
            print(f"N={N},d={d:+d}: box exit/log(1/eps)={','.join(f'{a:.6f}' for a in ans)}, target={coeff:.6f}")
            assert abs(ans[-1]-coeff)<.012

if __name__=='__main__':
    check_velocity()
    check_escape()
    check_shadow()
    print('PASS (floating-point diagnostics only)')
