"""Numerical sanity only: PSD Gram measurement, trace-deficit bounds and projection rounding."""
import numpy as np
from scipy.linalg import eigh
rng=np.random.default_rng(20261201)
def powm(a,p):
    z,v=eigh((a+a.conj().T)/2)
    return (v*np.maximum(z,0)**p)@v.conj().T
def tracepower(a,p):
    return np.maximum(eigh((a+a.conj().T)/2,eigvals_only=True),0).__pow__(p).sum()
max_ratio={}
trials=0
for p in (1.1,1.3,1.5,1.9,2,2.1,3,6,10):
    for m in (2,3,5):
        n=6
        for trial in range(25):
            A=[]
            for i in range(m):
                k=int(rng.integers(1,n+1));x=rng.normal(size=(n,k))+1j*rng.normal(size=(n,k));a=x@x.conj().T;A.append(a)
            S=sum(A);scale=tracepower(S,p)**(1/p);A=[a/scale for a in A];S=sum(A)
            deficit=tracepower(S,p)-sum(tracepower(a,p) for a in A)
            roots=[powm(a,p/2) for a in A];dens=[r@r for r in roots];T=np.concatenate(roots,axis=1);G=T.conj().T@T;H=powm(G,0.5)
            err=sum(np.linalg.norm(H[i*n:(i+1)*n,j*n:(j+1)*n])**2 for i in range(m) for j in range(m) if i!=j)
            C=1/(p-1) if p>=2 else 4*m**(2-p)/(p*(p-1))
            assert err<=C*deficit+1e-8,(m,p,err,deficit,C)
            qsum=0;harsum=0
            for i in range(m):
                x,U=eigh(A[i]);x=np.maximum(x,0)
                for j in range(m):
                    if i==j: continue
                    y,V=eigh(A[j]);y=np.maximum(y,0);mass=np.abs(U.conj().T@V)**2
                    xp=x[:,None]**p;yp=y[None,:]**p
                    harm=np.divide(xp*yp,xp+yp,out=np.zeros_like(mass),where=(xp+yp)>0)
                    harsum+=2*np.sum(mass*harm)
                    qsum+=np.sum(mass*(x[:,None]**(p-1))*y[None,:])
            assert err<=harsum+1e-8,(m,p,err,harsum)
            if p>=2: assert (p-1)*qsum<=deficit+1e-8
            Z=sum(dens);z,U=eigh(Z);inv=np.zeros_like(z);inv[z>1e-13]=z[z>1e-13]**(-0.5);F=(U*inv)@U.conj().T
            effects=[F@d@F for d in dens];alpha=1/(16*m*m);frames=[];ids=[]
            for i,E in enumerate(effects):
                z,U=eigh(E);V=U[:,z>=1-alpha];frames.append(V);ids.extend([i]*V.shape[1])
            T=np.concatenate(frames,axis=1)
            V=T@powm(T.conj().T@T,-0.5) if T.shape[1] else T
            ps=[]
            for i in range(m):
                W=V[:,np.array(ids,dtype=int)==i];ps.append(W@W.conj().T)
            assert np.linalg.norm(sum(ps)@sum(ps)-sum(ps))<1e-7
            max_ratio[p]=max(max_ratio.get(p,0),err/max(deficit,1e-30));trials+=1
print('PASS',trials,'random PSD families; max measurement-error/trace-deficit by p:',max_ratio)
