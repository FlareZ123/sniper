"""Finite exact certificates for periodic-strip weighted commonness.
Numerical Riccati/Cholesky steps propose witnesses only. All verdicts
are exact integer residual inequalities, using sparse int64 products
with explicit overflow bounds. Run with assertions enabled.
"""
from fractions import Fraction as Q
from functools import lru_cache
import numpy as np
import scipy.sparse as sp
import scipy.linalg as la
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
path=Path(__file__).with_name("grouped-young-certificate-agent34.py")
spec=spec_from_file_location("grouped_young",path)
mod=module_from_spec(spec);spec.loader.exec_module(mod)
ROWS,inv_pd=mod.ROWS,mod.inv_pd
PAIR={7:(78986,23806),8:(95205,21579),9:(108064,21929),10:(121284,22217),11:(134732,22535)}
def group_size(t):return t if t<=6 else 1
import argparse,sys,time

U=10**10
X=10**5

def rounded(q):return round(q*U)
@lru_cache(None)
def weights(t,d):
    if t in PAIR:
        assert d==1
        b0,b1=[Q(v,10000) for v in PAIR[t]]
        B=[[b0/2+b1,-b1],[-b1,b0/2+b1]]
    else:B0=[[Q(v,100000) for v in row] for row in ROWS[t][0]]
    if t in PAIR:pass
    elif d==t:B=B0
    else:
        rt=Q(14142135623731,10**13) # rational approximation to sqrt(2)
        z=[rt]+[Q(1)]*(t-1)+[rt]
        v=[1/rt]+[Q(1)]*(d-1)+[1/rt]
        N=[[B0[i][j]*z[i]*z[j] for j in range(d+1)] for i in range(d+1)]
        B=[[Q(rounded((N[i][j]+N[d-i][d-j])*v[i]*v[j]/2),U) for j in range(d+1)] for i in range(d+1)]
    BI=inv_pd(B);w=[Q(1,2)]+[Q(1)]*(d-1)+[Q(1,2)]
    C=[[16*w[i]*BI[i][j]*w[j] for j in range(d+1)] for i in range(d+1)]
    # Cbar >= C by entrywise rounding and a diagonal correction.
    b=np.array([[rounded(x) for x in row] for row in B],dtype=np.int64)
    c=np.array([[rounded(x)+(d+1 if i==j else 0) for j,x in enumerate(row)] for i,row in enumerate(C)],dtype=np.int64)
    assert all(Q(b[i,j].item(),U)==B[i][j] for i in range(d+1) for j in range(d+1))
    return b,c

