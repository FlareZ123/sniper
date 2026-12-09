#!/usr/bin/env python3
"""Independent exact modular lower certificates for PSL2 projective-pair blocks.

Usage: python fourier_rank_agent26.py 3 7 11 19 23 27 31 43 47 59 67 71 79 83
Requires NumPy; all arithmetic is integer. The rank over C is at least the rank
of a cyclotomic block evaluated in a finite prime field with primitive pth root.
The analytic upper bounds are proved in review-agent26.md, not inferred from
modular ranks. A strict lower/upper gap is reported as an interval.
"""
import argparse
from itertools import product
import numpy as np


def prime(n):
    return n >= 2 and all(n%d for d in range(2, int(n**0.5)+1))


def prime_power(q):
    for p in range(2,q+1):
        if q%p==0:
            assert prime(p)
            n,k=q,0
            while n%p==0:
                n//=p;k+=1
            assert n==1
            return p,k
    raise ValueError(q)


def digits(a,p,k):
    return [(a//p**i)%p for i in range(k)]


def poly_mod(a,b,p):
    a=a[:]
    while a and a[-1]==0:a.pop()
    while len(a)>=len(b):
        s=a[-1]*pow(b[-1],-1,p)%p;j=len(a)-len(b)
        for i,x in enumerate(b):a[i+j]=(a[i+j]-s*x)%p
        while a and a[-1]==0:a.pop()
    return a


def modulus(p,k):
    # Monic polynomial; a proper monic divisor has degree at most k/2.
    for a in range(1,p**k):
        f=digits(a,p,k)+[1]
        if f[0]==0:continue
        if all(poly_mod(f,digits(b,p,d)+[1],p)
               for d in range(1,k//2+1) for b in range(p**d)):
            return f
    raise ValueError('no irreducible polynomial')


def field(q):
    p,k=prime_power(q)
    if k==1:
        a=np.arange(q,dtype=np.int64)
        A=(a[:,None]+a[None,:])%p;M=(a[:,None]*a[None,:])%p
        neg=(-a)%p
    else:
        f=modulus(p,k);ds=[digits(a,p,k) for a in range(q)]
        pw=[p**i for i in range(k)]
        A=np.empty((q,q),dtype=np.int64);M=np.empty_like(A)
        for a,b in product(range(q),repeat=2):
            x,y=ds[a],ds[b]
            A[a,b]=sum(((u+v)%p)*w for u,v,w in zip(x,y,pw))
            c=[0]*(2*k-1)
            for i,u in enumerate(x):
                for j,v in enumerate(y):c[i+j]=(c[i+j]+u*v)%p
            for i in range(2*k-2,k-1,-1):
                t=c[i]
                for j in range(k):c[i-k+j]=(c[i-k+j]-t*f[j])%p
            M[a,b]=sum(c[i]*pw[i] for i in range(k))
        neg=np.argmax(A==0,axis=1)
    inv=np.argmax(M==1,axis=1)
    assert np.all(M[np.arange(1,q),inv[1:]]==1)
    def fpow(a,n):
        out=1
        while n:
            if n&1:out=int(M[out,a])
            a=int(M[a,a]);n//=2
        return out
    tr=np.empty(q,dtype=np.int64)
    for a in range(q):
        b=0
        for i in range(k):b=int(A[b,fpow(a,p**i)])
        assert 0<=b<p
        tr[a]=b
    assert np.any(tr!=0)
    return p,k,A,M,neg,inv,tr


def make_blocks(q):
    p,k,A,M,neg,inv,tr=field(q)
    n=q+1
    squares=np.unique(M[np.arange(1,q),np.arange(1,q)])
    assert len(squares)==(q-1)//2
    # Each transvection I+s*v*(-v_2,v_1) is a conjugate of h,
    # v=(a,1) or (1,0); square s parameterizes precisely this class.
    v=np.repeat(np.arange(n),len(squares));s=np.tile(squares,n)
    u1=np.where(v==q,1,v);u2=np.where(v==q,0,1)
    x=np.arange(n)
    X=np.where(x==q,1,x)[None,:];Y=np.where(x==q,0,1)[None,:]
    u1=u1[:,None];u2=u2[:,None];s=s[:,None]
    cross=A[M[neg[u2],X],M[u1,Y]]
    def act(r):
        c=M[M[r%p,s],cross]
        top=A[X,M[u1,c]];bot=A[Y,M[u2,c]]
        assert not np.any((top==0)&(bot==0))
        return np.where(bot==0,q,M[top,inv[bot]]).astype(np.int32)
    acts={r:act(r) for r in {1,-1,2,-2}}
    pairs=[(1,-1)] if p==3 else [(1,-1),(1,2),(-2,-1)]
    aa=np.concatenate([acts[r] for r,s in pairs]);bb=np.concatenate([acts[s] for r,s in pairs])
    val=len(aa)
    assert val==(1 if p==3 else 3)*(q*q-1)//2
    # Finite-pair reps (0,d), plus (inf,0),(0,inf),(inf,inf).
    reps=[(0,d) for d in range(q)]+[(q,0),(0,q),(q,q)]
    C=np.empty((q+3,q+3,p),dtype=np.int64)
    for i,(a,b) in enumerate(reps):
        y,z=aa[:,a],bb[:,b]
        yf,zf=y!=q,z!=q
        yy=np.where(yf,y,0);zz=np.where(zf,z,0)
        j=np.where(yf&zf,A[zz,neg[yy]],np.where(yf,q+1,np.where(zf,q,q+2)))
        t=np.where(yf,yy,zz)
        C[i]=np.bincount(j*p+tr[t],minlength=(q+3)*p).reshape(q+3,p)
        assert C[i].sum()==val
    # Trivial frequency and nontrivial trace frequency blocks; the
    # (inf,inf) orbit has no coefficient in the nontrivial sector.
    assert np.all(C[-1,:-1,:]==C[-1,:-1,:1])
    return p,C


def mod_rank(A,P):
    A=A.copy()%P;m,n=A.shape;k=0
    for j in range(n):
        sel=np.flatnonzero(A[k:,j])
        if not len(sel):continue
        i=k+int(sel[0]);A[[k,i]]=A[[i,k]]
        A[k,j:]=(A[k,j:]*pow(int(A[k,j]),-1,P))%P
        if k+1<m:
            A[k+1:,j:]=(A[k+1:,j:]-A[k+1:,j,None]*A[k,j:])%P
        k+=1
        if k==m:break
    return k


def moduli(p,count=2):
    # P<1e6 in intended range; matrix product bounds fit int64.
    k=max(1,10000//p)
    found=0
    while found<count:
        P=k*p+1;k+=1
        if not prime(P):continue
        for g in range(2,P):
            z=pow(g,(P-1)//p,P)
            if z!=1:
                assert pow(z,p,P)==1
                yield P,z
                found+=1;break


def diagnose(q,count=2):
    assert q%4==3
    p,C=make_blocks(q)
    T=C.sum(axis=2)
    lower=[0,0,0,0]
    evidence=[]
    for P,z in moduli(p,count):
        A=T%P
        r0=mod_rank(A,P);r02=mod_rank(A@A%P,P)
        r1=r12=0
        for w in [z,pow(z,-1,P)]:
            phase=np.array([pow(w,i,P) for i in range(p)],dtype=np.int64)
            B=(C[:-1,:-1,:]@phase)%P
            r1=max(r1,mod_rank(B,P));r12=max(r12,mod_rank(B@B%P,P))
        evidence.append((P,z,r0,r02,r1,r12))
        lower=[max(a,b) for a,b in zip(lower,[r0,r02,r1,r12])]
    r0,r02,r1,r12=lower
    assert r0<=q-1 and r1<=q-1 and r02<=q-2 and r12<=q-2
    low1=r0+(q-1)*r1;low2=r02+(q-1)*r12
    print(f'q={q}: per-mode lower {tuple(lower)}, rank [{low1},{q*(q-1)}], rank^2 [{low2},{q*(q-2)}], modular data {evidence}',flush=True)
    return p,C,evidence

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('q',nargs='*',type=int);parser.add_argument('--moduli',type=int,default=2)
    args=parser.parse_args()
    for q in args.q or [3,7,11,19,23,27,31,43,47,59,67,71,79,83]:diagnose(q,args.moduli)
