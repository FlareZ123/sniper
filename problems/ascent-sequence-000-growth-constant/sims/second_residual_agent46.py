"""Large-x monomial-limit numerical diagnostic of the second rank correction.
This is not a premise of the analytic proof. Requires numpy.
"""
import numpy as np

def g(q,z,r):
    return r*z-r*(np.exp(-q*(1-z))-np.exp(-q))/(-np.expm1(-q))

def h2(q,z,r):
    e=np.exp(-q); d=-np.expm1(-q)
    mean=r/2-r*(1/q-e/d)
    integ=r*z*z/2-r*((np.exp(-q*(1-z))-e)/q-e*z)/d
    return mean*z-integ

def corrections(q,z,alpha,primitive,m,r):
    B=r*(r-alpha)/(2*(r+1))
    H=(r-1)*z*(1-z)/2+(r-1)/(2*(r+1))*(primitive-alpha*z)
    R=-q*z-q*alpha/(2*(r+1))+q/m*B*z+q*q/m*H
    K=(q*h2(q,z,r)+g(q,z,r))/m
    return R,K

def check(r,q,N,seed=5):
    rng=np.random.default_rng(seed)
    c=rng.integers(1,r+1,size=N,dtype=np.int64)
    p=np.concatenate(([0],np.cumsum(c)))
    p2=np.concatenate(([0],np.cumsum(c*c)))
    m=p[-1];a=p2[-1]/m
    I=np.arange(N)
    A0=r/(r+1); C0=r*(2*r+1)/(2*(r+1))
    for h in [0,N//3,N//2,N-1]:
        z=p[h]/m; prim=p2[h]/m
        A=(I>=h).astype(int);m1=m+r*A-1
        a1=(p2[-1]+1-2*c+r*r*A)/m1
        z1=(p[:-1]+c-1)/m1; prim1=(p2[:-1]+(c-1)**2)/m1
        R,K=corrections(q,z,a,prim,m,r);R1,K1=corrections(q,z1,a1,prim1,m1,r)
        rates=c*q/(-np.expm1(-q))*np.exp(q*(A-1)+(R1-R)+(K1-K))
        eps=1e-4; rp,kp=corrections(q+eps,z,a,prim,m,r);rm,km=corrections(q-eps,z,a,prim,m,r)
        diff=r*((rp+kp)-(rm+km))/(2*eps)
        res=rates.sum()-m-diff-A0*q
        print(f'r={r} q={q:3} mass={m:9} z={z:.4f} constant={res:.8f} target={C0:.8f} scale={1/q+q*q/m:.6f}')

if __name__=='__main__':
    for r in [2,3,5]:
        for q,N in [(20,100000),(50,500000),(100,1500000)]:
            check(r,q,N)
