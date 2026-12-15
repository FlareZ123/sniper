#!/usr/bin/env python3
"""Exact homogeneous-fiber Smith certificates. Default: all eight mod-512 exclusions."""
from math import gcd,lcm
import argparse,os,time
import numpy as np

def poly_power(a,n,mod):
    a=np.asarray(a,dtype=np.int64)%mod; b=np.array([1],dtype=np.int64)
    while n:
        if n&1:b=np.convolve(b,a)%mod
        n//=2
        if n:a=np.convolve(a,a)%mod
    return b

def invariants_relation(p,k):
    e=p**(k-1); A,B=(2*e,3*e) if p==2 else (2*(p+1)*e,p*(p-1)*e)
    g=gcd(A,B); L=lcm(A,B); mod=p**k
    assert A+B-3<L and (L+1)*mod*mod<2**62
    if p==2:
        assert k>=2
        Q=(poly_power([0,1,-1,0],e*(A//g),mod)-poly_power([1,-1,1],e*(B//g),mod))%mod
    else:
        D=np.zeros(p+2,dtype=np.int64);D[1]=1;D[p]=-1
        E=np.zeros(p*(p-1)+1,dtype=np.int64);E[::p-1]=1
        Q=(poly_power(D,2*e*(B//g),mod)-poly_power(E,e*(A//g),mod))%mod
    assert len(Q)==L+1 and Q[0]==mod-1 and np.array_equal(Q,Q[::-1])
    return A,B,g,L,Q

def pascal(m,mod):
    assert mod<2**15
    P=np.zeros((m+1,m+1),dtype=np.int16);P[:,0]=1
    for n in range(1,m+1):P[n,1:n+1]=(P[n-1,1:n+1].astype(np.int32)+P[n-1,:n])%mod
    return P

def literal(m,mod,P):
    d=(m+1)//2; j=np.arange(d)[None,:]; H=np.empty((d,d),dtype=np.int32)
    for first in range(0,d,256):
        i=np.arange(first,min(first+256,d))[:,None]
        block=P[j,i].astype(np.int32)+P[m-j,m-i]+P[m-j,i]
        block[np.arange(len(i)),i[:,0]]-=3
        H[first:first+len(i)]=block%mod
    return H

def mm(A,B,mod):
    assert A.shape[1]*(mod-1)**2<2**53
    assert np.all((0<=A)&(A<mod)) and np.all((0<=B)&(B<mod))
    if os.getenv('INTEGER_ONLY')=='1':return A.astype(np.int64)@B.astype(np.int64)%mod
    return (A.astype(np.float64)@B.astype(np.float64)).astype(np.int64)%mod

def fiber(p,k,cls,Q,P):
    mod=p**k; L=len(Q)-1;m=L+cls;d=(m+1)//2;r=(cls+1)//2
    H=literal(m,mod,P)
    i=np.arange(d)[:,None];j=np.arange(r)[None,:]
    def coefficient(t):return np.where((0<=t)&(t<=L),Q[np.clip(t,0,L)],0)
    R=(coefficient(i-j)+coefficient(i-cls+j))%mod
    assert not np.any(np.triu(R[:r],1)) and np.all(np.diag(R[:r])==mod-1)
    def reduce(V):
        C=np.zeros((r,V.shape[1]),dtype=np.int64)
        for i in range(r):C[i]=(R[i,:i]@C[:i]-V[i])%mod
        Z=np.empty((d-r,V.shape[1]),dtype=np.int32)
        for s in range(r,d,256):Z[s-r:s-r+256]=(V[s:s+256]-mm(R[s:s+256],C,mod))%mod
        return Z
    assert not np.any(reduce(mm(H,R,mod))),(p,k,cls,'not invariant')
    M=reduce(H[:,r:]);assert M.shape==(L//2,L//2)
    return M

def scalar_smith(M,p,mod):
    M=M.astype(np.int64);counts=[]
    while mod>1:
        n=len(M);q=0
        for j in range(n):
            if q==n:break
            js=np.flatnonzero(M[q:,j]%p)
            if not len(js):continue
            i=q+int(js[0]);M[[q,i]]=M[[i,q]];M[:,[q,j]]=M[:,[j,q]]
            v=M[q+1:,q]*pow(int(M[q,q]),-1,mod)%mod
            M[q+1:,q+1:]=(M[q+1:,q+1:]-v[:,None]*M[q:q+1,q+1:])%mod
            q+=1
        counts.append(q);assert not np.any(M[q:,q:]%p)
        M=M[q:,q:]//p;mod//=p
    return counts+[len(M)]

def panel_smith(M,p,mod,panel=64):
    M=M.copy();counts=[]
    while mod>1:
        n=len(M);q=0;end=n
        while q<end:
            h=0;pe=min(end,q+panel)
            while q+h<pe:
                k=q+h
                nz=np.argwhere(M[k:pe,k:]%p)
                if not len(nz):break
                i,j=int(nz[0,0])+k,int(nz[0,1])+k
                if i!=k:M[[k,i]]=M[[i,k]]
                if j!=k:M[:,[k,j]]=M[:,[j,k]]
                M[k,k:]=M[k,k:]*pow(int(M[k,k]),-1,mod)%mod
                v=M[q:pe,k].copy();v[h]=0
                M[q:pe,k:]=(M[q:pe,k:]-v[:,None]*M[k:k+1,k:])%mod
                h+=1
            if h:
                k=q+h
                for s in range(pe,n,256):
                    M[s:s+256,k:]=(M[s:s+256,k:]-mm(M[s:s+256,q:k],M[q:k,k:],mod))%mod
                    M[s:s+256,q:k]=0
            fail=pe-(q+h)
            if fail:
                k=q+h
                if end-pe>=fail:
                    tmp=M[k:pe].copy();M[k:pe]=M[end-fail:end];M[end-fail:end]=tmp
                else:
                    M[k:end]=np.concatenate((M[pe:end],M[k:pe]),axis=0)
                end-=fail
            q+=h
        counts.append(q);assert not np.any(M[q:,q:]%p)
        M=M[q:,q:]//p;mod//=p
    return counts+[len(M)]

C512=(25,37,89,101,153,165,217,229)
EXPECTED=[256,128,256,32,32,32,16,0,16,0]

def default():
    p,k=2,9;A,B,g,L,Q=invariants_relation(p,k)
    P=pascal(L+max(C512),p**k)
    for c in C512:
        M=fiber(p,k,c,Q,P)
        actual=scalar_smith(M,p,p**k); assert actual==EXPECTED,(c,actual)
        assert panel_smith(M,p,p**k)==EXPECTED
        print("PASS mod512",c,actual,flush=True)
    old=[m for m in range(1,40500,4) if m%162 in (1,19,33,73,87,127,141,159)
         and m%100 not in (9,21,29,41,49,57,69,77,89)
         and m%500 not in (37,97,101,137,161,197,201,237,261,297,301,337,361,397,401,461)]
    assert len(old)==512
    old=set(old)
    new=[m for m in range(1,648000,4) if m%40500 in old and m%64 not in (25,37)]
    assert len(new)==7168
    print("7168 remaining positive residues modulo 648000",flush=True)

def scan(p,k,classes):
    A,B,g,L,Q=invariants_relation(p,k)
    classes=classes or list(range(1,g,2))
    P=pascal(L+max(classes),p**k)
    for c in classes:
        assert 0<c<g and c%2==1
        t=time.monotonic();M=fiber(p,k,c,Q,P);profile=panel_smith(M,p,p**k)
        print(p,k,c,'mod',g,'dim',len(M),'profile',profile,'seconds',round(time.monotonic()-t,2),flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--scan',type=int,nargs='+',help='prime power [odd residue ...]')
    args=parser.parse_args()
    if args.scan:
        p,k,*classes=args.scan;scan(p,k,classes)
    else:default()
