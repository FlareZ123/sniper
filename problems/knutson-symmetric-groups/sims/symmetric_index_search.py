"""Exact symmetric-group Knutson-type tests via Murnaghan--Nakayama and modular lattice image membership.
The row lattice of the integer character table restricted to S contains z_mu e_mu
for each mu in S, by column orthogonality; hence the cokernel is killed by n!.
"""
from functools import lru_cache
from math import factorial, prod
from collections import Counter
import numpy as np
import sys, time

@lru_cache(None)
def partitions(n, top=None):
    if n==0: return ((),)
    if top is None or top>n: top=n
    return tuple((j,)+p for j in range(top,0,-1) for p in partitions(n-j,j))

@lru_cache(None)
def part_index(n): return {p:i for i,p in enumerate(partitions(n))}

@lru_cache(None)
def removals(n,k):
    """List of arrays (row_indices, smaller_partition_indices, sign) for beta-moves."""
    ps=partitions(n); ind=part_index(n-k)
    I=[];J=[];signs=[]
    for i,lam in enumerate(ps):
        L=len(lam); beta=[v+L-1-j for j,v in enumerate(lam)]; B=set(beta)
        for j,b in enumerate(beta):
            c=b-k
            if c<0 or c in B: continue
            q=j+sum(c<x<b for x in beta[j+1:])
            reduced=beta[:j]+beta[j+1:q+1]+[c]+beta[q+1:]
            nu=tuple(v-L+1+a for a,v in enumerate(reduced) if v-L+1+a>0)
            I.append(i); J.append(ind[nu]); signs.append((-1)**(q-j))
    return np.array(I),np.array(J),np.array(signs,dtype=np.int64)

@lru_cache(None)
def char_column(mu):
    if not mu: return np.ones(1,dtype=np.int64)
    n=sum(mu); k=mu[0]; prev=char_column(mu[1:]); I,J,S=removals(n,k)
    res=np.zeros(len(partitions(n)),dtype=np.int64)
    np.add.at(res,I,prev[J]*S)
    return res

def char_table(n): return np.column_stack([char_column(mu) for mu in partitions(n)])

def z(mu): return prod(k**m*factorial(m) for k,m in Counter(mu).items())

def vp(a,p):
    e=0
    while a%p==0: a//=p;e+=1
    return e

def primes(n): return [p for p in range(2,n+1) if all(p%d for d in range(2,int(p**.5)+1))]

def solvable_prime(A,b,p,e,track=False):
    """Solve A*x=b mod p**e. Exact integer unit-pivot row elimination.
    Track optional certificate for unsolvability: linear combination w with
    w*A = 0 mod p**E, w*b != 0 mod p**E.
    In fast mode returns bool. Certificate mode retains full row transformations
    modulo original modulus and uses scale on each division step.
    """
    E=e; M=p**e
    A=np.array(A,dtype=np.int64,copy=True)%M; b=np.array(b,dtype=np.int64,copy=True)%M
    m,n=A.shape
    W=np.eye(m,dtype=np.int64) if track else None
    mod0=M
    i=0
    while i<m and e>0:
        if not np.any(b[i:]): return (True,None) if track else True
        U=A[i:,i:]%p
        nz=np.flatnonzero(U)
        if not len(nz):
            bad=np.flatnonzero(b[i:]%p)
            if len(bad):
                if track:
                    w=W[i+int(bad[0])].copy()
                    return False,(p**(E-e+1), w.tolist())
                return False
            A[i:,i:]//=p;b[i:]//=p;e-=1;M//=p
            continue
        x,y=divmod(int(nz[0]),n-i);x+=i;y+=i
        if x!=i:
            A[[i,x],:]=A[[x,i],:];b[[i,x]]=b[[x,i]]
            if track: W[[i,x],:]=W[[x,i],:]
        if y!=i: A[:,[i,y]]=A[:,[y,i]]
        inv=pow(int(A[i,i]),-1,M)
        if i+1<m:
            fac=(A[i+1:,i]*inv)%M
            A[i+1:,i:]=(A[i+1:,i:]-fac[:,None]*A[i,i:])%M
            b[i+1:]=(b[i+1:]-fac*b[i])%M
            if track: W[i+1:,:]=(W[i+1:,:]-fac[:,None]*W[i,:])%mod0
        i+=1
    return (True,None) if track else True

def main():
    n0=int(sys.argv[1]) if len(sys.argv)>1 else 17
    n1=int(sys.argv[2]) if len(sys.argv)>2 else n0
    for n in range(n0,n1+1):
        t=time.time();C=char_table(n); ps=partitions(n); N=len(ps); fac=factorial(n)
        assert ps[-1]==(1,)*n
        if fac<=2**63-1:
            gram=C.T@C
            assert np.array_equal(gram,np.diag([z(mu) for mu in ps])), 'column orthogonality'
        else:
            assert sum(int(x)**2 for x in C[:,-1])==fac
            for mod in (1000003,1000033):
                D=C%mod; gram=(D.T@D)%mod
                assert np.array_equal(gram,np.diag([z(mu)%mod for mu in ps]))
        print(f'n={n}: table {N}x{N} built, checked in {time.time()-t:.2f}s',flush=True)
        total=0;ok=0; memo=set();exps={p:vp(fac,p) for p in primes(n)}
        for i in np.argsort(np.count_nonzero(C,axis=1)):
            d=int(C[i,-1]); assert fac%d==0
            support=np.flatnonzero(C[i]!=0); key=tuple(support.tolist()); A=C[:,support].T
            q=fac//d
            for p,e in exps.items():
                if d%p: continue
                v=vp(q,p); cache=(key,p,v)
                if cache in memo:continue
                b=np.zeros(len(support),dtype=np.int64); b[-1]=p**v
                total+=1
                if not solvable_prime(A,b,p,e):
                    ans,cert=solvable_prime(A,b,p,e,track=True)
                    assert not ans
                    modulus,w=cert
                    assert all(sum(int(A[j,k])*w[j] for j in range(len(w)))%modulus==0 for k in range(N))
                    assert (q*w[-1])%modulus!=0
                    print('COUNTEREXAMPLE',n,ps[i], 'degree',d,'p',p,'mod',modulus,'support',len(support),'time',time.time()-t,flush=True)
                    import json
                    json.dump(dict(n=n,partition=ps[i],degree=d,p=p,modulus=modulus,cycles=[ps[j] for j in support],weights=w),open(f'/tmp/a15-review/S{n}-counterexample.json','w'),indent=2)
                    return
                memo.add(cache); ok+=1
            if total%100==0: print('progress',n,total,'prime/support checks',f'{time.time()-t:.1f}s',flush=True)
        print(f'PASS n={n}: {total} unique prime/support/target checks, elapsed {time.time()-t:.1f}s',flush=True)

if __name__=='__main__': main()
