#!/usr/bin/env python3
"""Exact supplementary checks for Agent 17's central partition-envelope theorem.
No finite computation is used to infer the unbounded theorem. Standard library only.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, permutations
from math import comb
import random
import argparse


def constants():
    z=F(1,5); P=F(33,25); p1=1/(1-z)
    lower=(1-z)*(1-z*z)*(1-z**3)*(1-z**4/(1-z))
    assert 1/lower <= P
    a_tail=z**4/(1-z**5); ap_tail=z**6/(1-z**6)
    A=F(63,50); Ap=F(1051,1000); T=F(33,25); Tp=F(1063,1000); V=F(7,5)
    assert 1+z*p1+P*a_tail <= A
    assert 1+z*z*p1+P*ap_tail <= Ap
    assert 1+z*p1**2+P**2*a_tail <= T
    assert 1+z*z*p1**2+P**2*ap_tail <= Tp
    assert 1+z*p1**3+P**3*a_tail <= V
    Uplus=F(39,20); Uzero=F(7,3); Uminus=F(51,20)
    assert P**2*Ap*Tp <= Uplus
    assert P*A*V <= Uzero
    assert P**3*Ap**2 <= Uminus and P**2*T*Ap <= Uminus
    assert Uplus*Uminus/(1-z) < F(25,4)
    assert Uplus*Uzero/(1-z) < F(25,4)
    assert Uminus**2*P**2/(1-z) < 15 < F(25,4)**2
    assert F(793,288) < 4*F(56,81)
    assert F(16,17)<1
    print('rational envelope and domination constants PASS',flush=True)


def conv(a,b,lim=None):
    n=len(a)+len(b)-1 if lim is None else min(lim+1,len(a)+len(b)-1)
    out=[0]*n
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:max(0,n-i)]):
                if y: out[i+j]+=x*y
    return out


def integer_kernel(n,q):
    """Direct integer evaluation of exact entry formula, with B coefficients."""
    qp=[1]
    for _ in range(3*n*n+2): qp.append(qp[-1]*q)
    gb=[[1]]
    for u in range(1,n+1):
        gb.append([1]+[gb[u-1][k-1]+qp[k]*gb[u-1][k] for k in range(1,u)]+[1])
    g=[1]
    for h in range(1,n+1):g.append(g[-1]*qp[h-1]*(qp[h]-1))
    K=[[[0]*(u+1) for v in range(n+1)] for u in range(n+1)]
    for u in range(n+1):
        cut=[[1] for l in range(u+1)]
        for l in range(u-1,-1,-1):cut[l]=conv(cut[l+1],[1,qp[l]-1])
        for l in range(u+1):
            for h in range(min(l,u-l)+1):
                common=gb[u][l]*gb[l][h]*gb[u-l][h]*g[h]
                for t in range(l+1):
                    v=u-h+t
                    if v>n:continue
                    z=common*gb[l][t]*qp[l*(l-1)//2+(u-h)*(l-t)]
                    for c,x in enumerate(cut[l]):K[u][v][l+c]+=z*x
    return K


def rectangle_test(n):
    small=integer_kernel(n,6)
    M=max(sum(entry) for row in small for entry in row)
    bound=M*M*(1+4**(n*n))
    w=bound.bit_length()+2
    K=integer_kernel(n,5+(1<<w))
    mask=sum(1<<(w-1+w*i) for i in range(4*n*n+1))
    rect=cnt=0
    for u,v in combinations(range(n+1),2):
        for x,y in combinations(range(n+1),2):
            factor=4**((v-u)*(y-x))
            inv=conv(K[u][y],K[v][x]); sort=conv(K[u][x],K[v][y])
            rect+=1
            for b,(p,q) in enumerate(zip(sort,inv)):
                z=p-factor*q;cnt+=1
                assert z>=0 and not(z&mask),(u,v,x,y,b,w)
    print('shifted q=5+r strong rectangles PASS',rect,'B slices',cnt,'packing width',w,flush=True)


def deg(u,v,b):
    if not (max(u,v)<=2*min(u,v) and abs(u-v)<=b<=u):return None
    return (u+v)*b-b*(b+1)//2+u*v-v*v


def addshift(a,b,s,T,scale=1):
    for i,v in enumerate(b[:max(0,T+1-s)]):
        a[i+s]+=scale*v


@lru_cache(maxsize=30000)
def gaussian(n,k,T):
    """Low (equivalently reversed high) coefficients from product formula."""
    if k<0 or k>n:return (0,)
    k=min(k,n-k);a=[1]+[0]*T
    for j in range(1,k+1):
        d=n-k+j
        for i in range(T,d-1,-1):a[i]-=a[i-d]
        for i in range(j,T+1):a[i]+=a[i-j]
    return tuple(a)


@lru_cache(maxsize=30000)
def cut_reverse(u,l,c,T):
    """Exact signed reversal at degree sum of c largest cutoff indices.
    Expand (q^j-1) and choose a of the q^j terms, then c-a of the rest.
    """
    maxdeg=c*(2*u-c-1)//2
    out=[0]*(T+1)
    for a in range(c+1):
        d=a*(2*u-a-1)//2
        addshift(out,gaussian(u-l,a,T),maxdeg-d,T,(-1)**(c-a)*comb(u-l-a,c-a))
    return tuple(out)


@lru_cache(maxsize=30000)
def entry_reverse(u,v,b,T):
    D=deg(u,v,b)
    if D is None:return (0,)
    e=v-u;l0=min(b,v);h0=max(0,-e)
    out=[0]*(T+1)
    for l in range(l0+1):
        a=l0-l;d1=a*a+abs(v-b)*a
        if d1>T:continue
        for h in range(h0,min(l,u-l)+1):
            t=e+h
            if not 0<=t<=l:continue
            j=h-h0;loss=d1+j*j+abs(e)*j
            if loss>T:continue
            f=[1]
            for n,k in [(u,l),(l,h),(u-l,h),(l,t)]:f=conv(f,gaussian(n,k,T),T)
            for k in range(1,h+1):f=conv(f,[1]+[0]*(k-1)+[-1],T)
            f=conv(f,cut_reverse(u,l,b-l,T),T)
            addshift(out,f,loss,T)
    assert out[0]==1,(u,v,b,D,out[0])
    return tuple(out)


def allocations(U,V,b):
    if not U:
        if b==0:yield ()
        return
    u,v=U[0],V[0]
    for c in range(abs(u-v),min(u,b)+1):
        if deg(u,v,c) is None:continue
        for rest in allocations(U[1:],V[1:],b-c):yield (c,)+rest


def det_top(U,V,b,k):
    identity=list(allocations(U,V,b))
    if not identity:return None
    D=max(sum(deg(u,v,c) for u,v,c in zip(U,V,alloc)) for alloc in identity)
    out=[0]*(k+1)
    for pi in permutations(range(len(U))):
        W=tuple(V[i] for i in pi)
        sign=(-1)**sum(pi[i]>pi[j] for i in range(len(pi)) for j in range(i+1,len(pi)))
        for alloc in allocations(U,W,b):
            degree=sum(deg(u,v,c) for u,v,c in zip(U,W,alloc))
            loss=D-degree
            assert loss>=0
            if loss>k:continue
            f=[1]
            for u,v,c in zip(U,W,alloc):f=conv(f,entry_reverse(u,v,c,k),k)
            addshift(out,f,loss,k,sign)
    result=[sum(out[s]*comb(D-s,j-s) for s in range(j+1) if D>=s) for j in range(k+1)]
    return D,result


def partition_majorant(T,power):
    a=[1]+[0]*T
    for j in range(1,T+1):
        for _ in range(power):
            for i in range(j,T+1):a[i]+=a[i-j]
    return a


def top_test(samples):
    rng=random.Random(20261202)
    part=partition_majorant(14,9); entries=0
    for _ in range(240):
        u=rng.randrange(1,180);v=rng.randrange(max(1,(u+1)//2),2*u+1)
        b=rng.randrange(abs(u-v),u+1)
        a=entry_reverse(u,v,b,14)
        assert all(abs(x)<=y for x,y in zip(a,part)),(u,v,b)
        entries+=1
    tested=levels=beyond=0
    for _ in range(samples):
        n=rng.randrange(25,125);m=rng.randrange(2,5)
        U=tuple(n+i for i in sorted(rng.sample(range(m+2),m)))
        V=tuple(n+i for i in sorted(rng.sample(range(m+2),m)))
        lo=max(2,sum(abs(u-v) for u,v in zip(U,V)))
        if lo>12:continue
        b=rng.randrange(lo,13)
        ids=list(allocations(U,V,b))
        if not ids:continue
        D=max(sum(deg(u,v,c) for u,v,c in zip(U,V,alloc)) for alloc in ids)
        k=max((min(U)-1)//10,(D-b)//(5*b+1))
        k=min(k,D,32)
        result=det_top(U,V,b,k)
        assert result is not None and result[0]==D and min(result[1])>0,(U,V,b,k,result)
        gamma=min(v-u for u,v in zip(U,U[1:]))*min(v-u for u,v in zip(V,V[1:]))
        tested+=1;levels+=k+1;beyond+=max(0,k-2*gamma)
    print('reversed-q envelope PASS',entries,'entry slices; upper-band PASS',tested,'minors',levels,'coefficients,',beyond,'beyond old band',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=8);p.add_argument('--samples',type=int,default=100);args=p.parse_args()
    constants();rectangle_test(args.n);top_test(args.samples)
