#!/usr/bin/env python3
"""Nonrigorous arbitrary-precision diagnostic of the near-order-one theorem.
At fixed L solve for scaled epsilon, delta at the double zero -L, then
compute a nonreal zero in the rescaled y-plane. The analytic proof does
not depend on these samples, and mpmath is not used as interval arithmetic.
"""
import mpmath as mp


def values(a,b,z,N,parameter_derivatives=False):
    p=mp.mpc(1) if isinstance(z,mp.mpc) else mp.mpf(1)
    f=df=de=dd=dfe=dfd=mp.mpf(0)
    for k in range(N):
        arg=a*k+b;term=p*mp.rgamma(arg);f+=term
        dterm=k*term/z if k else mp.mpf(0);df+=dterm
        if parameter_derivatives:
            psi=-mp.digamma(arg)
            de+=(k+1)*psi*term;dd+=psi*term
            dfe+=(k+1)*psi*dterm;dfd+=psi*dterm
        p*=z
    return f,df,de,dd,dfe,dfd


def solve(L):
    mp.mp.dps=max(90,int(2*L/mp.log(10))+65)
    L=mp.mpf(L);h=mp.exp(-L);es=h*L**3;ds=h*L**2
    N=int(8*L+150);u=v=mp.mpf(1)
    for i in range(15):
        a=1+u*es;b=a+v*ds
        f,g,de,dd,dfe,dfd=values(a,b,-L,N,True)
        res=max(abs(f/h),abs(g/h))
        if res<mp.mpf('1e-35'):break
        M=mp.matrix([[de*es/h,dd*ds/h],[dfe*es/h,dfd*ds/h]])
        d=mp.lu_solve(M,mp.matrix([f/h,g/h]))
        u-=d[0];v-=d[1]
    else: raise RuntimeError('Newton did not converge')
    assert u>0 and v>0 and a<b<2
    y0=mp.findroot(lambda y:mp.exp(y)-1-y,2.1+7.5j)
    y=mp.findroot(lambda y:values(a,b,-L+y,N)[0]/h,(y0,y0+mp.mpf('.1')),tol=mp.mpf('1e-30'),maxsteps=50)
    assert mp.re(y)>0 and mp.im(y)>0
    assert abs(values(a,b,-L+y,N)[0]/h)<mp.mpf('1e-25')
    print('L',int(L),'epsilon/(L^3 e^-L)',mp.nstr(u,12),'delta/(L^2 e^-L)',mp.nstr(v,12),'rescaled complex root',mp.nstr(y,16),'error to limit',mp.nstr(abs(y-y0),8),flush=True)


if __name__=='__main__':
    for L in (20,40,80):solve(L)
