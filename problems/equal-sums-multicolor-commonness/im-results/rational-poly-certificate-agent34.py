"""Exact certificates for ratio 11/2, all M>=176.
Python 3 + NumPy + SciPy; assertions must remain enabled.
Numerical proposals only; every PSD verdict uses integer residuals.
"""
from fractions import Fraction as Q
from math import ceil,lcm
import numpy as np
import scipy.sparse as sp
import scipy.linalg as la
from scipy.sparse.linalg import splu
import argparse,time
U=10**9;X=10**5;LIMIT=2**63-1

def maxabs(A):
    a=A.data if sp.issparse(A) else np.asarray(A)
    if not a.size:return 0
    return max(abs(int(np.min(a))),abs(int(np.max(a))))

def mul(A,B):
    a=maxabs(A);b=maxabs(B);n=A.shape[1]
    if a*b*n>=LIMIT:
        assert a*n<LIMIT and b*n<LIMIT
        ar=int(np.max(np.asarray(abs(A).sum(axis=1)))) if sp.issparse(A) else int(np.max(np.sum(abs(A),axis=1)))
        bc=int(np.max(np.asarray(abs(B).sum(axis=0)))) if sp.issparse(B) else int(np.max(np.sum(abs(B),axis=0)))
        assert min(ar*b,a*bc)<LIMIT,(ar,b,a,bc)
    return A@B

def scale(A,s):
    assert abs(s)*maxabs(A)<LIMIT
    return A*s

def add(A,B):
    assert maxabs(A)+maxabs(B)<LIMIT
    return A+B

def polynomial(b0,b1,d):
    bb=b0+4*b1;T=[1-b0/bb,-b1/bb];A=[Q(1)];C=[Q(0)]*(d+1)
    for j in range(d):
        for i,v in enumerate(A):C[i]+=16/bb*v
        A=[sum(A[k]*T[i-k] for k in range(len(A)) if 0<=i-k<2) for i in range(len(A)+1)]
    for i,v in enumerate(A):C[i]+=16/b0*v
    return [ceil(U*v) for v in C]

def weights(M,b0,b1,d):
    w=np.r_[1,np.full(M-1,2,dtype=np.int64),1];W=sp.diags(w,format='csr',dtype=np.int64);N=M+1;I=sp.eye(N,format='csr',dtype=np.int64)
    L=sp.diags([-np.ones(N-1,dtype=np.int64),np.full(N,2,dtype=np.int64),-np.ones(N-1,dtype=np.int64)],[-1,0,1],format='lil',dtype=np.int64);L[0,1]=-2;L[-1,-2]=-2;L=L.tocsr()
    assert (mul(W,L)-mul(W,L).T).nnz==0
    p0=b0*U;p1=b1*U;assert p0.denominator==p1.denominator==1 and b0>0 and b1>=0
    B=add(scale(I,int(p0)),scale(L,int(p1)))
    C=sp.csr_matrix((N,N),dtype=np.int64);A=I
    for c in polynomial(b0,b1,d):C=add(C,scale(A,c));A=mul(A,L)
    B=mul(W,B);C=mul(W,C);assert (B-B.T).nnz==(C-C.T).nnz==0
    return B,C

