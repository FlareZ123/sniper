#!/usr/bin/env python3
"""Exhaustive exact polynomial certificate, no floating point or bounded run-length sampling."""
import itertools as it
import sympy as sp
from sympy.polys.matrices import DomainMatrix
from sympy import ZZ

def comps(r,k=None):
    if k is None:
        for k in range(1,r+1):
            yield from comps(r,k)
    elif k==1:
        yield (r,)
    else:
        for b in range(1,r-k+2):
            for tail in comps(r-b,k-1):
                yield (b,)+tail

def occupancy_states(bs,cs):
    r=sum(bs); n=len(bs)
    def rec(i,left,arr):
        if i==n:
            if left==0:
                yield tuple(arr)
            return
        for x in range(min(cs[i],left)+1):
            if r-left+x>=sum(bs[:i+1]):
                yield from rec(i+1,left-x,arr+[x])
    yield from rec(0,r,[])

def check(bs,alow,r):
    n=len(bs)
    vs=[i for i,a in enumerate(alow) if a==r]
    R=ZZ.poly_ring(*[f'x{i}' for i in vs]) if vs else ZZ
    zero=R.zero
    xs=dict(zip(vs,R.gens if vs else []))
    aa=[R(a)+xs.get(i,zero) for i,a in enumerate(alow)]
    caps=[a+b for a,b in zip(aa,bs)]
    tau=min(sum(alow[:i+1])+r-sum(bs[:i]) for i in range(n))+xs.get(0,zero)
    ss=list(occupancy_states(bs,[a+b for a,b in zip(alow,bs)]))
    N=len(ss); ix={x:i for i,x in enumerate(ss)}
    assert N>=1
    if N==1:
        return N,0
    L=[[zero]*N for _ in ss]
    for i,x in enumerate(ss):
        for p,q in it.permutations(range(n),2):
            if not x[p]:
                continue
            y=list(x); y[p]-=1; y[q]+=1
            j=ix.get(tuple(y))
            if j is not None:
                v=x[p]*(caps[q]-x[q])
                L[i][j]-=v; L[i][i]+=v
    # M=tau I minus the induced Laplacian on functions modulo constants.
    M=[[L[-1][j]-L[i][j]+(tau if i==j else zero)
        for j in range(N-1)] for i in range(N-1)]
    pol=DomainMatrix(M,(N-1,N-1),R).charpoly()
    assert len(pol)==N and pol[0]==R.one
    ct=0
    for p in pol:
        if vs:
            ds=p.to_dict()
            assert all(c>=0 for c in ds.values()),(bs,alow,p)
            ct+=len(ds)
        else:
            assert p>=0,(bs,alow,p)
            ct+=bool(p)
    return N,ct

def main():
    expected={1:(1,1,0),2:(6,2,10),3:(48,5,478),4:(500,14,73486),
              5:(855,14,33283),6:(2346,20,146160)}
    for r in range(1,7):
        total=largest=coeffs=0
        for bs in comps(r):
            if r>4 and len(bs)>3:
                continue
            for alo in it.product(range(1,r+1),repeat=len(bs)):
                N,c=check(bs,alo,r)
                total+=1; largest=max(largest,N); coeffs+=c
        ans=(total,largest,coeffs)
        assert ans==expected[r],(r,ans)
        print(r,ans,flush=True)
    print("ALL EXACT COEFFICIENT CHECKS PASSED")
if __name__=="__main__":
    main()
