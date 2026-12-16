#!/usr/bin/env python3
"""Exact integer diagnostics of the Smith maximum and elementary abelian minimum.
Evaluate at cosh(c/e)=2. The proofs work for every c>0 (the stated
necessity of equality in the minimum uses c=pi).
"""
from itertools import product, combinations_with_replacement
from math import gcd,lcm,prod
from functools import lru_cache

@lru_cache(None)
def T(k):
    k=abs(k)
    if k==0:return 1
    if k==1:return 2
    return 4*T(k-1)-T(k-2)

def check(ds,n,prime=None):
    A=tuple(product(*(range(d) for d in ds)));N=len(A);e=lcm(*ds);r=len(ds)
    zero=(0,)*r
    basis=tuple(tuple(int(i==j) for i in range(r)) for j in range(r))
    if n<r:return 0,0,0
    def val(gs):
        return sum(prod(T(e-2*(sum(t*g*(e//d) for t,g,d in zip(chi,a,ds))%e)) for a in gs) for chi in A)
    def chain(gs):
        H={zero};ms=[]
        for a in gs:
            K={tuple((x[i]+k*a[i])%ds[i] for i in range(r)) for x in H for k in range(e)}
            ms.append(len(K)//len(H));H=K
        return len(H),ms
    diagonal=basis+(zero,)*(n-r);maximum=val(diagonal)
    ref=sorted(ds+(1,)*(n-r),reverse=True)
    ct=eqmax=eqmin=0
    for gs in combinations_with_replacement(A,n):
        size,ms=chain(gs)
        if size!=N:continue
        ss=sorted(ms,reverse=True)
        assert all(prod(ss[:k])<=prod(ref[:k]) for k in range(1,n+1))
        v=val(gs);assert v<=maximum
        if v==maximum:
            eqmax+=1
            os=[lcm(*(d//gcd(d,a) for d,a in zip(ds,g))) for g in gs]
            assert prod(os)==N and sorted(os,reverse=True)==ref
        if prime:
            p=prime;f0=T(e);L=f0**(N//p-1)*prod(T(e-2*j)**(N//p) for j in range(1,p))
            lhs=(v-f0**n)**(N-1);rhs=(N-1)**(N-1)*L**n
            assert lhs>=rhs
            if lhs==rhs:
                eqmin+=1
                assert zero not in gs
                from collections import Counter
                cc=Counter(min(g,tuple(-a%d for a,d in zip(g,ds))) for g in gs)
                assert len(cc)==(N-1)//(1 if p==2 else 2) and len(set(cc.values()))==1
        ct+=1
    # at least diagonal; for p elementary, the uniform design gives equality when legal.
    assert eqmax>=1
    if prime:
        m=(N-1)//(1 if prime==2 else 2)
        assert bool(eqmin)==(n%m==0)
    return ct,eqmax,eqmin

if __name__=='__main__':
    total=[0,0,0]
    for ds,p,maxn in [((2,),2,6),((3,),3,6),((4,),None,5),((5,),5,6),((6,),None,5),((7,),7,6),((8,),None,5),((2,2),2,6),((2,4),None,5),((3,3),3,4),((2,2,2),2,7)]:
        for n in range(len(ds),maxn+1):
            z=check(ds,n,p);total=[x+y for x,y in zip(total,z)]
    print('generating multiset cases, maximum equalities, elementary minimum equalities',*total)
