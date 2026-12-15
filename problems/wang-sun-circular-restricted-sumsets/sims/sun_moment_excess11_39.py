"""Exact excess-ten/eleven certificate, extending sun_moment_obstruction39.

All calculations are integer or rational. The palette census is scale-free:
the moment constraints force AP3 lists with a common nonzero step.
"""
import argparse
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from itertools import product, combinations
from math import comb
from sun_moment_obstruction39 import (
    F, mul, matrix, word, trace, canonical, compositions, monomial,
    profiles, moment_system, RowSpace, coeffmul,
)

EXCEPTIONS=(
    (1,2)*10,
    (1,2,1,2,1,2,1,2,1,2,1,2,1,2,2,1,2,2),
    (1,2,1,2,1,2,1,2,1,2,2,1,2,1,2,1,2,2),
    (1,2,1,2,1,2,2,1,2,2,1,2,2,1,2,2),
)
EXPECTED_AP=((20706,11),(2368,11),(2208,11),(336,12))


def profiles_fast(E):
    """Enumerate exactly the same residual profiles as profiles(E)."""
    seen=set(); raw=0; compressed_count=0
    for m in range(3,E+1):
        raw += comb(E-1,m-1)*(3**m+(-1)**m)//2
        for c in compositions(E,m):
            if c != min(c[i:]+c[:i] for i in range(m)):
                continue
            for g in product(range(2),repeat=m):
                if (m+sum(g))%2:
                    continue
                if any(c[i:]+c[:i]==c and g[i:]+g[:i]<g for i in range(1,m)):
                    continue
                ds=tuple(v for k in range(m) for v in (c[k]+1,)+(1,)*g[k])
                if trace(ds):
                    continue
                compressed_count+=1
                idx=0; possible=[]
                for k in range(m):
                    idx+=1
                    if g[k]:
                        idx+=1
                        continue
                    A=word(ds[idx:]+ds[:idx]); U=matrix(1)
                    if mul(mul(U,A),U)[0]==0:
                        possible.append(k)
                for b in product(range(2),repeat=len(possible)):
                    gg=list(g)
                    for k,v in zip(possible,b):
                        gg[k]=2*v
                    D=canonical(tuple(v for k in range(m) for v in (c[k]+1,)+(1,)*gg[k]))
                    if D in seen:
                        continue
                    n=len(D)
                    cuts=[(i+1)%n for i in range(n) if D[i]==D[(i+1)%n]==1]
                    if cuts:
                        if any(word(D[i:]+D[:i])[0] for i in cuts):
                            continue
                        segs=[word(D[i:j] if i<j else D[i:]+D[:j])
                              for i,j in zip(cuts,cuts[1:]+cuts[:1])]
                        if any(not monomial(M) for M in segs):
                            continue
                        if sum(bool(M[1]) for M in segs)%2==0:
                            continue
                    seen.add(D)
    return sorted(seen),raw,compressed_count


