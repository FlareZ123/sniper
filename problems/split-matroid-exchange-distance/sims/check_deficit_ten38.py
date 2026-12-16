#!/usr/bin/env python3
"""Exact necessary-configuration exclusion for rank-three deficit ten.
Only integer set/bitset enumeration; no heuristic or solver. See the manuscript.
"""
from collections import Counter
from itertools import combinations
from math import comb

K = 10
ALL = (1 << 30) - 1
ROWS = tuple(frozenset(range(3*i, 3*i+3)) for i in range(K))


def mask(S):
    return sum(1 << p for p in S)


def bits(n):
    while n:
        lo = n & -n
        yield lo.bit_length()-1
        n -= lo


def scalar_cases():
    """All (k,a,b,q,w0,h) surviving the previous integer inequalities."""
    out = []
    for k in range(10, 13):  # k <= floor(19d/15) for d=10
        for b in range(6):
            a = 10-2*b
            q = k-a-b
            O = a+3*b
            if q < 0:
                continue
            for w0 in range(q//2+1):
                W = k-w0
                for h in range(1, W+1):
                    C = max((3*W+1)//2, W+h, 2*W-h)
                    Z = max(0, C-a)
                    v, r = divmod(Z, h)
                    if O >= C and h*comb(v,2)+r*v <= comb(b,2):
                        out.append((k,a,b,q,w0,h))
    assert out == [(10,2,4,4,2,6), (10,0,5,5,2,6),
                   (10,0,5,5,2,7), (11,0,5,6,3,6), (11,0,5,6,3,7)]
    # k=11: both orientations must have b=5, but c <= d-k+2a+b=4.
    return out


def source_families(kind):
    """Normalize zero-row hypergraph, attach the unique L-bearing pair to H."""
    if kind == 'A':
        b,a = 4,2
        Z0 = list(combinations(range(4),2))
        choices = list(combinations(range(6),2))
    elif kind == 'B6':
        b,a = 5,0
        Z0 = [(0,1,2),(0,3,4),(1,3),(1,4),(2,3),(2,4)]
        choices = [()]
    elif kind == 'B7':
        b,a = 5,0
        Z0 = [(0,1,2)] + [(i,j) for i in range(3) for j in range(3,5)]
        choices = [()]
    else:
        raise ValueError(kind)
    h = len(Z0)
    L = frozenset([3*i for i in range(b,b+a)] +
                  [3*i+t for i in range(b+a,K) for t in (0,1)])
    for quads in choices:
        Z = [list(z) for z in Z0]
        for i,j in enumerate(quads):
            Z[j].append(b+i)  # two singles' distinct outside pair-lines
        # Any two actual lines pair at most one common source row.
        used = [set() for _ in range(K)]
        for z in Z:
            for i in z:
                used[i].update(set(z)-{i})

        def attachments(j, att, maxtight):
            if j == h:
                yield tuple(att)
                return
            zz = set(Z[j])
            # Tight rows can be introduced in order, by relabeling them.
            for i in range(b,min(K,maxtight+2)):
                if i in zz or used[i] & zz:
                    continue
                if att.count(i) >= (1 if i < b+a else 2):
                    continue
                old = used[i].copy()
                used[i].update(zz)
                yield from attachments(j+1,att+[i],max(maxtight,i))
                used[i] = old

        for att in attachments(0,[],b+a-1):
            # Each zero row's 2 or 3 distinct pair-slots are canonically labeled.
            H = [set() for _ in range(h)]
            for i in range(b):
                js = [j for j,z in enumerate(Z) if i in z]
                for j,pair in zip(js,((0,1),(0,2),(1,2))):
                    H[j].update(3*i+t for t in pair)
            for i,j in enumerate(quads):
                H[j].update((3*(b+i)+1,3*(b+i)+2))
            count = Counter()
            for j,i in enumerate(att):
                pair = (0,1) if i < b+a else (count[i],2)
                count[i] += 1
                H[j].update(3*i+t for t in pair)
            lines = (L,) + tuple(frozenset(x) for x in H)
            if any(len(x&y)>1 for x,y in combinations(lines,2)):
                continue
            if any(R<=x for R in ROWS for x in lines):
                continue
            rr = [sum(len(R&x)==2 for x in lines) for R in ROWS]
            if min(rr)<1 or sum(comb(r,2) for r in rr)>comb(len(lines),2):
                continue
            yield lines


def candidates(lines):
    """Possible selected opposite non-L lines, represented by point sets.
    Shared: complete known source paired set plus possible singleton extras.
    Novel: just its six paired points, omitting any singleton points.
    A variant's cost counts extras on that shared source line.
    """
    L = lines[0]
    O = set(range(30))-L
    C = []
    for h,H in enumerate(lines[1:],1):
        poss = sorted(p for p in O-H
                      if all(len((H|{p})&J)<=1 for j,J in enumerate(lines) if j!=h)
                      and all(not R<=H|{p} for R in ROWS))
        for t in range(min(10-len(H),len(poss))+1):
            for extra in combinations(poss,t):
                X = H|set(extra)
                if any(len(X&J)>1 for j,J in enumerate(lines) if j!=h):
                    continue
                if any(R<=X for R in ROWS):
                    continue
                C.append((mask(X),h,t))
    for pts in combinations(sorted(O),5):
        X = frozenset(pts)
        if any(len(X&J)>1 for J in lines[1:]) or any(R<=X for R in ROWS):
            continue
        for p in sorted(L):
            Y = X|{p}
            if any(len(Y&J)>1 for J in lines[1:]) or any(R<=Y for R in ROWS):
                continue
            C.append((mask(Y),-1,0))
    return C


def target_families(C,kind,Ykind):
    h = 7 if Ykind=='B7' else 6
    budget = 4 if kind=='B7' else 1
    maxnov = 1 if kind=='B7' else 3
    large = 1 if Ykind=='B7' else 2
    big = sum(1<<i for i,(H,_,_) in enumerate(C) if H.bit_count()>=8)
    nov = sum(1<<i for i,(_,j,_) in enumerate(C) if j==-1)
    compat = [sum(1<<j for j in range(i+1,len(C)) if (H&C[j][0]).bit_count()<=1)
              for i,(H,_,_) in enumerate(C)]

    def rec(available,selected,cost,nv,nb):
        n = h-len(selected)
        if n==0:
            if nb>=large:
                yield tuple(C[i][0] for i in selected)
            return
        if nv==maxnov:
            available &= ~nov
        if available.bit_count()<n or nb+(available&big).bit_count()<large:
            return
        while available:
            lo = available & -available
            i = lo.bit_length()-1
            available -= lo
            H,j,e = C[i]
            v = int(j==-1)
            if cost+e<=budget and nv+v<=maxnov:
                yield from rec(available&compat[i],selected+(i,),cost+e,nv+v,
                               nb+int(H.bit_count()>=8))
            if available.bit_count()<n:
                return
    yield from rec((1<<len(C))-1,(),0,0,0)


def demand_pairs(lines):
    """Overapproximation: any two outsiders of different paired source rows."""
    out = set()
    for H in lines:
        outsiders = [next(iter(R-H)) for R in ROWS if len(H&R)==2]
        out.update(tuple(sorted(p)) for p in combinations(outsiders,2))
    return out


def target_zero_partitions(lines,H,Ykind,D):
    """Every opposite zero row must contain an X-witness demand pair.
    Enumerate all disjoint zero rows having required selected pair slots.
    No need to assign row indices, tight/single rows, or witness centers.
    """
    h = len(H)
    O = ALL ^ mask(lines[0])
    all_lines = tuple(H) + tuple(map(mask,lines))

    def basis(T):
        return all(T&ls!=T for ls in all_lines)

    def demand(T):
        return any(p in D for p in combinations(bits(T),2))

    full = {}
    for i,j,k in combinations(range(h),3):
        p,q,r = H[i]&H[j]&O, H[i]&H[k]&O, H[j]&H[k]&O
        if p and q and r:
            T = p|q|r
            if T.bit_count()==3 and basis(T) and demand(T):
                full[T] = (i,j,k)
    nf = 5 if Ykind=='B7' else 4
    if len(full)<nf:
        return
    partial = {}
    if Ykind=='B6':
        present = {p for x in H for p in combinations(bits(x&O),2)}
        for i,j in combinations(range(h),2):
            p = H[i]&H[j]&O
            if not p:
                continue
            for u in bits(H[i]&O&~p):
                for v in bits(H[j]&O&~p):
                    T = p|(1<<u)|(1<<v)
                    if T.bit_count()==3 and basis(T) and demand(T) and tuple(sorted((u,v))) not in present:
                        partial[T] = (i,j)
    # Each selected non-L H pairs exactly two zero rows in A; in B6/B7
    # the quads pair three zero rows, the triples pair two.
    maxcnt = [2 if Ykind=='A' or x.bit_count()<8 else 3 for x in H]
    count = [0]*h
    full = list(full.items())
    partial = list(partial.items())

    def accept(chosen):
        if any(c<2 for c in count):
            return
        if Ykind=='A':
            if any(c!=2 for c in count):
                return
        elif sum(c==3 for c in count)!=(2 if Ykind=='B6' else 1):
            return
        yield tuple(chosen)

    def rec(j,chosen,used):
        n = nf-len(chosen)
        if n==0:
            if Ykind!='B6':
                yield from accept(chosen)
            else:
                for T,I in partial:
                    if T&used or any(count[i]>=maxcnt[i] for i in I):
                        continue
                    for i in I: count[i]+=1
                    yield from accept(chosen+[T])
                    for i in I: count[i]-=1
            return
        if len(full)-j<n or sum(max(0,2-c) for c in count)>3*n+(2 if Ykind=='B6' else 0):
            return
        for idx in range(j,len(full)-n+1):
            T,I = full[idx]
            if T&used or any(count[i]>=maxcnt[i] for i in I):
                continue
            for i in I: count[i]+=1
            yield from rec(idx+1,chosen+[T],used|T)
            for i in I: count[i]-=1
    yield from rec(0,[],0)


def main():
    print('scalar cases:',scalar_cases())
    expected = {'A': (174,{'A':65274}),
                'B6':(3,{'A':1197,'B6':1197,'B7':944}),
                'B7':(11,{'B7':1420})}
    for kind in ('A','B6','B7'):
        nroots = 0
        totals = Counter()
        for lines in source_families(kind):
            nroots += 1
            C = candidates(lines)
            D = demand_pairs(lines)
            # Exchange endpoints to use B6 or B7 as source whenever present.
            for Ykind in ('A',) if kind=='A' else ('A','B6','B7'):
                for H in target_families(C,kind,Ykind):
                    totals[Ykind] += 1
                    for R in target_zero_partitions(lines,H,Ykind,D):
                        raise AssertionError(('SURVIVOR',kind,Ykind,lines,H,R))
        print(kind,nroots,dict(totals),'zero partitions: 0',flush=True)
        assert (nroots,dict(totals))==expected[kind]
    print('PASS: 188 normalized source families; no opposite zero-row partition')


if __name__=='__main__':
    main()
