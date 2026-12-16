"""Finite diagnostics for arbitrary-width selection and depth-two Schur scales.
Requires numpy/scipy. Finite cutoffs/tolerances are NOT rigorous asymptotics.
"""
import numpy as np
from scipy.integrate import solve_ivp

def metric(W,F,N):
    U,s,Vt=np.linalg.svd(W,full_matrices=False)
    a=2/N
    M=sum(np.outer(s**(a*(N-1-k)),s**(a*k)) for k in range(N))
    return U@(M*(U.T@F@Vt.T))@Vt,s,U,Vt

def section(G,N,eps,L=40.,rtol=2e-10):
    d=G.shape[0]; I=np.eye(d)
    def f(t,y):
        W=y.reshape(d,d); F=I-eps*np.diag(np.diag(W))
        return metric(W,F,N)[0].ravel()
    def event(t,y):
        return np.linalg.norm(y.reshape(d,d),2)-L
    event.terminal=True;event.direction=1
    sol=solve_ivp(f,(0,100),G.ravel(),events=event,rtol=rtol,
                  atol=rtol*.02,max_step=.2)
    assert sol.success and len(sol.t_events[0]),sol.message
    return sol.y_events[0][0].reshape(d,d),sol.t_events[0][0]

def clock(G,N,eps,Lend,rtol=2e-10):
    d=G.shape[0]; I=np.eye(d);p=1-2/N
    W,t0=section(G,N,eps,rtol=rtol);s0=np.linalg.norm(W,2)
    def f(x,y):
        Z=y[:-1].reshape(d,d)
        F=I-eps*np.exp(x)*np.diag(np.diag(Z))
        M,s,U,Vt=metric(Z,F,N);c=U[:,0]@F@Vt[0]
        if c<.1: raise RuntimeError("clock loss")
        return np.r_[(M/(N*c)-Z).ravel(),np.exp(-p*x)/(N*c)]
    sol=solve_ivp(f,(np.log(s0),np.log(Lend)),np.r_[(W/s0).ravel(),t0],
                  rtol=rtol,atol=rtol*.005,max_step=.1)
    assert sol.success,sol.message
    return Lend*sol.y[:-1,-1].reshape(d,d),sol.y[-1,-1]

def endpoint(G,N,eps,rho=.2,rtol=2e-10):
    d=G.shape[0]; I=np.eye(d)
    W,t0=clock(G,N,eps,rho/eps,rtol=rtol); W*=eps
    def f(t,y):
        Z=y.reshape(d,d);F=I-np.diag(np.diag(Z))
        return metric(Z,F,N)[0].ravel()
    def event(t,y):
        return np.linalg.norm(np.diag(y.reshape(d,d))-1)-2e-10
    event.terminal=True;event.direction=-1
    sol=solve_ivp(f,(0,300),W.ravel(),events=event,rtol=rtol,
                  atol=rtol*.02,max_step=.2)
    assert sol.success and len(sol.t_events[0]),sol.message
    W=sol.y_events[0][0].reshape(d,d)
    assert np.linalg.norm(np.diag(W)-1)<2.01e-10
    return W,t0

def compare(G,N,epslist,L,rtol):
    Y,T=clock(G,N,0.,L,rtol)
    U,c,Vt=np.linalg.svd(Y);target=np.outer(np.sign(U[:,0]),np.sign(U[:,0]))
    rows=[]
    for eps in epslist:
        W,t0=endpoint(G,N,eps,rtol=rtol);ss=np.linalg.svd(W,compute_uv=False)
        rows.append((eps,float(np.linalg.norm(W-target)),
                     float(np.max(np.abs(ss[1:]/eps/c[1:]-1))),float(t0)))
    print("case",G.shape[0],N,int(np.sign(np.linalg.det(G))),
          "alignment",U[:,0]@Vt[0],"finite inner small singulars",c[1:],
          "finite T",T,"rows",rows)

def depth2_data(G,targets):
    U,s,Vt=np.linalg.svd(G);X=U*np.sqrt(s);Y=Vt.T*np.sqrt(s)
    P0=X+Y;Q0=X-Y
    a=np.sum(P0*P0,axis=1);b=np.sum(Q0*Q0,axis=1)
    S=2*np.sqrt(targets/a);P=S[:,None]*P0;Q=Q0/S[:,None]
    Up,sv,Vpt=np.linalg.svd(P);r=np.sum(sv>1e-10)
    L=Up[:,r:];R=Vpt.T[:,r:];B=L.T@Q@R
    co=np.linalg.eigvalsh(B@B.T)[::-1]/4
    def endpoint2(e):
        Se=np.sqrt((2*targets+np.sqrt(4*targets**2+e**2*a*b))/a)
        Pe=Se[:,None]*P0;Qe=e*Q0/Se[:,None]
        return (Pe+Qe)@(Pe-Qe).T/4
    return r,co,endpoint2

if __name__=="__main__":
    rng=np.random.default_rng(20261204)
    for d,N in [(3,3),(3,5),(4,4),(5,8)]:
        compare(rng.normal(size=(d,d)),N,[1e-3,1e-4,1e-5],1e5,2e-10)
    rng=np.random.default_rng(61)
    for d,N,sign in [(3,3,1),(3,3,-1),(4,5,1),(4,5,-1),(6,8,1),(6,8,-1)]:
        O,_=np.linalg.qr(rng.normal(size=(d,d)))
        ev=np.linspace(1.,.4,d);ev[0]=4.;ev[-1]*=sign
        G=O@np.diag(ev)@O.T+.05*rng.normal(size=(d,d))
        compare(G,N,[1e-3,1e-4,1e-5,1e-6],1e6,4e-11)
        if N==3:compare(G,N,[1e-5,1e-6,1e-7],1e7,3e-13)
    rng=np.random.default_rng(20261204)
    for d,k in [(3,1),(4,2),(5,3),(6,2)]:
        O,_=np.linalg.qr(rng.normal(size=(d,d)))
        polar=O@np.diag([-1]*k+[1]*(d-k))@O.T
        H=rng.normal(size=(d,d));H=H@H.T+np.eye(d);G=polar@H
        r,co,ep=depth2_data(G,np.linspace(1.,2.,d))
        e=1e-4;W=ep(e);ss=np.linalg.svd(W,compute_uv=False)
        err=np.max(abs(ss[r:]/e**2/co-1))
        assert r==d-k and err<1e-5
        assert np.linalg.slogdet(W)[0]==np.linalg.slogdet(G)[0]
        print("depth2",d,k,"coeff",co,"relative error",err)
