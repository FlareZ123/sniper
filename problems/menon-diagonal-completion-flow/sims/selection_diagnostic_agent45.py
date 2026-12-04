"""Floating-point diagnostic for signed-SVD equations and small-init constants.
Not a proof. Run with Python 3, numpy, scipy.
"""
import numpy as np
from scipy.integrate import solve_ivp


def rot(t):
    c,s=np.cos(t),np.sin(t)
    return np.array([[c,-s],[s,c]])


def matrix(q, sign):
    l,m,theta,phi=q
    return rot((theta+phi)/2)@np.diag([np.exp(l),sign*np.exp(m)])@rot((phi-theta)/2).T


def components(q, sign, N):
    l,m,theta,phi=q
    L,M=np.exp(l),np.exp(m)
    lam=sign*M
    r,s=(L+lam)/2,(L-lam)/2
    x,z=r*np.cos(theta),s*np.cos(phi)
    beta=1-2/N
    A=sum(L**(2*(N-k)/N)*M**(2*(k-1)/N) for k in range(1,N+1))
    a=(1-x)*np.cos(theta)
    b=z*np.cos(phi)
    return L,M,r,s,x,z,beta,A,a,b


def rhs(q, sign, N, rescale=False):
    L,M,r,s,x,z,beta,A,a,b=components(q,sign,N)
    theta,phi=q[2:]
    v=np.array([N*L**beta*(a-b),sign*N*M**beta*(a+b),
                A*(x-1)*np.sin(theta)/r,A*z*np.sin(phi)/s])
    return v/L**beta if rescale else v


def direct(W,N):
    U,sg,Vt=np.linalg.svd(W)
    D=np.diag(np.diag(W)-1)
    M=U.T@D@Vt.T
    K=sum(np.outer(sg**(2*(N-k)/N),sg**(2*(k-1)/N)) for k in range(1,N+1))
    return -U@(M*K)@Vt


def reconstructed_derivative(q,sign,N):
    l,m,theta,phi=q
    v=rhs(q,sign,N)
    U=rot((theta+phi)/2); V=rot((phi-theta)/2)
    J=np.array([[0.,-1.],[1.,0.]])
    S=np.diag([np.exp(l),sign*np.exp(m)])
    dS=np.diag(np.diag(S)*v[:2]); da=(v[2]+v[3])/2; db=(v[3]-v[2])/2
    return U@(dS+da*J@S-db*S@J)@V.T


def initial(G,eps):
    x,y=(G[0,0]+G[1,1])/2,(G[1,0]-G[0,1])/2
    z,w=(G[0,0]-G[1,1])/2,(G[0,1]+G[1,0])/2
    r,s=np.hypot(x,y),np.hypot(z,w)
    sign=1 if r>s else -1
    return np.array([np.log(eps*(r+s)),np.log(eps*abs(r-s)),np.arctan2(y,x),np.arctan2(w,z)]),sign


def solve(G,eps,N):
    q,sign=initial(G,eps)
    def event(t,q):
        _,_,_,_,x,z,*_=components(q,sign,N)
        return (x-1)**2+z*z-1e-19
    event.terminal=True; event.direction=-1
    sol=solve_ivp(lambda t,q:rhs(q,sign,N,True),(0,1000),q,rtol=2e-10,atol=2e-12,events=event,method='DOP853')
    assert sol.success and len(sol.t_events[0]),(G,eps,N,sol.message,sol.y[:,-1])
    qend=sol.y[:,-1]
    L,M,r,s,x,z,beta,A,a,b=components(qend,sign,N)
    W=matrix(qend,sign)
    sv=np.linalg.svd(G,compute_uv=False)
    C=(sv[1]**(-beta)-sign*sv[0]**(-beta))**(-1/beta)
    e=abs(M/(eps*C)-1)
    eta=np.sign(G[0,1]+G[1,0]); limit=np.array([[1,eta],[eta,1]])
    return e,np.max(np.abs(W-limit)),M/(eps*C)


def main():
    rng=np.random.default_rng(4512)
    maxerr=0
    for N in [2,3,4,5,8,17]:
        for sign in [-1,1]:
            for i in range(200):
                q=np.array([rng.uniform(-5,3),0,rng.uniform(-np.pi,np.pi),rng.uniform(-np.pi,np.pi)])
                q[1]=q[0]-rng.uniform(.01,5)
                W=matrix(q,sign)
                e=np.linalg.norm(direct(W,N)-reconstructed_derivative(q,sign,N))/(1+np.linalg.norm(direct(W,N)))
                maxerr=max(maxerr,e)
    assert maxerr<1e-9,maxerr
    print('signed SVD RHS: 2400 comparisons PASS; max normalized error',maxerr)
    # Fixed generic inputs spanning both determinant signs and initially negative traces.
    Gs=[np.array([[.2,1.4],[-.5,1.1]]),np.array([[-2.,.4],[-.8,-1.]]),
        np.array([[.2,2.1],[1.3,-.4]]),np.array([[-1.2,-.8],[.9,.3]])]
    for N in [3,4,5,8]:
        for G in Gs:
            vals=[solve(G,eps,N) for eps in [1e-3,1e-6,1e-10]]
            print('N',N,'det',np.sign(np.linalg.det(G)),'ratio',*[round(v[2],8) for v in vals], 'final distance',round(vals[-1][1],8))
            assert vals[-1][0]<.02 and vals[-1][1]<.04,(N,G,vals)
    print('48 integration diagnostics PASS (not formal proof)')

if __name__=='__main__':main()
