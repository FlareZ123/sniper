#!/usr/bin/env python3
"""Mod-729 exclusions by Frobenius-block lifting and exact panel elimination.

All arithmetic is integral. Matrix products may use binary64 BLAS only when
the bound on every nonnegative partial dot-product is below 2**53; hence
every multiplication and addition is exact. Set INTEGER_ONLY=1 to use the
slower int64 products instead.
"""
import os
import numpy as np
from check_graded_prime_power98 import Context as Base, inverse, smith as slow_smith

def mm(A,B,mod):
    bound=A.shape[1]*(mod-1)**2
    assert bound<2**53
    assert np.all((0<=A)&(A<mod)) and np.all((0<=B)&(B<mod))
    if os.getenv("INTEGER_ONLY")=="1":
        return A@B%mod
    return (A.astype(np.float64)@B.astype(np.float64)).astype(np.int64)%mod

def panel_smith(M,p,mod,panel=48):
    M=M.copy(); counts=[]
    while mod>1:
        n=len(M); q=0; end=n
        while q<end:
            h=0; pe=min(end,q+panel)
            while q+h<pe:
                k=q+h
                nz=np.argwhere(M[k:pe,k:]%p)
                if not len(nz): break
                i,j=int(nz[0,0])+k,int(nz[0,1])+k
                if i!=k: M[[k,i]]=M[[i,k]]
                if j!=k: M[:,[k,j]]=M[:,[j,k]]
                M[k,k:]=M[k,k:]*pow(int(M[k,k]),-1,mod)%mod
                v=M[q:pe,k].copy(); v[h]=0
                M[q:pe,k:]=(M[q:pe,k:]-v[:,None]*M[k:k+1,k:])%mod
                h+=1
            if h:
                k=q+h
                M[pe:,k:]=(M[pe:,k:]-mm(M[pe:,q:k],M[q:k,k:],mod))%mod
                M[pe:,q:k]=0
            fail=pe-(q+h)
            if fail:
                M[q+h:]=M[np.r_[pe:end,q+h:pe,end:n]].copy()
                end-=fail
            q+=h
        counts.append(q)
        assert not np.any(M[q:,q:]%p)
        M=M[q:,q:]//p; mod//=p
    return counts+[len(M)]

def rankcols(A,p):
    n,c=A.shape; q=0; rows=[]; A=A.copy()%p
    for i in range(n):
        js=np.flatnonzero(A[i,q:])
        if not len(js): continue
        j=q+int(js[0]); A[:,[q,j]]=A[:,[j,q]]
        A[:,q]=A[:,q]*pow(int(A[i,q]),-1,p)%p
        A[:,q+1:]=(A[:,q+1:]-A[:,q:q+1]*A[i:i+1,q+1:])%p
        rows.append(i); q+=1
        if q==c: break
    return rows

def frob_solve(A,H,col_j,p,k,e):
    mod=p**k; n=len(A); x=np.zeros(H.shape,dtype=np.int64)
    blocks=[]
    for r in range(e):
        ii=np.arange(r,n,e); jj=np.flatnonzero(col_j%e==r)
        assert len(ii)==len(jj)
        if len(ii):
            AI=inverse(A[np.ix_(ii,jj)]%p,p,p)
            blocks.append((ii,jj,AI))
    residual=H.copy(); power=1
    for _ in range(k):
        assert not np.any(residual%power)
        R=(residual//power)%p
        for ii,jj,AI in blocks: x[jj]+=power*((AI@R[ii])%p)
        power*=p
        if power==mod: break
        residual=(H-mm(A,x,mod))%mod
    assert not np.any((H-mm(A,x,mod))%mod)
    return x

class Context(Base):
    def matrix(self,cls):
        p,mod,aw,bw,stride,e=self.p,self.mod,self.aw,self.bw,self.stride,self.e
        basis=[]
        for m in range(cls,self.maxm+1,stride):
            n=m//2+1; cols=[]; col_j=[]
            for w,P in [(aw,self.ap),(bw,self.bp)]:
                for j in range((m-w)//2+1):
                    cols.append({j+t:v%p for t,v in P.items() if v%p}); col_j.append(j)
            bs=set()
            if cols:
                cj=np.array(col_j)
                for r in range(e):
                    ii=np.arange(r,n,e); jj=np.flatnonzero(cj%e==r)
                    if not len(jj): continue
                    A=np.zeros((len(ii),len(jj)),dtype=np.int64)
                    for q,j in enumerate(jj):
                        for t,v in cols[j].items():
                            assert t%e==r; A[t//e,q]=v
                    bs.update(ii[rankcols(A,p)])
            basis.extend((m,m-2*j,j) for j in range(n) if j not in bs)
        n=len(basis); M=np.zeros((n,n),dtype=np.int64)
        for m in sorted(set(b[0] for b in basis)):
            cs=[]; cols=[]; cj=[]; d=m//2+1
            for z,(deg,I,J) in enumerate(basis):
                if deg>m: break
                for u in range((m-deg)//aw+1):
                    v,r=divmod(m-deg-aw*u,bw)
                    if r: continue
                    P=self.products[u,v]; cs.append((z,u,v))
                    cols.append({J+t:x for t,x in P.items() if x}); cj.append(J)
            assert len(cs)==d
            A=np.zeros((d,d),dtype=np.int64)
            for j,P in enumerate(cols):
                for i,x in P.items(): A[i,j]=x
            ci=[i for i,b in enumerate(basis) if b[0]==m]
            Hs=np.zeros((d,len(ci)),dtype=np.int64)
            for c,z in enumerate(ci):
                _,i,j=basis[z]
                Hs[:,c]=(self.bc[i,:i+1]@self.ps[j:j+i+1,:d])%mod
                Hs[j,c]=(Hs[j,c]-3)%mod
            CO=frob_solve(A,Hs,np.array(cj),p,self.k,e)
            for h,(z,u,v) in enumerate(cs): M[z,ci]=(M[z,ci]+CO[h])%mod
        return basis,M

def regression():
    rng=np.random.default_rng(98)
    for p,k in [(2,5),(3,4),(5,3),(7,2)]:
        for n in [1,17,48,49,100,250]:
            for j in range(3):
                A=rng.integers(0,p**k,size=(n,n),dtype=np.int64)
                if j==1: A[:,n//2:]*=p; A%=p**k
                if j==2: A[:n//2,:]*=p; A%=p**k
                assert slow_smith(A,p,p**k)==panel_smith(A,p,p**k)
    for p,k,cls in [(2,3,1),(3,3,5),(3,4,3),(5,2,9)]:
        B,M=Context(p,k).matrix(cls); B0,M0=Base(p,k).matrix(cls)
        assert B==B0 and np.array_equal(M,M0)
    print("Blocked exact arithmetic regressions passed",flush=True)

if __name__=="__main__":
    regression()
    C=Context(3,6)
    for cls in [51,55,105,109,213,217,267,271,375,379,429,433]:
        B,M=C.matrix(cls)
        assert len(B)==2916
        profile=panel_smith(M,3,729)
        assert profile==[1944,486,243,0,162,81,0],(cls,profile)
        print("PASS mod729",cls,profile,flush=True)
    remaining=[m for m in range(1,8100,4)
        if m%162 in (1,19,33,73,87,127,141,159)
        and m%100 not in (9,21,29,41,49,57,69,77,89)]
    assert len(remaining)==128
    print("128 remaining positive residues mod 8100",flush=True)
