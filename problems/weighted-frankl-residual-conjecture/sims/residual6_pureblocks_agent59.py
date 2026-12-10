# Exact pure-equivalence-block quadratic grouping certificate, integer scale 12.
from residual6_negative_anchor_agent59 import (FULL, TYPES, pattern, options, phi, poslower, compress, expand, bits)
from functools import lru_cache
from math import comb
import numpy as np

@lru_cache(None)
def blockpatterns(r):
    # outside positions: 1=free singleton, otherwise groups of global size b=2,3,4,
    # with at most b positions present. use integer mask for each group.
    # only type multiset matters (all choices of W handled later); canonical masks consecutive
    def types(rem,lo=(1,1)):
        if rem==0:yield ();return
        for b in range(1,5):
            for k in range(1,min(b,rem)+1):
                if (b,k)<lo:continue
                for p in types(rem-k,(b,k)):yield ((b,k),*p)
    out=[]
    for pp in types(r):
        m=0;p=[]
        for b,k in pp:p.append((((1<<k)-1)<<m,b));m+=k
        out.append(tuple(p))
    return out

@lru_cache(None)
def shape(W,P):
    # W outside subset; return #complete nodes (outside), partial weight scaled 12,
    # and whether all W are singleton.
    q=0;beta=0;pure=True
    for m,b in P:
        k=(m&W).bit_count()
        if k:
            if b!=1:pure=False
            if k==b:q+=1
            else:beta+=12*k//b
    return q,beta,pure

@lru_cache(None)
def negclosures(q,coeff):
    neg=[a for a in range(1<<q) if coeff[a]<0]
    cl=[0]*(1<<len(neg))
    for i in range(1,len(cl)):
        b=i&-i;a=neg[b.bit_length()-1];old=cl[i^b]
        v=old|1<<a
        for x in bits(old):v|=1<<(a&x)
        cl[i]=v
    return np.array(sorted(set(cl)),dtype=np.uint32)

@lru_cache(None)
def mixedlower(q,k,R,A,beta,E,mode):
    # q effective complete nodes; first k are in anchor trace, E subset of these.
    # mode 0=H_c, 1=phi_E, 2=H_c+phi_E
    M=R|frozenset({0}|{1<<i for i in range(q)})
    allowed=sum(1<<a for a in range(1<<q) if a&((1<<k)-1) in A)
    must=sum(1<<a for a in M)
    assert must&~allowed==0
    coeff=tuple((12*(q-2*a.bit_count())+beta) if mode==0 else (12*(q-E.bit_count()-2*(a&~E).bit_count())+beta) if mode==1 else (12*(2*q-E.bit_count()-4*a.bit_count()+2*(a&E).bit_count())+2*beta) for a in range(1<<q))
    # closure of negative sets, union M (cross intersections mandatory by trace condition)
    cl=negclosures(q,coeff)
    D=cl[(cl & np.uint32(((1<<(1<<q))-1)^allowed))==0]|np.uint32(must)
    vals=np.zeros(len(D),dtype=np.int32)
    for a,c in enumerate(coeff):
        if c:vals+=((D>>np.uint32(a))&1).astype(np.int32)*c
    v=int(vals.min())
    if mode==0:v=max(v,0)
    return v

def mixedbound(H0,K,W,P,E,mode):
    R,k=pattern(H0,K);q0,beta,pure=shape(W,P);assert not pure
    q=k+q0
    return mixedlower(q,k,R,R,beta,compress(E,K),mode)

def pairmix(H0,C0,I,K,W,P):
    r=6-I.bit_count();L=(FULL^K)|I;Z=((1<<r)-1)^W
    _,_,pt=shape(W,P);_,_,pv=shape(Z,P)
    if not pt and not pv:
        return 2*(mixedbound(H0,K,W,P,0,0)+mixedbound(H0,L,Z,P,0,0))
    if pt and pv:raise ValueError('not mixed')
    if pt:K,L=L,K;W,Z=Z,W # T mixed, V pure
    R,s=pattern(H0,L);j=compress(I,L);ou=options(R,s,j)
    if L==FULL:ou={C0&I:[H0]}
    best=10**9
    if L!=FULL:
        best=24*poslower(R,s,0)+mixedbound(H0,K,W,P,I,2)
    for z,hs in ou.items():
        zz=expand(z,L)
        best=min(best,24*min(phi(H,0) for H in hs)+2*mixedbound(H0,K,W,P,zz,1))
    assert best<10**9
    return best

def check_negative():
    for t in range(6):
        r=6-t;patterns=[p for p in blockpatterns(r) if any(b!=1 for m,b in p)]
        mn=10**9;checks=0
        for P in patterns:
            for H,C in TYPES:
                for I in range(64):
                    if I.bit_count()!=t:continue
                    tot=0
                    for K in range(64):
                        if K&I!=I:continue
                        for W in range(1<<r):
                            if W.bit_count()+K.bit_count()!=6:continue
                            tot+=pairmix(H,C,I,K,W,P)
                    mn=min(mn,tot);checks+=1
        assert mn>0
        print('negative-anchor',t,'patterns',len(patterns),'checks',checks,'minimum',mn,flush=True)

def check_nonnegative():
    for t in range(6):
        r=6-t;mn=10**9;n=0
        for p in range(1,r+1):
            for P in blockpatterns(p):
                if any(b==1 for m,b in P):continue
                n+=1;tot=0;z=(1<<p)-1
                for W in range(1,z+1):
                    q0,beta,_=shape(W,P);q=6-W.bit_count()+q0
                    mode=2 if W==z else 0
                    v=mixedlower(q,0,frozenset({0}),frozenset({0}),beta,(1<<t)-1 if mode==2 else 0,mode)
                    tot+=comb(2*r-p,r-W.bit_count())*v*(1 if mode==2 else 2)
                mn=min(mn,tot)
        assert mn>0
        print('nonnegative',t,'patterns',n,'minimum',mn,flush=True)

if __name__=='__main__':
    check_negative()
    check_nonnegative()
    print('PASS pure-equivalence-block groups')
