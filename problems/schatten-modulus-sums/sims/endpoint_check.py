"""Floating-point diagnostics, not the proof. NumPy only."""
import numpy as np
from math import log, sqrt, acosh, cosh, exp

def rank_one_log(p, m, x):
    s=p-1; q=p/(2-p); b=m-1
    return .5*(np.logaddexp(log(x),log(b))+np.logaddexp(q*log(x),log(b))/q-2*np.logaddexp(p*log(x),log(b))/p)

def log_upper(p,m):
    s=p-1; q=p/(2-p)
    t=s*q*acosh(sqrt(m))
    return (np.logaddexp(t,-t)-log(2))/q

def power(A,p):
    a,U=np.linalg.eigh(A)
    assert np.min(a)>0
    return (U*(a**p))@U.conj().T

def sn(A,p):
    return np.linalg.norm(np.linalg.svd(A,compute_uv=False),ord=p)

rng=np.random.default_rng(20261204)
checks=0
for m in [2,3,5,8]:
    for n in [2,3,6,12]:
        for p in [1.01,1.05,1.1,1.2,1.3,1.4]:
            s=p-1; q=p/(2-p)
            assert s*q<=1
            for _ in range(10):
                blocks=[]; right=[]; left=[]
                for i in range(m):
                    K=rng.normal(size=(n,n))+1j*rng.normal(size=(n,n))
                    P=K.conj().T@K+1e-4*np.eye(n)
                    W=np.linalg.qr(rng.normal(size=(n,n))+1j*rng.normal(size=(n,n)))[0]
                    R=power(P,.5)
                    blocks.append(P); right.append(R); left.append(W@R)
                V=np.hstack(right); U=np.hstack(left)
                X=V.conj().T@V
                xx,Q=np.linalg.eigh(X); pos=xx>1e-10*xx.max(); xx=xx[pos]; Q=Q[:,pos]
                D=np.zeros_like(X)
                for i,P in enumerate(blocks): D[i*n:(i+1)*n,i*n:(i+1)*n]=P
                dd,T=np.linalg.eigh(D)
                overlap=abs(Q.conj().T@T)**2
                w=xx[:,None]**p*overlap/np.sum(xx**p)
                z=np.log(xx[:,None]/dd[None,:])
                M=lambda t:np.sum(w*np.exp(t*z))
                assert M(1)<=m+1e-9 and M(-1)<=1+1e-9
                bound=.5*(log(M(-s))+log(M(s*q))/q)
                actual=log(sn(U@V.conj().T,p)/sn(V@V.conj().T,p))
                assert actual<=bound+1e-9<=log_upper(p,m)+2e-9, (m,n,p,actual,bound,log_upper(p,m))
                checks+=1
print('PASS',checks,'random block-Gram diagnostics')
for m in [2,3,10,100,10000]:
    for s in [.001,.01,.05,.1,.2,.4]:
        for x in [1,2,9,m-1,(m-1)**(1/(1+s)),(m-1)**(1-s)]:
            assert rank_one_log(1+s,m,x)<=log_upper(1+s,m)+1e-11
            checks+=1
print('PASS 180 lower/upper comparisons')
for tau in [.1,1.,3.,5.]:
    for s in [.05,.01,.002]:
        L=tau/s; q=(1+s)/(1-s)
        t=exp(-tau)/(1+exp(-tau)); loga=log(t); logb=log(1-t)
        H=lambda u:np.logaddexp((1+u)*loga,(1+u)*logb-u*L)
        lower=.5*(H(q-1)/q-2*H(s)/(1+s))
        print('tau',tau,'s',s,'lower',exp(lower),'target',cosh(tau/2))
