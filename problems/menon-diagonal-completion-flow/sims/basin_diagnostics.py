"""Finite diagnostics on invariant strata; analytic proof does not depend on numerics."""
import numpy as np
from scipy.integrate import solve_ivp
from math import sqrt

def diagloss(W):return np.diag(W)-1

def classify(W):
    if np.linalg.norm(W)<1e-14:return np.zeros((2,2))
    if abs(np.linalg.det(W))<1e-13:
        U,s,V=np.linalg.svd(W);u=U[:,0]+V[0,:]
        if abs(u[0])<1e-10:return np.diag([0,int(abs(u[1])>=1e-10)])
        if abs(u[1])<1e-10:return np.diag([1,0])
        return None
    if np.allclose(W,W.T) and max(np.linalg.eigvalsh(W))<0:return np.zeros((2,2))
    S=W@np.diag([1,-1])
    if np.allclose(S,S.T):
        z=np.linalg.eigvalsh(S)
        if min(z)>0:return np.diag([1,0])
        if max(z)<0:return np.diag([0,1])
    return None

def solve_plane(W,N,T,end=600):
    S=W@T
    def rhs(t,y):
        X=np.array([[y[0],y[1]],[y[1],y[2]]]);l,U=np.linalg.eigh(X);D=U.T@np.diag(np.diag(X)-np.diag(T))@U
        z=abs(l)**(2/N);A=sum(np.outer(z**(N-k),z**(k-1)) for k in range(1,N+1))
        F=-U@(A*D)@U.T;return [F[0,0],F[0,1],F[1,1]]
    sol=solve_ivp(rhs,(0,end),[S[0,0],S[0,1],S[1,1]],rtol=1e-10,atol=1e-14,method='LSODA')
    a,b,d=sol.y[:,-1];return np.array([[a,b],[b,d]])@T

def solve_full(W,N,end=600):
    def rhs(t,y):
        X=y.reshape(2,2);U,l,V=np.linalg.svd(X);D=U.T@np.diag(diagloss(X))@V.T
        z=l**(2/N);A=sum(np.outer(z**(N-k),z**(k-1)) for k in range(1,N+1))
        return (-U@(A*D)@V).ravel()
    sol=solve_ivp(rhs,(0,end),W.ravel(),rtol=1e-10,atol=1e-14,method='LSODA');return sol.y[:,-1].reshape(2,2)

def solve_rank1(W,N,end=600):
    U,s,V=np.linalg.svd(W);a=U[:,0]*sqrt(s[0]);b=V[0,:]*sqrt(s[0]);P=a+b;Q=a-b
    P[abs(P)<1e-13]=0;Q[abs(Q)<1e-13]=0
    def rhs(t,y):
        P,Q=y[:2],y[2:];a=(P+Q)/2;b=(P-Q)/2;sigma=(a@a+b@b)/2;D=a*b-1
        c=(N/2-1)*((a*D)@b)/sigma
        return sigma**(1-2/N)*np.r_[(-D-c)*P,(D-c)*Q]
    sol=solve_ivp(rhs,(0,end),np.r_[P,Q],rtol=1e-10,atol=1e-14,method='LSODA');P=sol.y[:2,-1];Q=sol.y[2:,-1];return np.outer((P+Q)/2,(P-Q)/2)

def limit2(W):
    U,s,V=np.linalg.svd(W);A=U@np.diag(np.sqrt(s));B=V.T@np.diag(np.sqrt(s));P=A+B;Q=A-B
    for i in range(2):
        a=P[i]@P[i];b=Q[i]@Q[i]
        if a<1e-24:P[i]=0;Q[i]=0;continue
        h=(2+sqrt(4+a*b))/a;P[i]*=sqrt(h);Q[i]/=sqrt(h)
    return (P+Q)@(P-Q).T/4

def test():
    cases=[np.array([[2.,.4],[.4,1.]]),np.array([[-2.,.4],[.4,-1.]]),np.array([[.7,.4],[.4,-1.]]),np.array([[1.,.4],[-.4,-.7]]),np.array([[-1.,.4],[-.4,.7]]),np.array([[.7,.8],[-.8,-.4]]),np.array([[-.7,.8],[-.8,-.4]]),np.array([[.3,-.5],[1.,.2]]),np.diag([1.,-1.]),np.diag([-1.,1.]),np.diag([-1.,-1.]),np.array([[.3,.6],[.6,1.2]]),-np.array([[.3,.6],[.6,1.2]]),np.array([[.3,-.6],[.6,-1.2]]),np.array([[-.3,-.6],[.6,1.2]]),np.array([[.3,.2],[.6,.4]])]
    k=0
    for N in (2,3,5,8):
        for W0 in cases:
            end=12 if N==2 else 600
            if abs(np.linalg.det(W0))<1e-13:W=solve_rank1(W0,N,end)
            elif np.allclose(W0,W0.T):W=solve_plane(W0,N,np.eye(2),end)
            elif np.allclose(W0@np.diag([1,-1]),(W0@np.diag([1,-1])).T):W=solve_plane(W0,N,np.diag([1,-1]),end)
            else:W=solve_full(W0,N,end)
            P=classify(W0)
            err=np.max(abs(diagloss(W))) if P is None else np.linalg.norm(W-P)
            assert err<(.0001 if P is None else .08),(N,W0,W,P,err)
            if N==2:assert np.max(np.abs(W-limit2(W0)))<1e-4,(W,W0,limit2(W0))
            k+=1
    print('invariant-stratum diagnostics',k)
    rng=np.random.default_rng(42);n=100000;G=rng.normal(size=(n,2,2));G=G[np.linalg.det(G)>0];_,s,V=np.linalg.svd(G);P=(V.transpose(0,2,1)*s[:,None,:])@V
    c=P[:,0,1]/np.sqrt(P[:,0,0]*P[:,1,1]);target=lambda x: .5+x/np.sqrt(2*(1+x*x))
    d=max(abs(np.mean(c<=x)-target(x)) for x in np.linspace(-1,1,101));print('positive-det limiting c Monte Carlo KS-grid',len(c),d)
if __name__=='__main__':test()
