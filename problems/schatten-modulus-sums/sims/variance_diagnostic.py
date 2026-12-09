"""Float64 diagnostics for the endpoint variational coefficient."""
import numpy as np
from scipy.linalg import solve_sylvester

def calc(X,sizes):
    X=X/np.trace(X)
    a,U=np.linalg.eigh(X); assert min(a)>0
    LX=(U*np.log(a))@U.T.conj(); Xlog=X@LX
    B=np.zeros_like(X); offset=0
    for n in sizes:
        sl=slice(offset,offset+n); offset+=n
        D=X[sl,sl]; J=Xlog[sl,sl]
        B[sl,sl]=solve_sylvester(D,D,2*J)
    K=LX-B; H=X@K+K@X
    phi=.5*np.trace(X@K@K).real
    return X,H,phi

def psqrt(X):
    a,U=np.linalg.eigh(X); assert min(a)>0
    return (U*np.sqrt(a))@U.T.conj()

def sn(A,p): return np.linalg.norm(np.linalg.svd(A,compute_uv=False),ord=p)

rng=np.random.default_rng(20261204)
checks=0
for sizes in [(1,1),(1,2),(2,2),(2,3,1),(2,2,2,2)]:
    n=sum(sizes)
    for i in range(10):
        A=rng.normal(size=(n,n))+1j*rng.normal(size=(n,n))
        X,H,phi=calc(A@A.conj().T+.2*np.eye(n),sizes)
        V=psqrt(X)
        s=1e-4; Y=X+s*H; U=psqrt(Y)
        offset=0; As=[]; S=0
        for k in sizes:
            sl=slice(offset,offset+k); offset+=k
            As.append(U[:,sl]@V[:,sl].conj().T)
            S=S+V[:,sl]@V[:,sl].conj().T
            assert np.max(abs(Y[sl,sl]-X[sl,sl]))<1e-9
        z=np.log(sn(sum(As),1+s)/sn(S,1+s))/s**2
        assert abs(z-phi)<.001,(z,phi)
        v=np.zeros(n,dtype=complex); v[0]=1
        c=np.vdot(v,np.linalg.solve(X,v)).real
        d=2*c
        eps=1e-10
        Z=np.block([[X,np.sqrt(eps)*v[:,None]],[np.sqrt(eps)*v[None,:].conj(),np.array([[eps*d]])]])
        _,_,phi2=calc(Z,(*sizes[:-1],sizes[-1]+1))
        assert phi2>phi,(sizes,phi,phi2)
        checks+=1
print('PASS',checks,'pair realizations, local coefficient expansions and strict-growth extensions')
