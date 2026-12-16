import numpy as np
rng=np.random.default_rng(38)
def root(A):
    z,U=np.linalg.eigh((A+A.conj().T)/2)
    return (U*np.sqrt(np.maximum(z,0)))@U.conj().T
def norm(A): return np.linalg.norm(A,'fro')
def unitary(n,complex_):
    a=rng.normal(size=(n,n))
    if complex_: a=a+1j*rng.normal(size=(n,n))
    return np.linalg.qr(a)[0]
def mod(A): return root(A.conj().T@A)
def eqfam(m,n,d,complex_):
    kap=1/(1+np.sqrt(m))
    K=(1-kap)*np.eye(m)+kap*np.ones((m,m))
    W=unitary(n,complex_)[:,:m*d]@np.kron(root(K),np.eye(d))
    E=unitary(n,complex_)[:,:d]
    L=np.diag(np.exp(rng.normal(size=d)))
    return [E@L@W[:,i*d:(i+1)*d].conj().T for i in range(m)]
def repair(AA):
    m=len(AA);n=AA[0].shape[0]; d=n//m
    H=[mod(A) for A in AA]; den=norm(sum(H)); AA=[A/den for A in AA]; H=[X/den for X in H]
    VV=[];LL=[]
    for A in AA:
        u,s,vh=np.linalg.svd(A);V=u@vh;VV.append(V);LL.append(V@mod(A)@V.conj().T)
    kap=1/(1+np.sqrt(m)); K=(1-kap)*np.eye(m)+kap*np.ones((m,m));L=LL[0]
    vals,E=np.linalg.eigh(L); E=E[:,-d:];Lam=np.diag(np.maximum(vals[-d:],0));X=np.hstack([V.conj().T@root(Li)@E for V,Li in zip(VV,LL)])
    U,s,Vh=np.linalg.svd(X,full_matrices=False); U=U@Vh
    W=U@np.kron(root(K),np.eye(d)); BB=[E@Lam@W[:,i*d:(i+1)*d].conj().T for i in range(m)]
    delta=(1+np.sqrt(m))/2-norm(sum(AA))**2
    err=sum(norm(A-B)**2+norm(mod(A)-mod(B))**2 for A,B in zip(AA,BB))
    eq=norm(sum(BB))**2/norm(sum(map(mod,BB)))**2
    return delta,err,eq
max_ratio=0; eqerr=0; cases=0
for complex_ in [False,True]:
  for m in [2,3,4,5]:
    for n in [m,m+1,2*m+1,3*m]:
      for _ in range(10):
        d=rng.integers(1,n//m+1);AA=eqfam(m,n,d,complex_)
        for eps in [1e-2,1e-4,1e-6]:
          pert=[A+eps*(rng.normal(size=A.shape)+(1j*rng.normal(size=A.shape) if complex_ else 0)) for A in AA]
          delta,err,eq=repair(pert)
          eqerr=max(eqerr,abs(eq-(1+np.sqrt(m))/2));cases+=1
          if delta>1e-12: max_ratio=max(max_ratio,err/delta)
print('cases',cases,'max repair-error / deficit',max_ratio,'max equality ratio squared residual',eqerr)
