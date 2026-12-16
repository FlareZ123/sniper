#!/usr/bin/env python3
"""Finite diagnostics for the normal-powerful-filtration conjugacy bound.

Uses the literal group tables/hom enumeration in check_core4.py.  The analytic
proof is not contingent on finite tests.  All arithmetic is exact.
"""
from collections import defaultdict
from itertools import combinations_with_replacement
from random import Random
from check_core4 import Group, cyclic, elementary, dihedral, homs, vp


def metacyclic(m, n, u):
    assert pow(u, n, m) == 1 % m
    return Group([(i,j) for i in range(m) for j in range(n)],
                 lambda x,y: ((x[0]+pow(u,x[1],m)*y[0])%m,(x[1]+y[1])%n),
                 [(1,0),(0,1)])


def mixed_dihedral(m, n):
    return Group([(i,j,k) for i in range(m) for j in range(n) for k in range(2)],
                 lambda x,y: ((x[0]+(-1)**x[2]*y[0])%m,(x[1]+y[1])%n,(x[2]+y[2])%2),
                 [(1,0,0),(0,1,0),(0,0,1)])


def power(H, x, a):
    y=0
    while a:
        if a&1:y=H.M[y][x]
        x=H.M[x][x];a//=2
    return y


def comm(H,x,y):
    return H.M[H.conj[x][y]][H.inv[y]]


def filtration(H,U,p):
    U=frozenset(U)
    assert all(H.M[x][y] in U for x in U for y in U)
    assert all(H.conj[h][x] in U for h in range(H.n) for x in U)
    q=p if p!=2 else 4
    Uq={power(H,x,q) for x in U}
    assert all(comm(H,x,y) in Uq for x in U for y in U)
    F=[U]
    while len(F[-1])>1:
        V=frozenset(power(H,x,p) for x in F[-1])
        assert len(V)<len(F[-1]) and V<=F[-1]
        assert all(H.M[x][y] in V for x in V for y in V)
        F.append(V)
    for i,X in enumerate(F):
        for j,Y in enumerate(F):
            Z=F[min(i+j+1,len(F)-1)]
            assert all(comm(H,x,y) in Z for x in X for y in Y)
    return F


def coset_labels(H,U):
    # The subgroups in the filtration are normal.
    return [min(H.M[h][u] for u in U) for h in range(H.n)]