def exact(a,b,M,r,b0,b1,degree,sigma):
    n=b*M+r;Np=n+b;Nr=n+a;N=Np+Nr+a;S=16*U*b
    def pref(d,offset):
        I=np.repeat(np.arange(n+1),d);J=(np.arange(n+1)[:,None]+np.arange(d)).ravel()+offset
        return sp.coo_matrix((np.ones(len(I),dtype=np.int64),(I,J)),shape=(n+1,N)).tocsr()
    P=pref(b,0);V=pref(a,Np);R=sp.coo_matrix((np.ones(Nr,dtype=np.int64),(np.arange(Nr),Np+np.arange(Nr))),shape=(Nr,N)).tocsr()
    mu=sp.coo_matrix((np.ones((n+1)*a,dtype=np.int64),(np.repeat(np.arange(n+1),a),np.tile(Np+Nr+np.arange(a),n+1))),shape=(n+1,N)).tocsr()
    theta=sp.coo_matrix((np.ones(Nr,dtype=np.int64),(np.arange(Nr),Np+Nr+np.arange(Nr)%a)),shape=(Nr,N)).tocsr()
    F=2*V+mu;Fm=2*V-mu;S0=2*P-mu;Sp=2*P+mu
    assert 2*a*S<LIMIT
    H=sp.diags(np.r_[np.full(b,a*S,dtype=np.int64),np.full(n-b,2*a*S,dtype=np.int64),np.full(b,a*S,dtype=np.int64),np.zeros(Nr+a,dtype=np.int64)],format='csr',dtype=np.int64)
    z=sp.csr_matrix((np.ones(a,dtype=np.int64),(np.zeros(a,dtype=int),Np+Nr+np.arange(a))),shape=(1,N));H=add(H,scale(mul(z.T,z),(10*b-a)*M*(S//(2*b))))
    def w(k):return sp.diags(np.r_[np.ones(a,dtype=np.int64),np.full(k-2*a,2,dtype=np.int64),np.ones(a,dtype=np.int64)],format='csr',dtype=np.int64)
    def gram(T,W=None):return mul(T.T,mul(W,T) if W is not None else T)
    for m,c in [(M,b-r),(M+1,r)]:
        if c==0:continue
        off=a*m;T=R[off:]-R[:-off];H=add(H,scale(gram(T,w(Nr-off)),c*(S//2)))
        T=(2*R+theta)[:off+a];H=add(H,scale(gram(T,w(off+a)),c*(S//8)))
        T=(2*R-theta)[n-off:];H=add(H,scale(gram(T,w(off+a)),c*(S//8)))
    H=add(H,scale(gram(P-V),sigma*S))
    for T in ((2*R+theta)[:a],(2*R-theta)[-a:],Sp[:1],S0[-1:]):H=add(H,scale(gram(T),sigma*(S//4)))
    if r:
        T=F[r];Z=F[a*M];H=add(H,scale(add(mul(T.T,Z),mul(Z.T,T)),-S//2))
    B,C=weights(M,b0,b1,degree)
    Tq=F[:a*M+1:a];Zq=Fm[n-a*M:][::a][::-1];Ts=S0[:b*M+1:b];Zs=Sp[n-b*M:][::b][::-1]
    for T,W in ((Tq,B),(Zq,B),(Ts,C),(Zs,C)):H=add(H,scale(gram(T,W),-b))
    H.eliminate_zeros();assert maxabs(H)<LIMIT//8;assert (H-H.T).nnz==0
    return H,S

def indices(a,b,M,r,W,K):
    rem=M-(K+2)*W;n=b*M+r;Np=n+b;Nr=n+a
    def cols(ys):return [v for y in ys for j in range(b) for v in (j*M+y,Np+j*M+y)]
    regular=[np.array(cols(range((i+1)*W,(i+2)*W))) for i in range(K)]
    seam=np.array(cols(list(range(W))+list(range((K+1)*W,M)))+list(range(b*M,Np))+list(range(Np+b*M,Np+Nr)))
    assert sorted(np.concatenate([seam]+regular))==list(range(Np+Nr))
    return seam,regular

def blocks(a,b,r,rem,W,K,b0,b1,deg,sigma):
    M=(K+2)*W+rem;H,S=exact(a,b,M,r,b0,b1,deg,sigma);n=H.shape[0]-a
    h=H[:n,n:].toarray();A=H[n:,n:].toarray();P=H[:n,:n]
    seam,R=indices(a,b,M,r,W,K)
    def blk(i,j):return P[i,:][:,j].toarray()
    D=blk(R[1],R[1]);E=blk(R[1],R[2]);hc=h[R[1]]
    for i in range(K):
        assert np.array_equal(blk(R[i],R[i]),D) and np.array_equal(h[R[i]],hc)
        if i<K-1:assert np.array_equal(blk(R[i],R[i+1]),E)
        for j in range(i+2,K):assert not P[R[i],:][:,R[j]].nnz
        if 0<i<K-1:assert not P[R[i],:][:,seam].nnz
    return (D,E,hc,blk(seam,seam),blk(seam,R[0]),blk(seam,R[-1]),h[seam]),A,S

def dot(A,B):
    if maxabs(A)*maxabs(B)*A.shape[-1]<LIMIT:return A@B
    return np.asarray(A,dtype=object)@np.asarray(B,dtype=object)

def roundarr(x,d):
    vals=[round(Q(int(v),d)) for v in x.flat];assert max(map(abs,vals))<LIMIT
    return np.array(vals,dtype=np.int64).reshape(x.shape)

def aug(P,h,A):
    H=np.block([[P,h],[h.T,A]]);assert maxabs(H)+len(H)<LIMIT;assert np.array_equal(H,H.T)
    H.flat[::len(H)+1]-=len(H)
    return H

def verify(H,S):
    n=len(H);k=256;assert maxabs(H)*k<LIMIT;G=sp.csc_matrix(H*k);F=G.astype(np.float64)/(S*k);scale0=np.sqrt(S*k);last=None
    assert np.array_equal(H,H.T)
    for delta in (.05,.02,.01,.004,.002,.001,.0004,.0002,.0001,.00004):
        try:
            LU=splu(F-delta*sp.eye(n,format='csc'),permc_spec='MMD_AT_PLUS_A',diag_pivot_thresh=0,options={'SymmetricMode':True,'Equil':False})
            if not np.array_equal(LU.perm_r,LU.perm_c):continue
            d=LU.U.diagonal()
            if np.min(d)<=0:continue
            A=LU.L@sp.diags(np.sqrt(d)*scale0,format='csc')
            p=np.argsort(LU.perm_r);G2=G[p,:][:,p].tocsr()
            assert np.all(np.isfinite(A.data)) and max(abs(A.data))<2**52
            V=A.tocsr();V.data=np.rint(V.data).astype(np.int64);V=V.astype(np.int64);V.eliminate_zeros()
            maxv=max(sum(int(x)**2 for x in V.data[V.indptr[i]:V.indptr[i+1]]) for i in range(n))
            assert maxv+maxabs(G2)<LIMIT
            R=G2-V@V.T;R.eliminate_zeros()
            assert maxabs(R)*n<LIMIT//2
            margin=int(np.min(2*R.diagonal()-np.asarray(abs(R).sum(axis=1)).ravel()))
            if margin>0:return margin
            last=margin
        except RuntimeError:continue
    raise AssertionError(('PSD certificate failed',n,last))

def solve(a,b,r,rem,b0,b1,deg,sigma=100,delta=.002):
    W=lcm(a,b)
    while W<=deg*b+b-1:W+=lcm(a,b)
    assert 0<=rem<W
    z,A,S=blocks(a,b,r,rem,W,3,b0,b1,deg,sigma);z1,A1,S1=blocks(a,b,r,rem,W,4,b0,b1,deg,sigma)
    assert S==S1 and all(np.array_equal(x,y) for x,y in zip(z,z1))
    D,E,h,T,L,R,g=z;alpha=A1-A;beta=A-3*alpha;d=len(h)
    Df=D.astype(float)/S;Ef=E.astype(float)/S;hf=h.astype(float)/S
    def candidate(A):
        assert np.all(np.isfinite(A)) and np.max(np.abs(A))<2**52
        return np.rint(A).astype(np.int64)
    V=candidate(X*la.solve(Df+Ef+Ef.T,-hf,assume_a='pos'));Db=Df-2*delta*np.eye(d)
    def ric(A):
        P=Db.copy();ix=np.flatnonzero(np.any(A!=0,axis=0));Y=A[:,ix]
        for i in range(50):
            pn=Db.copy();pn[np.ix_(ix,ix)]-=Y.T@la.solve(P,Y,assume_a='pos');err=np.max(abs(P-pn));P=(pn+pn.T)/2
            if err<1e-8:break
        return P
    Pf=(ric(Ef)+Db-ric(Ef.T))/2
    J=candidate(Pf*S);assert np.array_equal(J,J.T);Jc=add(D,-J)
    # Use arbitrary-precision integers for the rounded mean data, avoiding
    # overflow even if the parameters are changed.
    V0=V.astype(object);DE=(D+E+E.T).astype(object)
    hb=dot(DE,V0)+h.astype(object)*X
    Gnum=alpha.astype(object)*X*X+dot(V0.T,dot(DE,V0))+X*(dot(V0.T,h)+dot(h.T,V0))
    G=roundarr(Gnum,X*X);hp=roundarr(hb,2*X)
    m1=verify(aug(np.block([[J,E],[E.T,Jc]]),np.vstack([hp,hp]),G),S)
    Z=np.zeros_like(D);hs=roundarr(dot((L+R).astype(object),V0)+g.astype(object)*X,X)
    hf=roundarr(hb-2*dot(E.T,V0),2*X);hl=roundarr(hb-2*dot(E,V0),2*X)
    const=roundarr(beta.astype(object)*X*X+Gnum-dot(V0.T,dot(E+E.T,V0)),X*X)
    m2=verify(aug(np.block([[T,L,R],[L.T,Jc,Z],[R.T,Z,J]]),np.vstack([hs,hf,hl]),const),S)
    return W,m1,m2

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--r',type=int);args=p.parse_args()
    count=0
    for r in range(11) if args.r is None else [args.r]:
        for e in range(22):
            if r==0 and e in (0,11):
                cases=[(e,3,Q('5.083'),Q('3.239'),.006),(e+22,3,Q('5.083'),Q('3.239'),.006)]
            else:cases=[(e,1,Q('5.92'),Q('2.38'),.002)]
            for e0,deg,b0,b1,delta in cases:
                W,m1,m2=solve(2,11,r,e0,b0,b1,deg,100,delta)
                assert W==(22 if deg==1 else 44)
                print('PASS',r,e0,deg,W,m1,m2,flush=True);count+=1
    if args.r is None:assert count==244