def exact(t,M,r):
    n=t*M+r;N=n+t;S=8*U*t
    I=np.repeat(np.arange(n+1),t);J=(np.arange(n+1)[:,None]+np.arange(t)).ravel()
    A=sp.coo_matrix((np.ones(len(I),dtype=np.int64),(I,J)),shape=(n+1,N+1)).tocsr()
    mu=sp.csr_matrix((np.ones(n+1,dtype=np.int64),(np.arange(n+1),np.full(n+1,N))),shape=(n+1,N+1))
    F=2*A+mu; V=2*A-mu
    diag=np.r_[np.full(t,S,dtype=np.int64),np.full(n-t,2*S,dtype=np.int64),np.full(t,S,dtype=np.int64),np.int64((10*t-1)*M*(S//(2*t)))]
    G=group_size(t)
    maxbc=max(int(np.max(np.abs(A))) for d in range(1,G+1) for A in weights(t,d))
    # Absolute entrywise bounds even before cancellation. These also bound
    # every partial sum of each sparse integer matrix product.
    bound=2*S+(10*t-1)*M*(S//(2*t)) + t*S*(n+2*(M+1)+3) + 16*t*(G+1)**2*maxbc*((M+G-1)//G) + 4*S
    assert 4*bound<2**63
    H=sp.diags(diag,format='csr',dtype=np.int64)
    def w(k):return sp.diags(np.r_[1,np.full(k-2,2,dtype=np.int64),1],format='csr',dtype=np.int64)
    for m,c in [(M,t-r),(M+1,r)]:
        if c==0:continue
        T=A[m:]-A[:n-m+1];H+= (c*(S//2))*(T.T@w(n-m+1)@T)
        T=F[:m+1];H+=(c*(S//8))*(T.T@w(m+1)@T)
        T=V[n-m:];H+=(c*(S//8))*(T.T@w(m+1)@T)
    for lo in range(0,M,G):
        hi=min(lo+G,M);B,C=weights(t,hi-lo);B=sp.csr_matrix(B);C=sp.csr_matrix(C)
        T=F[lo:hi+1];Z=V[n-hi:n-lo+1][::-1];H-=t*(T.T@B@T+Z.T@B@Z)
        T=V[t*lo:t*hi+1:t];Z=F[n-t*hi:n-t*lo+1:t][::-1];H-=t*(T.T@C@T+Z.T@C@Z)
    if r:
        T=F[r];Z=F[M];H-=(S//2)*(T.T@Z+Z.T@T)
    H.eliminate_zeros();assert (H-H.T).nnz==0
    return H,S

def indices(t,M,r,W,K):
    rem=M-(K+2)*W;assert 0<=rem<W
    regular=[np.array([j*M+y for y in range((i+1)*W,(i+2)*W) for j in range(t)]) for i in range(K)]
    seam=np.array([j*M+y for y in list(range(W))+list(range((K+1)*W,M)) for j in range(t)]+list(range(t*M,t*M+r+t)))
    assert sorted(np.concatenate([seam]+regular))==list(range(t*M+r+t))
    return seam,regular

def blocks(t,r,rem,W,K):
    M=(K+2)*W+rem;H,S=exact(t,M,r);n=H.shape[0]-1
    h=H[:n,n].toarray().ravel();a=int(H[n,n]);P=H[:n,:n]
    seam,R=indices(t,M,r,W,K)
    def blk(i,j):return P[i,:][:,j].toarray()
    D=blk(R[1],R[1]);E=blk(R[1],R[2]);hc=h[R[1]]
    for i in range(K):
        assert np.array_equal(blk(R[i],R[i]),D) and np.array_equal(h[R[i]],hc)
        if i<K-1:assert np.array_equal(blk(R[i],R[i+1]),E)
        for j in range(i+2,K):assert not P[R[i],:][:,R[j]].nnz
        if 0<i<K-1:assert not P[R[i],:][:,seam].nnz
    return (D,E,hc,blk(seam,seam),blk(seam,R[0]),blk(seam,R[-1]),h[seam]),a,S

def dot(A,x):
    # Exact dot; use int64 only under explicit bound.
    a=int(np.max(np.abs(A)));b=int(np.max(np.abs(x)));n=A.shape[-1]
    if a*b*n<2**62:return A@x
    return np.asarray(A,dtype=object)@np.asarray(x,dtype=object)

def divround(x,d):return round(Q(int(x),d))
def roundvec(x,d):return np.array([divround(v,d) for v in x],dtype=np.int64)

def mat_aug(P,h,a):
    assert max(int(np.max(np.abs(P))),int(np.max(np.abs(h))),abs(int(a)))+len(P)+1<2**63
    H=np.zeros((len(P)+1,len(P)+1),dtype=np.int64);H[:-1,:-1]=P;H[-1,:-1]=H[:-1,-1]=h;H[-1,-1]=a
    # Rounding of mean entries <= 1/2, and all P entries exact.
    # Subtract dimension units to rigorously underbound the true matrix.
    H.flat[::len(H)+1]-=len(H)
    return H

def verify(H,S):
    n=len(H);F=H.astype(np.float64)/S;scale=np.sqrt(S);last=None
    assert np.array_equal(H,H.T)
    for delta in (.05,.02,.01,.004,.002,.001,.0004,.0002,.0001):
        try: L=la.cholesky(F-delta*np.eye(n),lower=True,check_finite=False)
        except la.LinAlgError:continue
        assert np.all(np.isfinite(L)) and np.max(np.abs(L))*scale<2**52
        V=np.rint(L*scale).astype(np.int64)
        maxv=max(sum(int(x)**2 for x in row if x) for row in V)
        assert maxv+int(np.max(np.abs(H)))<2**63
        Vsp=sp.csr_matrix(V);P=(Vsp@Vsp.T).toarray()
        R=H-P
        # bound absolute row sums before numpy summation
        assert int(np.max(np.abs(R)))*n<2**63
        margin=int(np.min(2*np.diag(R)-np.sum(np.abs(R),axis=1)))
        if margin>0:return margin
        last=margin
    raise AssertionError(('PSD certificate failed',n,last))

def solve(t,r,rem,W):
    z,a,S=blocks(t,r,rem,W,3);z1,a1,S1=blocks(t,r,rem,W,4)
    assert S==S1 and all(np.array_equal(x,y) for x,y in zip(z,z1))
    D,E,h,T,L,R,g=z;alpha=a1-a;beta=a-3*alpha;d=len(h)
    # Numerical proposal of a nearly optimal constant shift and storage.
    Df=D.astype(float)/S;Ef=E.astype(float)/S;hf=h.astype(float)/S
    def candidate(A):
        assert np.all(np.isfinite(A)) and np.max(np.abs(A))<2**52
        return np.rint(A).astype(np.int64)
    x=candidate(X*la.solve(Df+Ef+Ef.T,-hf,assume_a='pos'))
    Db=Df-.004*np.eye(d)
    def ric(A):
        P=Db.copy()
        for i in range(50):
            pn=Db-A.T@la.solve(P,A,assume_a='pos');err=np.max(abs(P-pn));P=(pn+pn.T)/2
            if err<1e-8:break
        return P
    Pf=(ric(Ef)+Db-ric(Ef.T))/2
    P=candidate(Pf*S);assert np.array_equal(P,P.T)
    Q0=D-P
    # Exact transformed mean coefficients, in units of S.
    hb=dot(D+E+E.T,x)+np.asarray(h,dtype=object)*X
    gamma_num=alpha*X*X+int(dot(x,dot(D+E+E.T,x)))+2*X*int(dot(x,h))
    gam=divround(gamma_num,X*X)
    hp=roundvec(hb,2*X)
    # pair has hbar/2 and gamma in transformed mean coordinates.
    H=np.block([[P,E],[E.T,Q0]])
    m1=verify(mat_aug(H,np.r_[hp,hp],gam),S)
    # boundary has seam and first/last regular cells, missing halves.
    zero=np.zeros_like(D);H=np.block([[T,L,R],[L.T,Q0,zero],[R.T,zero,P]])
    hs=roundvec(dot(L+R,x)+np.asarray(g,dtype=object)*X,X)
    hf=roundvec(hb-2*dot(E.T,x),2*X);hl=roundvec(hb-2*dot(E,x),2*X)
    const_num=beta*X*X+gamma_num-2*int(dot(x,dot(E,x)))
    m2=verify(mat_aug(H,np.r_[hs,hf,hl],divround(const_num,X*X)),S)
    return m1,m2

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('t',type=int);p.add_argument('--r',type=int,default=0);p.add_argument('--rem',type=int,default=0);p.add_argument('--count',type=int,default=1);a=p.parse_args();W=2*a.t*group_size(a.t)
    for rem in range(a.rem,min(W,a.rem+a.count)):
        if a.r==0 and rem%(a.t*group_size(a.t))==0:print('ALIGNED',a.t,a.r,rem,flush=True);continue
        start=time.monotonic()
        print('PASS',a.t,a.r,rem,*solve(a.t,a.r,rem,W),'sec',round(time.monotonic()-start,2),flush=True)
