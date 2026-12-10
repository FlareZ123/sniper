"""Exact arithmetic for the local cyclic cut rigidity theorem, Agent89.
Run Python 3 with numpy and sympy. No solver or floating rank tests.
"""
import itertools as it
from functools import lru_cache
import numpy as np
import sympy as sp

TYPES={p:i for i,p in enumerate(it.permutations(range(3)))}
PIV=[0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]


def typ(*w):
    return TYPES[tuple(sum(y<x for y in w) for x in w)]


def mak(w):
    return sum(1+sum(x<w[i+1] for x in w[:i])+sum(x<w[i] for x in w[i+2:])
               for i in range(len(w)-1) if w[i]>w[i+1])


def feature(w):
    n=len(w); a,b=w[:2]; c,d=w[-2:]; f=[0]*50
    f[typ(*w[:3])]+=1; f[6+typ(*w[-3:])]+=1
    for i in range(1,n-3): f[12+typ(*w[i:i+3])]+=1
    for y in w[1:-1]: f[18+typ(a,y,d)]+=1
    for y in w[2:]: f[24+typ(a,b,y)]+=1
    for u,v in zip(w[1:],w[2:]): f[30+typ(a,u,v)]+=1
    for y in w[:-2]: f[36+typ(y,c,d)]+=1
    for u,v in zip(w[:-2],w[1:-1]): f[42+typ(u,v,d)]+=1
    f[48+(a>d)]+=1
    return tuple(f)


@lru_cache(None)
def arr(n):
    words=list(it.permutations(range(n)))
    loc={w:i for i,w in enumerate(words)}
    a=np.array([feature(w) for w in words],dtype=np.int64)
    m=np.array([mak(w) for w in words],dtype=np.int64)
    left=np.array([loc[w[1:]+w[:1]] for w in words],dtype=np.int64)
    right=np.array([loc[w[-1:]+w[:-1]] for w in words],dtype=np.int64)
    tl=np.array([typ(w[-1],w[0],w[1]) for w in words],dtype=np.int64)
    tr=np.array([typ(w[-2],w[-1],w[0]) for w in words],dtype=np.int64)
    return a,m,left,right,tl,tr


def predicates():
    adjacent={(typ(*w[:3]),typ(*w[1:])) for w in it.permutations(range(4))}
    return [s for s in range(1,64) if not any((s>>i&1) and (s>>j&1) for i,j in adjacent)]


def ma(a):
    return max(abs(int(a.min())),abs(int(a.max()))) if a.size else 0


def mm(a,b):
    assert ma(a)*ma(b)*a.shape[1] < 2**60
    return a@b


def intarray(a):
    assert all(v.q==1 and abs(v)<2**60 for v in a)
    return np.array(a.tolist(),dtype=np.int64).reshape(a.rows,a.cols)


def exact_rowbasis(x):
    # Greedy independent rows, certified over Q by exact annihilator tests.
    basis=[]; N=sp.eye(x.shape[1])
    while True:
        if N.cols==0:return sp.Matrix(basis)
        d=sp.ilcm(*[z.q for z in N])
        z=mm(x,intarray(N*d))
        rows=np.flatnonzero(np.any(z!=0,axis=1))
        if len(rows)==0:return sp.Matrix(basis) if basis else sp.zeros(0,x.shape[1])
        basis.append(x[rows[0]].tolist())
        null=sp.Matrix(basis).nullspace()
        N=sp.Matrix.hstack(*null) if null else sp.zeros(x.shape[1],0)


def main():
    masks=predicates(); assert masks==[2,4,8,10,16,20]
    full=np.vstack([arr(n)[0] for n in range(4,9)])
    A=full[:,PIV]
    _,rows=sp.Matrix(A[:144].tolist()).T.rref()
    assert len(rows)==34
    rows=np.array(rows,dtype=np.int64)
    ai=intarray(sp.Matrix(A[rows].tolist()).inv())
    lift=mm(ai,full[rows])
    assert np.array_equal(mm(A[:864],lift),full[:864])
    print('34-dimensional basis: unimodular and spans all 50 columns through S6')
    res={}
    cases=[(s,0) for s in (-2,-1,0,1,2)]+[(s,m) for s in (-1,0,1) for m in masks]
    for shift,mask in cases:
        C=[];v=[]
        # S6 alone suffices for the variable-rule obstruction; keep S4/S5 for the pivot.
        for n in range(4,7 if mask else 9):
            a,m,l,r,tl,tr=arr(n)
            bl=(mask>>tl)&1; br=(mask>>tr)&1
            assert not np.any(bl&br)
            ix=np.where(bl,l,np.where(br,r,np.arange(len(a))))
            for i in range(abs(shift)):ix=(l if shift>0 else r)[ix]
            assert len(set(ix.tolist()))==len(ix)
            C.append(a[ix][:,PIV]);v.append(m[ix]-m)
        C=np.vstack(C);v=np.concatenate(v).reshape(-1,1);AA=A[:len(C)]
        B=mm(ai,C[rows]);b=mm(ai,v[rows])
        D=np.column_stack([C-mm(AA,B),v-mm(AA,b)])
        R=exact_rowbasis(D)
        rank=R[:,:-1].rank();aug=R.rank()
        print(shift,mask,rank,aug,flush=True)
        if mask:
            assert aug==rank+1
        else:
            assert rank==aug=={0:0,1:13,2:23}[abs(shift)]
            res[shift]=(R,sp.Matrix(B.tolist()),sp.Matrix(b.tolist()))
    for s in (-1,1):
        R1,B1,b1=res[s];R2,B2,b2=res[2*s]
        T1=B1.row_join(b1).col_join(sp.zeros(1,34).row_join(sp.ones(1,1)))
        stack=R1.col_join(R1*T1)
        assert stack.rank()==stack.col_join(R2).rank()==R2.rank()==23
        assert stack.col_join(T1[:34,:]*T1-B2.row_join(b2)).rank()==23
        print('two-step domain equals consecutive one-step domain:',s)
    print('PASS all local cut ranks and domains')


if __name__=='__main__':main()