def faster_certificate(ds):
    n=len(ds);V,K,Q=moment_system(ds);ns=V.nullspace();f=len(ns)
    for j in range(n+1):
        if all(v[j]==0 for v in ns):
            return 'linear',j,f
    k=len(K);qidx={p:n+1+i for i,p in enumerate(Q)}
    def qrow(i,j):
        return [v[qidx[min(i,j),max(i,j)]] for v in ns]
    qr={(i,j):qrow(i,j) for i in range(k) for j in range(k)}
    R=RowSpace(f*(f+1)//2)
    squares=[coeffmul([v[j] for v in ns],[v[j] for v in ns])
             for j in range(n+1)]
    for a,b in combinations(range(k),2):
        for c,d in combinations(range(k),2):
            x=coeffmul(qr[a,c],qr[b,d]);y=coeffmul(qr[a,d],qr[b,c])
            if R.add([u-v for u,v in zip(x,y)]):
                for j,sq in enumerate(squares):
                    if R.contains(sq):
                        return 'rank-one',j,f
    return 'unresolved',None,f


def task(ds):
    return ds,faster_certificate(ds)


def verify_geometry_relations(ds):
    """Check all rational linear identities used in the analytic AP reduction."""
    n=len(ds)
    assert ds in EXCEPTIONS and ds[:3]==(1,2,1)
    assert trace(ds)==0
    # Every single flexible cut or double cut at a ternary with equal
    # incident palettes has a nonzero leading coefficient.
    assert all(word(ds[i:]+ds[:i])[0] for i in range(n))
    assert all(word(ds[i+1:]+ds[:i])[1] for i in range(n) if ds[i]==2)
    V,K,Q=moment_system(ds)
    for v in V.nullspace():
        y=v[1]; x=v[0]
        if ds != EXCEPTIONS[-1]:
            assert all(v[i]==y for i,d in enumerate(ds) if d==2)
            assert v[0]+v[2]==F(15,8)*y
        else:
            assert v[2]==F(27,8)*y-2*x
            assert v[3]==y
            for i,d in enumerate(ds):
                if d==1 and i!=2:
                    assert v[i]==x
                if d==2 and i not in (1,3):
                    assert v[i]==F(8,3)*x-3*y


def continuations(P):
    a,b=P
    assert 1<=b-a<=2
    for x in range(b-2,a+1):
        A=(x,x+1,x+2)
        for Q in combinations(A,2):
            if Q!=P:
                yield A,Q


def palettes(ds):
    """All normalized cyclic palette walks under the forced AP geometry."""
    assert ds[0]==1 and all(d in (1,2) for d in ds)
    n=len(ds);A=[None]*n
    for P0 in ((0,1),(0,2)):
        A[0]=P0
        def walk(i,P):
            if i==n:
                if P==P0 and A[-1]!=P0:
                    yield tuple(A)
                return
            if ds[i]==1:
                if P==A[i-1]:
                    return
                A[i]=P
                yield from walk(i+1,P)
            else:
                for X,Q in continuations(P):
                    if X==A[i-1]:
                        continue
                    A[i]=X
                    yield from walk(i+1,Q)
        yield from walk(1,P0)


def restricted_count(A):
    """Exact bitset DP, allowing arbitrary integer offsets in each list."""
    T=0
    for a in A[0]:
        prev={a:1<<(a-A[0][0])}
        for L in A[1:]:
            cur={}
            for b in L:
                m=0
                for p,v in prev.items():
                    if p!=b:
                        m|=v
                cur[b]=m<<(b-L[0])
            prev=cur
        for b,v in prev.items():
            if b!=a:
                T|=v
    return T.bit_count()


def verify_ap(ds):
    verify_geometry_relations(ds)
    count=0;mini=1000
    for A in palettes(ds):
        v=restricted_count(A)
        count+=1;mini=min(mini,v)
        assert v>=sum(ds)-len(ds)+1,(ds,A,v)
    return count,mini


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--workers',type=int,default=4)
    parser.add_argument('--min-excess',type=int,default=10)
    parser.add_argument('--max-excess',type=int,default=11)
    parser.add_argument('--cross-check',action='store_true')
    a=parser.parse_args()
    if a.cross_check:
        for E in range(3,10):
            assert profiles_fast(E)[0]==profiles(E)[0]
    for E in range(a.min_excess,a.max_excess+1):
        P,raw,c=profiles_fast(E)
        print('excess',E,'raw profiles',raw,'compressed zero',c,'residual',len(P),flush=True)
        stats=Counter();unresolved=[]
        with ProcessPoolExecutor(max_workers=a.workers) as executor:
            for i,(ds,r) in enumerate(executor.map(task,P,chunksize=1)):
                stats[r[0]]+=1
                if r[0]=='unresolved':
                    unresolved.append(ds)
                if (i+1)%50==0:
                    print('certified',i+1,'of',len(P),dict(stats),flush=True)
        print('exact moment certificates',dict(stats),flush=True)
        if E==10:
            assert len(P)==283 and stats==Counter({'linear':198,'rank-one':81,'unresolved':4})
            assert set(unresolved)==set(EXCEPTIONS)
            for ds,expect in zip(EXCEPTIONS,EXPECTED_AP):
                got=verify_ap(ds)
                assert got==expect,(ds,got,expect)
                print('AP palette certificate',ds,'walks',got[0],'minimum',got[1],flush=True)
            unresolved=[]
        if E==11:
            assert len(P)==39 and stats==Counter({'linear':39})
        assert not unresolved,unresolved
        print('COMPLETE excess',E,flush=True)


if __name__=='__main__':
    main()
