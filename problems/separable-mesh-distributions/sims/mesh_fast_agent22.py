#!/usr/bin/env python3
"""Dyadic online chirp-convolution DP; exact residues modulo 998244353.
Integer distributions use enough suitable NTT primes and CRT.
The baseline sparse checker below is independent of the block schedule.
"""
import argparse
from collections import Counter
from functools import lru_cache
import numpy as np

P=998244353
ROOT=3
PRIMES=[(998244353,3),(1004535809,3),(469762049,3),(167772161,3),(754974721,11),(1224736769,3),(2013265921,31)]

def power2(n): return 1 << (n-1).bit_length()

def set_prime(p,root):
    global P,ROOT
    P,ROOT=p,root;twiddles.cache_clear()

def sep_counts(N):
    S=[0]*(N+1);G=[0]*(N+1);S[1]=1
    for n in range(2,N+1):
        G[n]=sum(S[i]*(1 if n-i==1 else G[n-i]) for i in range(1,n))
        S[n]=2*G[n]
    return S

@lru_cache(None)
def revperm(n):
    bits=(n-1).bit_length()
    return np.array([int(f'{i:0{bits}b}'[::-1],2) if bits else 0 for i in range(n)])

@lru_cache(None)
def twiddles(n,inverse):
    w=pow(ROOT,(P-1)//n,P)
    if inverse: w=pow(w,P-2,P)
    return np.array([pow(w,i,P) for i in range(n//2)],dtype=np.int64)

def ntt(a,axis,inverse=False):
    """Last-axis radix-2 transform; inverse normalized. Always returns a copy."""
    a=np.moveaxis(a,axis,-1); n=a.shape[-1]
    assert n&(n-1)==0 and (P-1)%n==0
    b=np.ascontiguousarray(a[...,revperm(n)])
    s=2
    while s<=n:
        t=b.reshape(*b.shape[:-1],n//s,s)
        x=t[...,:s//2].copy()
        y=(t[...,s//2:]*twiddles(s,inverse))%P
        t[...,:s//2]=(x+y)%P
        t[...,s//2:]=(x-y)%P
        s*=2
    if inverse: b=b*pow(n,P-2,P)%P
    return np.moveaxis(b,-1,axis)


def flags(R,theta,e):
    A=sum(((R>>(3*i+j+theta))&1)<<(2*i+j) for i in range(2) for j in range(2))
    B=sum(((R>>(3*(i+1)+j+1-theta))&1)<<(2*i+j) for i in range(2) for j in range(2))
    keep=lambda m,s: 1-((m>>s)&1)
    return (keep(A,3-e),keep(A,e),keep(B,3-e),keep(B,e),keep(R,8-2*e),keep(R,2*e),int(e==theta))

class ChirpProduct:
    def __init__(self,N,batch_cells=300_000):
        self.N=N; self.U=power2(N+1); self.K=power2(N*(N-1)//2+1)
        self.shape=(self.U,self.U,self.K);self.batch_cells=batch_cells
        self.rootsU=np.array([pow(ROOT,(P-1)//self.U*i,P) for i in range(self.U)],dtype=np.int64)
        self.rootsK=np.array([pow(ROOT,(P-1)//self.K*i,P) for i in range(self.K)],dtype=np.int64)
        self.upowers=np.array([[pow(int(q),u,P) for u in range(N+1)] for q in self.rootsU],dtype=np.int64)
        self.chirp=np.array([[pow(int(t),s*(s-1)//2,P) for s in range(2*N+1)] for t in self.rootsK],dtype=np.int64)
        self.ichirp=np.array([[pow(int(t),-(s*(s-1)//2),P) for s in range(N+1)] for t in self.rootsK],dtype=np.int64)

    def product(self,L,H,f):
        """Full coefficient arrays for two same-length x-blocks. Exponents outside
        N are allowed to alias on U,V,K grids only for discarded x-coefficients.
        For kept x-degrees n<=N the true degrees are < grid lengths.
        """
        al,ar,bl,br,cl,cr,delta=f
        k=len(L); assert len(H)==k
        if not delta:
            # Plain bilinear product after projecting each variable to itself or 1.
            LE=ntt(ntt(ntt(L,1),2),3);HE=ntt(ntt(ntt(H,1),2),3)
            if not al:LE=LE[:,0:1,:,:]
            if not bl:LE=LE[:,:,0:1,:]
            if not cl:LE=LE[:,:,:,0:1]
            if not ar:HE=HE[:,0:1,:,:]
            if not br:HE=HE[:,:,0:1,:]
            if not cr:HE=HE[:,:,:,0:1]
            a=power2(2*k-1)
            x=np.zeros((a,*self.shape),dtype=np.int64);y=np.zeros_like(x)
            x[:k]=LE;y[:k]=HE
            z=ntt(ntt(x,0)*ntt(y,0)%P,0,True)[:2*k-1]
            return ntt(ntt(ntt(z,1,True),2,True),3,True)
        # Input shape x,u_stat,v_stat,t_stat. Fix U_L and V_H respectively.
        LE=ntt(ntt(L,2),3); HE=ntt(ntt(H,1),3)
        # Evaluation arrays use shape (p,q,t,x). Process each grid in batches
        # so temporary (p,q,t,x,u) vectors never require full O(N^6) space.
        a=power2(2*k-1); b=power2(2*self.N+1); U=self.U; K=self.K; N=self.N
        out=np.zeros((U*U*K,2*k-1),dtype=np.int64)
        step=max(1,self.batch_cells//(a*b))
        for start in range(0,U*U*K,step):
            idx=np.arange(start,min(start+step,U*U*K))
            t=idx%K; q=idx//K%U;p=idx//(K*U)
            # NumPy advanced indexes move batch to front; transpose to (batch,x,stat).
            ll=LE[:,:,q if bl else np.zeros_like(q),t if cl else np.zeros_like(t)].transpose(2,0,1)[...,:N+1]
            hh=HE[:,p if ar else np.zeros_like(p),:,t if cr else np.zeros_like(t)]
            # This indexing has separated advanced axes, hence (batch,x,stat).
            hh=hh[...,:N+1]
            if al: ll=ll*self.upowers[p,None,:]%P
            if br: hh=hh*self.upowers[q,None,:]%P
            if delta:
                ll=ll*self.ichirp[t,None,:]%P
                hh=hh*self.ichirp[t,None,:]%P
            x=np.zeros((len(idx),a,b),dtype=np.int64);y=np.zeros_like(x)
            x[:,:k,:N+1]=ll;y[:,:k,:N+1]=hh
            x=ntt(ntt(x,1),2);y=ntt(ntt(y,1),2)
            z=ntt(ntt(x*y%P,2,True),1,True)[:,:2*k-1,:2*N+1]
            if delta:z=z*self.chirp[t,None,:]%P
            # Fall back to Python integer sum if the int64 bound is exceeded.
            out[idx]=z.sum(axis=2,dtype=np.int64)%P if (2*N+1)*P<=np.iinfo(np.int64).max else np.add.reduce(z.astype(object),axis=2)%P
        out=out.reshape(U,U,K,2*k-1).transpose(3,0,1,2)
        return ntt(ntt(ntt(out,1,True),2,True),3,True)


def fast(N,R,theta,product=None):
    cp=product or ChirpProduct(N); shape=cp.shape
    root=np.zeros((2,N+1,*shape),dtype=np.int64)
    total=np.zeros((N+1,*shape),dtype=np.int64);total[1,1,1,0]=1
    f=[flags(R,theta,e) for e in range(2)]
    for n in range(1,N+1):
        if n>1: total[n]=(root[0,n]+root[1,n])%P
        # Each completed dyadic block [bk,(b+1)k-1] triggers its products
        # with the base block [k,2k-1]. Only process if outputs <=N possible.
        k=1
        while (n+1)%k==0 and 2*k<=n+1 and n+1<=N:
            b=(n+1)//k-1
            for e in range(2):
                # Last-cut grammar: S_e = S op_e ({1} union S_(1-e)).
                J=root[1-e,k:2*k].copy()
                if k==1:J[0,1,1,0]=1
                lateJ=root[1-e,b*k:(b+1)*k].copy()
                if b*k==1:lateJ[0,1,1,0]=1
                z=cp.product(total[k:2*k],lateJ,f[e])
                if b>1:z=(z+cp.product(total[b*k:(b+1)*k],J,f[e]))%P
                count=min(len(z),N-n)
                root[e,n+1:n+1+count]=(root[e,n+1:n+1+count]+z[:count])%P
            k*=2
    return total


def baseline(N,R,theta):
    S=[Counter() for _ in range(N+1)];G=[[Counter() for _ in range(N+1)] for _ in range(2)]
    S[1][1,1,0]=1
    for n in range(2,N+1):
        for e in range(2):
            al,ar,bl,br,cl,cr,d=flags(R,theta,e)
            for i in range(1,n):
                H=S[n-i] if n-i==1 else G[1-e][n-i]
                for (u,v,k),a in S[i].items():
                    for (r,s,l),b in H.items():
                        G[e][n][al*u+ar*r,bl*v+br*s,cl*k+cr*l+d*u*s]+=a*b
        S[n]=G[0][n]+G[1][n]
    return S


def exact_histograms(N,R,theta,primes=PRIMES):
    """Integer histograms, using enough suitable NTT primes and CRT."""
    bound=sep_counts(N);M=1;rows=[[0]*(n*(n-1)//2+1) for n in range(N+1)]
    min_order=max(power2(N+1),power2(N*(N-1)//2+1),power2(2*N+1))
    for p,r in primes:
        if (p-1)%min_order:continue
        set_prime(p,r)
        z=fast(N,R,theta)
        inv=pow(M,-1,p)
        for n in range(1,N+1):
            residues=z[n].sum(axis=(0,1),dtype=np.int64)%p
            for j in range(len(rows[n])):
                rows[n][j]+=M*((int(residues[j])-rows[n][j])%p*inv%p)
        M*=p
        if M>max(bound):
            assert all(sum(rows[n])==bound[n] for n in range(1,N+1))
            return rows
    raise ValueError('not enough suitable NTT primes for the exact count bound')

def check(N):
    cp=ChirpProduct(N)
    cases=[(0,0),(0,1),(16,0),(16,1),(4,0),(64,1),(1,0),(256,1),(511,0),(170,1),(10,0),(129,0)]
    for R,theta in cases:
        a=fast(N,R,theta,cp); b=baseline(N,R,theta)
        for n in range(1,N+1):
            got={tuple(map(int,k)):int(a[n][tuple(k)]) for k in np.argwhere(a[n])}
            assert got=={k:v%P for k,v in b[n].items() if v%P},(N,R,theta,n,got,b[n])
        print('PASS',N,R,theta,flush=True)
    # Exercise multiple-prime reconstruction using two tiny NTT primes.
    if N<=7:
        rows=exact_histograms(N,0,0,[(257,3),(769,11),(998244353,3)])
        b=baseline(N,0,0)
        for n in range(1,N+1):
            hist=Counter()
            for (_,_,k),v in b[n].items():hist[k]+=v
            assert rows[n]==[hist[k] for k in range(len(rows[n]))]
        print('PASS exact CRT',N,flush=True)
        set_prime(998244353,3)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('-n',type=int,default=5);p.add_argument('--check',action='store_true');p.add_argument('--mask',type=int,default=0);p.add_argument('--descending',action='store_true');a=p.parse_args()
    if a.check:check(a.n)
    else:
        for n,h in enumerate(exact_histograms(a.n,a.mask,int(a.descending))):
            if n:print(n,h)
