#!/usr/bin/env python3
"""Dyadic strengthening of the rank-seven three-saturated cover.

Uses the companion rational-completion verifier's exact incidence generator.
Two signed rational solutions are reconstructed by modular inverse + p-adic
lifting and checked against ALL 3544 integer equations. Coprime denominators
certify a signed integral solution. The exact strictly positive rational
center, plus density of dyadics in the integer-spanned real kernel, gives a
positive dyadic completion (with no assertion of denominator 256).
"""
from math import gcd,lcm,isqrt
from time import time
import hashlib
import numpy as np
from scipy.linalg import qr,lu_factor
from scipy.sparse import csr_matrix
from binary_odd_rank7_three_saturated_agent30 import geometry,generate,relations,propose,inverse_certificate

P=1048573


def mm(A,B):
    # Products of nonnegative residues are exact binary64 integer products
    # under the asserted bound. The modular inverse is also checked exactly.
    assert A.shape[1]==B.shape[0]
    assert int(abs(A).max())*int(abs(B).max())*A.shape[1]<2**53
    return (A.astype(float)@B.astype(float)).astype(np.int64)%P


def invsmall(A):
    n=len(A);a=np.column_stack([A.copy(),np.eye(n,dtype=np.int64)])%P
    for i in range(n):
        p=next((j for j in range(i,n) if a[j,i]),-1)
        if p<0:raise ValueError('singular small block')
        if p!=i:a[[i,p]]=a[[p,i]]
        a[i]=a[i]*pow(int(a[i,i]),-1,P)%P
        c=a[:,i].copy();c[i]=0
        a=(a-c[:,None]*a[i][None,:])%P
    assert np.array_equal(a[:,:n],np.eye(n,dtype=np.int64))
    return a[:,n:]


def invmod(A):
    n=len(A)
    if n<=32:return invsmall(A)
    k=n//2;a=A[:k,:k];b=A[:k,k:];c=A[k:,:k];d=A[k:,k:]
    u=invmod(a);ub=mm(u,b);cu=mm(c,u);s=(d-mm(c,ub))%P
    v=invmod(s);f=mm(ub,v);g=mm(v,cu)
    return np.block([[(u+mm(f,cu))%P,(-f)%P],[(-g)%P,v]])


def reconstruct(x,mod):
    bound=isqrt(mod//2);r0,r1=mod,x;t0,t1=0,1
    while r1>bound:
        q,r2=divmod(r0,r1);r0,r1=r1,r2;t0,t1=t1,t0-q*t1
    if t1==0 or abs(t1)>bound or gcd(r1,t1)!=1:return None
    a,d=r1,t1
    if d<0:a=-a;d=-d
    if (a-x*d)%mod:return None
    return a,d


def exact_product(B,nums,den,b):
    # Python bigint arithmetic, including the final full incidence check.
    B=B.tocsr()
    return all(sum(int(B.data[j])*nums[int(B.indices[j])]
                   for j in range(B.indptr[i],B.indptr[i+1]))==den*int(b[i])
               for i in range(B.shape[0]))


def signed_solution(A,b,I,seed):
    r=len(I);n=A.shape[1];rng=np.random.default_rng(seed);Ar=A[I].tocsc();br=b[I]
    assert r*(P-1)**2<2**53
    # Numerical basis selection is merely a proposal. Rational reconstruction
    # and direct integer identities are the only acceptance criteria.
    sample=rng.choice(n,size=min(n,r+1500),replace=False)
    mat=Ar[:,sample].toarray().astype(float)
    mat*=rng.uniform(.7,1.3,size=len(sample))[None,:]
    _,piv=qr(mat,mode='r',pivoting=True,overwrite_a=True);ids=sample[piv[:r]]
    B=Ar[:,ids].toarray();_,piv=lu_factor(B.astype(float),overwrite_a=True)
    perm=np.arange(r)
    for i,j in enumerate(piv):perm[i],perm[j]=perm[j],perm[i]
    B=Ar[:,ids][perm].tocsc();bb=br[perm]
    M=invmod(B.toarray()%P)
    assert np.array_equal(mm(B.toarray(),M),np.eye(r,dtype=np.int64))
    Mf=M.astype(float);BC=B.tocsr();del M
    assert int(np.max(np.asarray(BC.sum(axis=1))))*P<2**63
    def attempt(z,mod):
        dd=1
        for j in rng.choice(r,size=min(12,r),replace=False):
            v=reconstruct(z[j]%mod,mod)
            if v is None:continue
            dd=lcm(dd,v[1])
            if dd.bit_length()>mod.bit_length()//2+2:return None
            nums=[(x*dd)%mod for x in z]
            nums=[v-mod if v>mod//2 else v for v in nums]
            if exact_product(BC,nums,dd,bb):
                g=gcd(dd,*nums);return [v//g for v in nums],dd//g
        return None
    z=[0]*r;mod=1;res=bb.copy()
    for it in range(1,1101):
        rr=res%P;y=(Mf@rr.astype(float)).astype(np.int64)%P
        y[y>P//2]-=P
        t=res-BC@y;assert np.all(t%P==0);res=t//P
        z=[u+mod*int(v) for u,v in zip(z,y)];mod*=P
        if it%50==0:
            out=attempt(z,mod)
            if out:
                nums,den=out
                assert den>0 and exact_product(A[:,ids],nums,den,b)
                print(f'seed {seed}: {it} lifts, denominator {den.bit_length()} bits, all {A.shape[0]} rows exact',flush=True)
                return den
    raise AssertionError('no exact signed solution reconstructed')


def main():
    t=time();spaces,op,b=geometry();A=generate(op,b)
    # Same exact support for the positive-center and signed-solution proofs.
    h=hashlib.sha256()
    for a in (A.indptr,A.indices,A.data,b):h.update(a.astype('<i8').tobytes())
    assert h.hexdigest()=='09008243e05e253de06c6187f6205606b568d179def257492831ef8629405a9a'
    w=propose(A,b);L=relations(spaces,op,b,A)
    inverse_certificate((csr_matrix(L)@csr_matrix(L).T).toarray())
    r=A.shape[0]-len(L);assert r==2933
    G=(A@A.T).toarray();_,piv=qr(G.astype(float),mode='r',pivoting=True,overwrite_a=True)
    I=piv[:r];d,e,norm=inverse_certificate(G[np.ix_(I,I)])
    scale=1<<46;assert int(np.max(np.asarray(A.sum(axis=1))))*int(abs(w).max())<2**63
    res=b*scale-A@w;up=127*norm*int(abs(res[I]).max());lo=d-e
    assert up<lo*int(w.min()) and up<lo*(scale-int(w.max()))
    print('Exact strictly positive rational center on the same support',flush=True)
    g=0
    for seed in range(711,717):
        try:den=signed_solution(A,b,I,seed)
        except (ValueError,AssertionError) as err:
            print('basis rejected',seed,str(err),flush=True);continue
        g=gcd(g,den)
        if g>0 and g&(g-1)==0:break
    assert g>0 and g&(g-1)==0
    print(f'PASS: signed denominator gcd {g}; exact dyadic three-saturated completion; {time()-t:.1f}s',flush=True)


if __name__=='__main__':main()
