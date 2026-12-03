"""Exact rational capacity functional for common-missed-base incidences.
The deficit k is fixed; duplicate_partition is an ordered partition of labels
into nonempty duplicate-row groups. The default has distinct duplicate rows.
All arithmetic exact; no solver required.
"""
from fractions import Fraction as F
from itertools import combinations, product, permutations
from math import prod

def subsets(S):
    S=tuple(S)
    for t in range(len(S)+1):yield from combinations(S,t)

def groupings(S):
    """All partitions of arbitrary subsets into blocks of size >=2."""
    S=tuple(S)
    if not S:
        yield ();return
    x,*rest=S
    yield from groupings(rest)
    for T in subsets(rest):
        if not T:continue
        for tail in groupings(tuple(z for z in rest if z not in T)):
            yield ((x,)+T,)+tail

def falling(n,j):
    return prod(range(n-j+1,n+1)) if 0<=j<=n else 0

def capacity(s,k,duplicate_partition=None):
    labels=tuple(range(k))
    if duplicate_partition is None:duplicate_partition=[(i,) for i in labels]
    D=tuple(frozenset(g) for g in duplicate_partition)
    assert sorted(x for g in D for x in g)==list(labels)
    v=len(D);nreg=s-1-v;assert nreg>=k
    E=tuple(range(v))
    out=[F(0)]*k
    for groups in groupings(labels):
        j=len(groups);P=frozenset(x for g in groups for x in g);h=len(P)-j
        rem=tuple(x for x in labels if x not in P)
        q=s-len(P)
        for a in product((-1,)+E,repeat=j):
            used=tuple(i for i in a if i!=-1)
            if len(set(used))!=len(used):continue
            u=a.count(-1);coef=falling(nreg,u)
            coef*=prod(2**len(D[i]&frozenset(g)) for i,g in zip(a,groups) if i!=-1)
            if not coef:continue
            cnt=0
            for J in subsets(rem):
                S=P|frozenset(J);Q=s-len(S)
                term=Q**(nreg-u)*prod(Q-len(D[i]&S) for i in E if i not in used)
                cnt+=(-1)**len(J)*term
            out[h]+= F(coef*cnt*s) if h==0 else F(coef*cnt,q**(h-1))
    return out

def explicit(s,k,duplicate_partition=None):
    labels=tuple(range(k));rows=tuple(range(s-1))
    if duplicate_partition is None:duplicate_partition=[(i,) for i in labels]
    D=tuple(frozenset(g) for g in duplicate_partition)
    D+=tuple(frozenset() for _ in range(s-1-len(D)))
    out=[F(0)]*k
    for groups in groupings(labels):
        j=len(groups);P=frozenset(x for g in groups for x in g);h=len(P)-j
        rem=tuple(x for x in labels if x not in P)
        for a in permutations(rows,j):
            coef=prod(2**len(D[i]&frozenset(g)) for i,g in zip(a,groups))
            cnt=0
            for J in subsets(rem):
                S=P|frozenset(J);Q=s-len(S)
                cnt+=(-1)**len(J)*prod(Q-len(D[i]&S) for i in rows if i not in a)
            out[h]+=F(coef*cnt*s) if h==0 else F(coef*cnt,(s-len(P))**(h-1))
    return out

if __name__=='__main__':
    for k in range(1,7):
        for s in [2*k+1,2*k+2]:
            for D in [None,[tuple(range(k))]]:
                assert capacity(s,k,D)==explicit(s,k,D)
    print('24 compressed vs explicit exact rational vectors PASS')
    from importlib.machinery import SourceFileLoader
    path=SourceFileLoader('path',str(__import__('pathlib').Path(__file__).with_name('punctured-parity-path-agent22.py'))).load_module()
    for s in range(10,26):
        L=sum(capacity(s,4));N=path.deficit_four_closed(s)
        # Solver-free evaluator returns five components.
        if not isinstance(N,int): N=sum(N)
        assert N>=L
        # All discrepancy comes from triple one-label projection correction.
        r=s-4;x=r-1;Q=r+1
        ds=(3*x*x+4,x*x+4,2*x*x) if r%2==0 else (x**3+4*x,4*x,x**3)
        delta=F(4*(s-5)*ds[0]+24*ds[1]+4*ds[2],Q)
        assert N-L==delta,(s,N-L,delta)
    print('16 full deficit-four exact formula minus capacity identities PASS')
    for k in [3,4,5,6,7]:
        s=100
        L=sum(capacity(s,k))
        print('k=',k,'s=100 normalized capacity=',float(L/F(s**s)))