def check_family(P,H,U,p):
    e=vp(P.n,p); assert p**e==P.n and e>=1
    a=len(P.gens); F=filtration(H,U,p)
    U_at=lambda i:F[min(i,len(F)-1)]
    D=[vp(len(X)//len(Y),p) for X,Y in zip(F,F[1:])]
    D_at=lambda i:D[i] if i<len(D) else 0
    d=D_at(0);assert D==sorted(D,reverse=True)
    maps=list(homs(P,H)); assert maps
    # Canonical quotient H-conjugacy orbits of tuples of generator images.
    labels={i:coset_labels(H,U_at(i)) for i in range(min(3*e,len(F)-1),len(F))}
    def label_at(i):return labels[min(i,len(F)-1)]
    def key(f,i):
        L=label_at(i)
        return min(tuple(L[H.conj[h][f[g]]] for g in P.gens) for h in range(H.n))
    strata=defaultdict(list)
    for f in maps:strata[key(f,3*e)].append(f)
    ksum=0; tests=0; nontrivial_corrections=0; branching=0
    for s in range(3*e,len(F)-1):
        A=U_at(s-e); B=U_at(s+1); C=U_at(s); Deep=U_at(s+e+1)
        assert all(comm(H,x,y) in Deep for x in A for y in A)
        roots={power(H,x,P.n):x for x in A}
        assert set(roots)==C
        K={x for x in A if power(H,x,P.n) in Deep}
        assert B<=K
        k=vp(len(K)//len(B),p)
        assert len(K)==len(B)*p**k
        assert k==sum(D_at(s-i)-D_at(s+i) for i in range(1,e+1))
        ksum+=k;branching+=bool(k)
        LS=label_at(s);LN=label_at(s+1)
        new=defaultdict(list)
        for fs in strata.values():
            f=fs[0]; target=tuple(LS[f[g]] for g in P.gens)
            represented=set(); actual=set()
            for gmap in fs:
                h=next(h for h in range(H.n) if tuple(LS[H.conj[h][gmap[g]]] for g in P.gens)==target)
                psi=tuple(H.conj[h][x] for x in gmap)
                delta=tuple(H.M[x][H.inv[y]] for x,y in zip(psi,f))
                assert set(delta)<=C
                w=0
                for x in delta:w=H.M[w][x]
                aroot=roots[w]
                corrected=tuple(H.conj[H.inv[aroot]][x] for x in psi)
                newdelta=tuple(H.M[x][H.inv[y]] for x,y in zip(corrected,f))
                assert set(newdelta)<=K
                nontrivial_corrections+=any(x not in B for x in delta) and all(x in B for x in newdelta)
                represented.add(tuple(LN[corrected[x]] for x in P.gens))
                ky=key(gmap,s+1);actual.add(ky);new[ky].append(gmap)
                tests+=1
            assert len(actual)<=len(represented)<=p**(a*k)
        assert len(new)<=len(strata)*p**(a*k)
        strata=new
    assert ksum<=e*(e+1)*d
    # At the end strata are actual H-conjugacy classes (or initial s>=end).
    sizes=[len(v) for v in strata.values()]
    assert 1 in sizes and all(p**vp(x,p)==x for x in sizes)
    assert (p-1)*vp(len(maps),p)+1<=len(sizes)
    B0=vp(H.n//len(U_at(0)),p)
    assert len(sizes)<=p**(a*(B0+(e*e+4*e)*d))
    return len(maps),len(sizes),tests,nontrivial_corrections,branching


def arithmetic_checks():
    rng=Random(4012);count=0
    for e in range(1,9):
        for _ in range(100):
            d=[rng.randrange(20) for _ in range(rng.randrange(1,50))]
            d.sort(reverse=True); D=lambda j:d[j] if j<len(d) else 0
            b=3*e+rng.randrange(5)
            S=sum(sum(D(s-i)-D(s+i) for i in range(1,e+1)) for s in range(b,len(d)+e+1))
            assert 0<=S<=e*(e+1)*d[0]
            count+=1
    carries=0
    for p in (2,3,5,7):
        for n in range(1,9):
            for ks in combinations_with_replacement(range(9),n):
                if ks[0]:continue
                assert (p-1)*vp(sum(p**k for k in ks),p)+1<=n
                carries+=1
        for v in range(1,20):
            ks=[0]*p+[j for j in range(1,v) for _ in range(p-1)]
            assert vp(sum(p**k for k in ks),p)==v and len(ks)==(p-1)*v+1
    return count,carries


def main():
    cases=[]
    for H,p,kind in [(cyclic(512),2,'all'),(dihedral(256),2,'rot'),
                     (metacyclic(128,2,65),2,'all'),(mixed_dihedral(64,4),2,'mixed'),
                     (cyclic(243),3,'all'),(metacyclic(243,3,82),3,'all')]:
        U=[i for i,x in enumerate(H.el) if kind=='all' or x[-1]==0]
        for P in ([cyclic(2),cyclic(4),elementary(2,2)] if p==2 else [cyclic(3),cyclic(9)]):
            z=check_family(P,H,U,p);cases.append(z)
            print('p',p,'source',P.n,'target',H.n,'normal powerful',len(U),'maps/classes/steps/corrections/branching',z,flush=True)
    print('TOTAL',len(cases),'cases',tuple(map(sum,zip(*cases))))
    print('Arithmetic windows/carry multisets',arithmetic_checks())

if __name__=='__main__':main()
