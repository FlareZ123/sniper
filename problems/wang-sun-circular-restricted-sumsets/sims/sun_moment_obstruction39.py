"""Exact rational moment certificates for minimal even-cycle sumset failures.

No numerical optimization or tolerance: all linear and quadratic-span tests
are over Q. A successful certificate excludes an entire size profile over R.
The mathematical reductions and moment identities are in the manuscript.
"""
from fractions import Fraction as F
from itertools import product, combinations, combinations_with_replacement
from functools import lru_cache
from collections import Counter
import argparse


def mul(M,N):
    a,b,c,d=M; e,f,g,h=N
    return a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h


def matrix(d):
    return d,-1,d*(d-1),-d


def word(ds):
    M=(1,0,0,1)
    for d in ds:
        M=mul(M,matrix(d))
    return M


def trace(ds):
    a,b,c,d=word(ds)
    return a+d


def canonical(ds):
    rev=ds[::-1]
    return min(*(ds[i:]+ds[:i] for i in range(len(ds))),
               *(rev[i:]+rev[:i] for i in range(len(ds))))


def compositions(E,m):
    if m==1:
        yield (E,)
        return
    for a in range(1,E-m+2):
        for b in compositions(E-a,m-1):
            yield (a,)+b


def monomial(M):
    a,b,c,d=M
    return bool((a and d and not b and not c) or (b and c and not a and not d))


def profiles(E):
    """All remaining size profiles for a shortest counterexample of excess <= E.

    At most two larger lists already proved. No adjacent identical lists,
    so every binary-binary edge is flexible; no run of >=3 binary vertices.
    Forced-bit cut criterion prunes exactly the profiles it certifies.
    """
    seen=set(); survivors=set(); raw=0; zero=0
    for m in range(3,E+1):
        for c in compositions(E,m):
            for g in product(range(3),repeat=m):
                if (m+sum(g))%2:
                    continue
                raw+=1
                compressed=tuple(v for k in range(m) for v in (c[k]+1,)+(1,)*(g[k]%2))
                if trace(compressed):
                    continue
                ds=canonical(tuple(v for k in range(m) for v in (c[k]+1,)+(1,)*g[k]))
                if ds in seen:
                    continue
                seen.add(ds); zero+=1
                n=len(ds)
                cuts=[(i+1)%n for i in range(n) if ds[i]==ds[(i+1)%n]==1]
                if any(word(ds[i:]+ds[:i])[0] for i in cuts):
                    continue
                if cuts:
                    segs=[word(ds[i:j] if i<j else ds[i:]+ds[:j])
                          for i,j in zip(cuts,cuts[1:]+cuts[:1])]
                    if any(not monomial(M) for M in segs):
                        continue
                    if sum(bool(M[1]) for M in segs)%2==0:
                        continue
                survivors.add(ds)
    return sorted(survivors),raw,zero


class RowSpace:
    """Deterministic exact reduced-row basis, with explicit membership tests."""
    def __init__(self,n):
        self.n=n;self.rows={}
    def reduce(self,row):
        a=list(map(F,row))
        assert len(a)==self.n
        for p,r in sorted(self.rows.items()):
            c=a[p]
            if c:
                for j in range(p,self.n):
                    if r[j]:a[j]-=c*r[j]
        return a
    def add(self,row):
        a=self.reduce(row)
        p=next((i for i,x in enumerate(a) if x),None)
        if p is None:return False
        c=a[p];a=[x/c for x in a]
        for q,r in self.rows.items():
            c=r[p]
            if c:
                for j in range(p,self.n):
                    if a[j]:r[j]-=c*a[j]
        self.rows[p]=a
        return True
    def contains(self,row):
        return not any(self.reduce(row))
    def nullspace(self):
        free=[j for j in range(self.n) if j not in self.rows]
        basis=[]
        for j in free:
            v=[F(0)]*self.n;v[j]=F(1)
            for p,r in self.rows.items():v[p]=-r[j]
            basis.append(v)
        return basis


def shifted(e,*mods):
    a=list(e)
    for i,t in mods:a[i]+=t
    return tuple(a)


def moment_system(ds):
    n=len(ds)
    assert trace(ds)==0
    @lru_cache(None)
    def T(e):return trace(e)
    R=RowSpace(n)
    for i in range(n):
        row=[T(shifted(ds,(i,-1),(j,1))) for j in range(n)]
        assert sum(row)==n*T(shifted(ds,(i,-1)))
        R.add(row)
    K=R.nullspace();k=len(K)
    Q=list(combinations_with_replacement(range(k),2))
    V=RowSpace(n+1+len(Q))
    for i,j in combinations_with_replacement(range(n),2):
        e=shifted(ds,(i,-1),(j,-1))
        if min(e)<0:continue
        H=[[T(shifted(e,(p,1),(q,1))) for q in range(n)] for p in range(n)]
        # K columns are stored as vectors. G[p,q]=K_p^T H K_q.
        HK=[[sum(H[a][b]*vec[b] for b in range(n) if vec[b]) for a in range(n)] for vec in K]
        row=[]
        for p in range(n):
            if e[p]+2>ds[p]:
                den=(e[p]+1)*(e[p]+2)
                row.append(F(T(shifted(e,(p,2)))*(ds[p]+1),den))
            else:row.append(F(0))
        row.append(-T(e))
        row += [(1 if p==q else 2)*sum(K[p][a]*HK[q][a] for a in range(n) if K[p][a]) for p,q in Q]
        V.add(row)
    return V,K,Q


def coeffmul(x,y):
    return [x[i]*y[j]+(x[j]*y[i] if i!=j else 0)
            for i in range(len(x)) for j in range(i,len(x))]


def certificate(ds):
    n=len(ds);V,K,Q=moment_system(ds);ns=V.nullspace();f=len(ns)
    for j in range(n+1):
        if all(v[j]==0 for v in ns):
            return 'linear',j,f
    k=len(K);qidx={p:n+1+i for i,p in enumerate(Q)}
    def qrow(i,j):return [v[qidx[min(i,j),max(i,j)]] for v in ns]
    R=RowSpace(f*(f+1)//2)
    for a,b in combinations(range(k),2):
        for c,d in combinations(range(k),2):
            x=coeffmul(qrow(a,c),qrow(b,d));y=coeffmul(qrow(a,d),qrow(b,c))
            R.add([u-v for u,v in zip(x,y)])
    for j in range(n+1):
        z=[v[j] for v in ns]
        if R.contains(coeffmul(z,z)):
            return 'rank-one',j,f
    return 'unresolved',None,f


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-excess',type=int,default=8);ap.add_argument('--assert-complete',action='store_true');args=ap.parse_args()
    all_unresolved=[]
    for E in range(3,args.max_excess+1):
        P,raw,zero=profiles(E);cnt=Counter();unresolved=[]
        for ds in P:
            kind,j,f=certificate(ds);cnt[kind]+=1
            if kind=='unresolved':unresolved.append(ds)
            if kind=='rank-one':print('rank-one certificate',ds,'strict coordinate',j,'free',f,flush=True)
        print('excess',E,'raw',raw,'zero profiles',zero,'after forced cuts',len(P),'certificates',dict(cnt),flush=True)
        if unresolved:print('UNRESOLVED',unresolved,flush=True)
        all_unresolved.extend(unresolved)
    if args.assert_complete:assert not all_unresolved
    print('total unresolved',len(all_unresolved),flush=True)

if __name__=='__main__':main()
