#!/usr/bin/env python3
"""Exact bounded-rank monomial block certificates for the reversed rank kernel.
All arithmetic integral. Finite-to-infinite degree and block proof in companion.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations
from math import comb, factorial


def blocks(h):
    """All irreducible translated (U,V,K) with both prefix-area sums <= h."""
    def rec(U,V,K,a,b,du,dv,t):
        for x in (0,1):
            for y in (0,1):
                for z in range(max(0,x-a,y-b), min(h-du+x-a,h-dv+y-b)+1):
                    aa=a+z-x; bb=b+z-y
                    if t==0 and not(x or y or z): continue
                    if aa<0 or bb<0 or du+aa>h or dv+bb>h: continue
                    uu=U+((t,) if x else ()); vv=V+((t,) if y else ()); kk=K+(t,)*z
                    if aa==bb==0:
                        if x or y or z: yield uu,vv,kk
                    else:
                        yield from rec(uu,vv,kk,aa,bb,du+aa,dv+bb,t+1)
    yield from rec((),(),(),0,0,0,0,0)


def assignments(K,h):
    """Choose distinct (k,l) for each repeated base k, sum l=h."""
    groups=tuple(sorted(Counter(K).items()))
    def rec(i,left,out):
        if i==len(groups):
            if left==0: yield out
            return
        k,m=groups[i]
        for L in combinations(range(left+1),m):
            s=sum(L)
            if s<=left: yield from rec(i+1,left-s,out+tuple((k,l) for l in L))
    yield from rec(0,h,())


def mul(a,b,R):
    return tuple(sum(a[i]*b[j-i] for i in range(j+1)) for j in range(R+1))


def add(a,b,sg=1):return tuple(x+sg*y for x,y in zip(a,b))


@lru_cache(None)
def qpow(e,R):
    assert e>=0
    return tuple(comb(e,j) if j<=e else 0 for j in range(R+1))


@lru_cache(None)
def gaussian(n,k,R):
    if n<0 or k<0 or k>n:return (0,)*(R+1)
    if k==0 or k==n:return (1,)+(0,)*R
    return add(gaussian(n-1,k-1,R),mul(qpow(k,R),gaussian(n-1,k,R),R))


@lru_cache(None)
def weight(l,R):
    a=qpow(l*(l-1)//2,R)
    for i in range(1,l+1):
        a=mul(a,tuple(comb(i,j+1) if j<i else 0 for j in range(R+1)),R)
    return a


@lru_cache(None)
def entry(u,k,l,R):
    if not (k<=u<=k+l and l<=u):return (0,)*(R+1)
    return mul(mul(gaussian(u,l,R),gaussian(l,k+l-u,R),R),qpow((u-l)*(u-k),R),R)


@lru_cache(None)
def signed_perms(n):
    return tuple((p,(-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))) for p in permutations(range(n)))


def det(U,cols,R):
    # Unit columns l=0 are removed with their actual cofactor signs.
    U=list(U); cols=list(cols); sign=1
    while True:
        idx=next((i for i,(k,l) in enumerate(cols) if l==0),None)
        if idx is None:break
        k,_=cols[idx]
        if k not in U:return (0,)*(R+1)
        j=U.index(k);sign*=(-1)**(idx+j);U.pop(j);cols.pop(idx)
    n=len(U);one=(1,)+(0,)*R;out=(0,)*(R+1)
    A=[[entry(u,k,l,R) for k,l in cols] for u in U]
    for p,s in signed_perms(n):
        a=one
        for i,j in enumerate(p):
            a=mul(a,A[i][j],R)
            if not any(a):break
        out=add(out,a,s*sign)
    return out


def coeff(U,V,K,h,R,n=0):
    U=tuple(n+x for x in U);V=tuple(n+x for x in V);K=tuple(n+x for x in K)
    ans=(0,)*(R+1)
    for cols in assignments(K,h):
        a=mul(det(U,cols,R),det(V,cols,R),R)
        if not any(a):continue
        for k,l in cols:
            if l:a=mul(a,weight(l,R),R)
        ans=add(ans,a)
    return ans


def newton(v):
    out=[]
    while v:
        out.append(v[0]);v=[b-a for a,b in zip(v,v[1:])]
    return out


def prove(H=4):
    total=0
    for h in range(1,H+1):
        R=H-h; count=0; tests=0; nonzero=0
        for U,V,K in blocks(h):
            count+=1
            vals=[coeff(U,V,K,h,R,n) for n in range(2*h+R+1)]
            for j in range(R+1):
                D=2*h+j
                dif=newton([v[j] for v in vals])
                assert not any(dif[D+1:]),(h,j,U,V,K,'degree',dif)
                for i,x in enumerate(dif[:D+1]):
                    assert x>=0,(h,j,U,V,K,i,x,dif)
                    tests+=1;nonzero+=bool(x)
        total+=tests
        print(f'h={h}, r<= {R}: {count} irreducible patterns, {tests} exact signs ({nonzero} nonzero) PASS',flush=True)
    print('Total signs:',total,flush=True)


if __name__=='__main__':
    prove()
    v=coeff((2,3),(3,4),(0,2),5,0)
    assert v==(-72,),v
    print('Independent diagonal obstruction at s^5 d_0 d_2:',v[0])
