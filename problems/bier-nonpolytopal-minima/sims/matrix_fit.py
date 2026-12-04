import numpy as np
from scipy.optimize import minimize
import json,sys,time,itertools
from math import gcd
n=6
OFF=np.where(~np.eye(n,dtype=bool))
PAIRS=list(zip(*OFF))
P=np.array(PAIRS)

def constraints(k):
    bits=np.array([bool(k>>s&1) for s in range(64)])
    maxima=[s for s in range(1,63) if bits[s] and all(not bits[s|1<<i] for i in range(n) if not s>>i&1)]
    minima=[s for s in range(1,64) if not bits[s] and all(bits[s^1<<i] for i in range(n) if s>>i&1)]
    return maxima,minima

def fit(k,seed=1,trials=8,margin=.1):
    mx,mi=constraints(k);groups=[]
    for size in range(2,7):
        masks=[s for s in mx+mi if s.bit_count()==size]
        if masks:
            inds=np.array([[i for i in range(n) if s>>i&1] for s in masks]);signs=np.array([1 if s in mi else -1 for s in masks])
            groups.append((inds,signs))
    rng=np.random.default_rng(seed)
    def fg(z):
        C=np.zeros((n,n));C[OFF]=np.exp(z);G=np.zeros((n,n));loss=0.
        for inds,signs in groups:
            M=C[inds[:,:,None],inds[:,None,:]]
            ev,R=np.linalg.eig(M);imax=np.argmax(ev.real,axis=-1);rho=ev[np.arange(len(ev)),imax].real
            l=margin-signs*np.log(rho);bad=l>0
            if not bad.any():continue
            v=R[np.arange(len(ev)),:,imax].real
            el,L=np.linalg.eig(M[bad].transpose(0,2,1));L=L[np.arange(len(el)),:,np.argmax(el.real,axis=-1)].real
            V=v[bad];den=np.einsum('bi,bi->b',L,V)*rho[bad]
            coef=-2*l[bad]*signs[bad]/den
            Gsmall=coef[:,None,None]*L[:,:,None]*V[:,None,:]
            I=inds[bad];np.add.at(G,(I[:,:,None],I[:,None,:]),Gsmall)
            loss+=np.sum(l[bad]**2)
        return loss,G[OFF]*C[OFF]
    best=1e9
    for t in range(trials):
        init=np.full(len(PAIRS),-1.)+rng.normal(0,1. if t else .15,len(PAIRS))
        sol=minimize(fg,init,jac=True,method='L-BFGS-B',bounds=[(-8.,8.)]*len(PAIRS),options={'maxiter':600,'ftol':1e-12,'gtol':1e-8,'maxls':40})
        best=min(best,sol.fun)
        if sol.fun<margin**2/100:
            C=np.zeros((n,n));C[OFF]=np.exp(sol.x)
            D=1000000;R=np.maximum(1,np.rint(D*C)).astype('int64');np.fill_diagonal(R,0)
            if verify(k,R,D):return {'status':'success','loss':sol.fun,'trials':t+1,'D':D,'C':R.tolist()}
    return {'status':'failed','loss':best,'trials':trials}

def det(M):
    M=[list(map(int,r)) for r in M];n=len(M);prev=1;sgn=1
    for i in range(n-1):
        p=next((j for j in range(i,n) if M[j][i]),None)
        if p is None:return 0
        if p!=i:M[p],M[i]=M[i],M[p];sgn=-sgn
        for j in range(i+1,n):
            for k in range(i+1,n):M[j][k]=(M[j][k]*M[i][i]-M[j][i]*M[i][k])//prev
        prev=M[i][i]
    return sgn*M[-1][-1] if n else 1

def verify(k,C,D):
    A=np.eye(6,dtype='int64')*D-C
    for s in range(1,64):
        if k>>s&1 or all(k>>(s^1<<i)&1 for i in range(6) if s>>i&1):
            idx=[i for i in range(6) if s>>i&1];d=det(A[np.ix_(idx,idx)])
            if (k>>s&1 and d<=0) or (not k>>s&1 and d>=0):return False
    return True
if __name__=='__main__':
    a=json.load(open(sys.argv[1]));trials=int(sys.argv[2]) if len(sys.argv)>2 else 8
    start=time.time()
    for i,t,k in a:
        z=fit(int(k),seed=i*2+t+1,trials=trials);z.update(idx=i,t=t,K=k);print(json.dumps(z),flush=True)
    print('elapsed',time.time()-start,file=sys.stderr)
