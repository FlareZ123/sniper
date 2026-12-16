#!/usr/bin/env python3
"""Finite exact all-positive-weight certificate for five-vertex circuit blocks.
No external dependencies. Polynomials are sparse integer coefficient maps.
"""
from collections import Counter
from itertools import combinations, permutations

SHAPES=[(0,17,18,20,24),(0,9,18,20,24),(0,5,10,20,24),
        (0,17,30,6,24),(0,9,6,10,12),(0,23,29,6,24),(0,3,5,10,12)]


def canon(E):
    n=max(E).bit_length();best=None
    for root in E:
        V=[v^root for v in E if v!=root]
        for p in permutations(V):
            c=tuple(sorted(sum(((v>>i)&1)<<j for j,v in enumerate(p))
                           for i in range(n) if any(v&(1<<i) for v in p)))
            if best is None or c<best:best=c
    return best


def fromkey(c,t):
    return [0]+[sum(((x>>j)&1)<<i for i,x in enumerate(c)) for j in range(t-1)]


def is_connected(t,edges,omit=-1):
    S={next(i for i in range(t) if i!=omit)}
    while True:
        T=S|{j for i,j in edges if i in S and j!=omit}|{i for i,j in edges if j in S and i!=omit}
        if S==T:return len(S)==t-(omit>=0)
        S=T


def check_shapes():
    D={()}
    for t,count,bcount in [(2,1,1),(3,2,1),(4,8,4),(5,31,7)]:
        C=set()
        for key in D:
            E=fromkey(key,t-1);n=len(key)
            for x in E:
                for i,j in combinations(range(n+2),2):
                    y=x^(1<<i)^(1<<j)
                    if y not in E:C.add(canon(E+[y]))
        D=C;B=[]
        for key in sorted(D):
            E=fromkey(key,t)
            G=[(i,j) for i,j in combinations(range(t),2) if (E[i]^E[j]).bit_count()==2]
            if all(is_connected(t,G,omit) for omit in range(t)):B.append(tuple(E))
        assert len(D)==count and len(B)==bcount,(t,D,B)
        if t==5:assert B==SHAPES,(B,SHAPES)
        print('shape census',t,len(D),len(B))


def add(a,b,scale=1):
    c=a.copy()
    for k,v in b.items():
        c[k]=c.get(k,0)+scale*v
        if not c[k]:del c[k]
    return c


def mul(a,b):
    c={}
    for k,v in a.items():
        for l,w in b.items():
            m=tuple(x+y for x,y in zip(k,l));c[m]=c.get(m,0)+v*w
    return {k:v for k,v in c.items() if v}


def sign_definite(p):return bool(p) and (all(v>0 for v in p.values()) or all(v<0 for v in p.values()))


def divexact(p,q):
    """Lex multivariate polynomial division by a single monic binomial."""
    m=max(q);a=q[m];assert abs(a)==1
    p=p.copy();out={}
    while p:
        k=max(p);d=tuple(x-y for x,y in zip(k,m))
        if min(d)<0:return None
        c=p[k]//a
        out[d]=out.get(d,0)+c
        p=add(p,mul({d:c},q),-1)
    return out


def determinant(M,n):
    P={};k=len(M);zero=(0,)*n
    for pi in permutations(range(k)):
        m={zero:1}
        for i,j in enumerate(pi):m=mul(m,M[i][j])
        sg=(-1)**sum(pi[i]>pi[j] for i,j in combinations(range(k),2))
        P=add(P,m,sg)
    return P


def row_matrix(E):
    n=max(E).bit_length();V=[{tuple(int(i==j) for i in range(n)):1} for j in range(n)]
    R={}
    for k,x in enumerate(E):
        for i,w in enumerate(V):
            z=x^(1<<i);r=R.setdefault(z,[{} for _ in E]);sg=(-1)**((x&((1<<i)-1)).bit_count())
            r[k]={m:sg*c for m,c in w.items()}
    return [R[z] for z in sorted(R) if sum(bool(p) for p in R[z])>1],V


def zeros(p, factors):
    """None for identically zero; otherwise a mask of possible zero factors.
    Exact quotient must be strictly positive or negative on the positive orthant.
    """
    if not p:return None
    mask=0
    for i,f in enumerate(factors):
        while True:
            q=divexact(p,f)
            if q is None:break
            p=q;mask|=1<<i
    assert sign_definite(p),('unresolved sign',p)
    return mask


def check_special(si):
    E=SHAPES[si];A,V=row_matrix(E);n=len(V);L=len(A)
    a,b,c,d=V[:4]
    factors=[]
    if si==2:factors=[add(mul(a,d),mul(b,c),-1),add(c,d,-1),add(a,b,-1)]
    if si==6:factors=[add(mul(a,c),mul(b,d),-1),add(mul(a,b),mul(c,d),-1)]
    info=[]
    for inds in combinations(range(L),4):
        M=[A[i] for i in inds]
        v=[{m:(-1)**j*w for m,w in determinant([[r[k] for k in range(5) if k!=j] for r in M],n).items()} for j in range(5)]
        if not all(v):continue
        vm=[zeros(p,factors) for p in v]
        rm=[]
        for r in A:
            p={}
            for x,y in zip(r,v):p=add(p,mul(x,y))
            rm.append(zeros(p,factors))
        info.append((inds,vm,rm))
    for mask in range(1<<len(factors)):
        found=set()
        for inds,vm,rm in info:
            if any(z&mask for z in vm):continue
            missing=tuple(i for i,z in enumerate(rm) if z is None or z&mask)
            assert all(i in missing for i in inds)
            found.add(missing)
        h=mask.bit_count();out=Counter(map(len,found))
        expected={2:{4:48-5*h,5:h},4:{4:12},6:{4:20-2*h,5:4,6:2}}[si]
        assert out==Counter({k:v for k,v in expected.items() if v}), (si,mask,out,expected)
        print('symbolic closure',si,mask,dict(sorted(out.items())))
    print('full-support generic bases',si,len(info))


if __name__=='__main__':
    check_shapes()
    for i in (2,4,6):check_special(i)
