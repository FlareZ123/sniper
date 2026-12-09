#!/usr/bin/env python3
"""Exact signed-monomial group tests supporting the group-algebra theorem.
Imports A35's exhaustive census; all subsequent arithmetic is integer.
"""
from verify_nonseparating_regular_agent35 import (
    census, nullbasis, span, mulg, act, mul, SYM, par)

RES={10,12,22,29,30,31,32,33,34,35}
X=(1,2,3,5,7,11,13,17)

def trace(p,s):
    return sum((-1)**((s>>i)&1) for i in range(8) if p[i]==i)

def symchar(G,g):
    k,s=g; p=G[k]
    return (trace(p,s)**2+trace(mul(p,p),s^act(p,s)))//2

def irreducible(G,H):
    return sum(symchar(G,g) for g in H)==len(H)

def index2(G,H):
    hs=sorted(H); ind={g:i for i,g in enumerate(hs)}
    rows=[(1<<i)^(1<<j)^(1<<ind[mulg(G,g,h)])
          for i,g in enumerate(hs) for j,h in enumerate(hs)]
    for bits in span(nullbasis(rows,len(H))):
        if bits:
            K={g for i,g in enumerate(hs) if not bits>>i&1}
            assert len(K)*2==len(H)
            yield K

def obstruction(G,H):
    # Full rank would embed the regular representation, leaving dim 4.
    assert len(H)==32 and irreducible(G,H)
    f={g:symchar(G,g)-(32 if g==(0,0) else 0) for g in H}
    assert f[(0,0)]==4
    if any(abs(v)>4 for v in f.values()):return True
    return any(4*f[mulg(G,g,h)]!=f[g]*f[h]
               for g in H if abs(f[g])==4 for h in H)

def rankmod(A,p=1000003):
    A=[list(v%p for v in row) for row in A];n=len(A);m=len(A[0]);i=0
    for j in range(m):
        k=next((k for k in range(i,n) if A[k][j]),None)
        if k is None:continue
        A[i],A[k]=A[k],A[i]
        v=pow(A[i][j],-1,p);A[i]=[(a*v)%p for a in A[i]]
        for k in range(i+1,n):
            v=A[k][j]
            if v:A[k]=[(a-v*b)%p for a,b in zip(A[k],A[i])]
        i+=1
        if i==n:break
    return i

def orbit_rank(G,H):
    Y=[]
    for k,s in sorted(H):
        y=[0]*8
        for i,j in enumerate(G[k]):y[j]=(-1)**((s>>j)&1)*X[i]
        Y.append(y)
    return rankmod([[y[i]*y[j] for y in Y] for i,j in SYM])

def normal_block_structure(G,H):
    # One even-block-sign group of order 32 in each residual.
    assert len(H)==32
    D={s for k,s in H if k==0}
    assert D=={sum(3<<(2*b) for b in range(4) if (m>>b)&1)
               for m in range(0,16,2) if par(m)==0}
    def raw(g,h):
        k,s=g;l,t=h;return G.index(mul(G[k],G[l])),s^act(G[k],t)
    J=next(g for g in sorted(H) if raw(g,g)==(0,255)
           and all(raw(g,h)==raw(h,g) for h in H))
    assert G[J[0]]==(1,0,3,2,5,4,7,6)
    K={tuple(G[k][2*b]//2 for b in range(4)) for k,s in H}
    assert len(K)==4 and len({p[0] for p in K})==4
    return J,K

def main():
    closed=[];res=[];cases=census()
    for i,(*_,G,H) in enumerate(cases):
        assert irreducible(G,H)
        Ks=[H] if len(H)==32 else [K for K in index2(G,H) if irreducible(G,K)]
        assert Ks
        if any(obstruction(G,K) for K in Ks):closed.append(i)
        else:
            res.append(i)
            assert all(orbit_rank(G,K)==32 for K in Ks)
        if i in RES-{22}:
            for K in Ks:normal_block_structure(G,K)
    assert set(res)==RES and len(closed)==26
    assert cases[22][-2]==cases[23][-2] and cases[22][-1]<=cases[23][-1]
    print('PASS 26/36 exact scalar-character obstructions to regular embedding;')
    print('10 remaining classes (including previously enlarged case 22),')
    print('all irreducible order-32 subgroups full covariance rank at X=',X)
    print('nine residual groups: central quarter-turn and regular four-block quotient verified')
if __name__=='__main__':main()
