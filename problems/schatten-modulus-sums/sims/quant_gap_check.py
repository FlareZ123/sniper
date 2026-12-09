import numpy as np
from scipy.linalg import eigh

def power(A, p):
    z,U=eigh((A+A.conj().T)/2)
    return (U*np.maximum(z,0)**p)@U.conj().T

def op(A): return np.linalg.norm(A,2)

def check(rng,m,n,p):
    r=p/2;q=p/(2-p)
    As=[rng.normal(size=(n,n))+1j*rng.normal(size=(n,n)) for _ in range(m)]
    Ps=[power(A.conj().T@A,0.5) for A in As]
    scale=sum(np.trace(P).real for P in Ps)
    As=[A/scale for A in As];Ps=[P/scale for P in Ps]
    B=sum(Ps);U=op(B);beta=eigh(B,eigvals_only=True)[0]
    M=sum(As);Bi=power(B,-0.5);C=Bi@M.conj().T@M@Bi
    Bq=power(B,q);S=np.trace(Bq).real;Cs=Bq/S
    H=B-Cs;alpha=r*S**(1-r);mu=r*(1-r)*U**(r-2)
    delta=S**(1-r)-np.sum(np.linalg.svd(M,compute_uv=False)**p)
    assert delta+1e-10>=alpha*(1-np.trace(C).real)+mu/2*np.linalg.norm(power(B,.5)@(C-Cs)@power(B,.5),'fro')**2
    K=(np.sqrt(U)+1)/np.sqrt(alpha)+np.sqrt(2/mu)/beta
    Es=[Bi@P@Bi for P in Ps]
    e=max(op(power(E,.5)@H@power(E,.5)) for E in Es)
    assert e<=K*np.sqrt(max(delta,0))+1e-10
    vals=eigh(H,eigvals_only=True);g=min(abs(vals));h=max(abs(vals));k=min(sum(vals>0),sum(vals<0));tau=2*e/g
    if m*tau<=.5:
        Ep=[];Vs=[]
        for E in Es:
            lam,W=eigh(E);keep=lam>=tau
            assert sum(keep)<=k
            Ep.append((W[:,keep]*lam[keep])@W[:,keep].conj().T)
            v=(np.sqrt(lam[keep])[:,None]*W[:,keep].conj().T)
            Vs.append(np.pad(v,((0,k-v.shape[0]),(0,0))))
        V=np.concatenate(Vs)@power(sum(Ep),-.5)
        assert np.linalg.norm(V.conj().T@V-np.eye(n))<1e-8
        T=V@H@V.conj().T
        assert max(op(T[j*k:(j+1)*k,j*k:(j+1)*k]) for j in range(m))<=e*(1+4*m*h/g)+1e-10
    if m*k<n: assert delta+1e-10>=(g/(4*m*K))**2

if __name__=='__main__':
    rng=np.random.default_rng(20261207)
    for _ in range(250):
        m=int(rng.integers(2,7));n=int(rng.integers(2,10));p=rng.uniform(1.05,1.95)
        check(rng,m,n,p)
    print('250 random complex diagnostics passed (not proof)')
