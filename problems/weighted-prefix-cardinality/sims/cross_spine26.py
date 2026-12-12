#!/usr/bin/env python3
"""Exact constructor for strict cross-comparable rectangles."""
from collections import defaultdict, Counter
from itertools import combinations
from extended_spine26 import ud, prefix_free, spine, pre
import random


def first_hole(w, S, H):
    U=[]
    while not w.startswith('b'*H):
        x=next((x for x in S if w.startswith(x)),None)
        assert x is not None
        U.append(x);w=w[len(x):]
    return tuple(reversed(U)), tuple(w[H:])


def proper_prefix(x,y):
    return len(x)<len(y) and pre(x,y)


def strict_cross(x,y,H):
    _,L,R=x;_,M,V=y
    if not ((pre(L,M) or pre(M,L)) and (pre(R,V) or pre(V,R))):
        return True
    return ((proper_prefix(L,M) and proper_prefix(V,R) and R[len(V):len(V)+H]==tuple('b'*H)) or
            (proper_prefix(M,L) and proper_prefix(R,V) and V[len(R):len(R)+H]==tuple('b'*H)))


def cross_pack(rows,H):
    if not rows:return {}
    if len(rows)==1:
        w,L,R=rows[0];return {w:''.join(L+R)}
    if all(r[1] for r in rows):
        dim=1
    elif all(r[2] for r in rows):
        dim=2
    else:
        left=[r for r in rows if r[1]]
        right=[r for r in rows if not r[1]]
        assert left and right
        assert all(''.join(R).startswith('b'*H) for _,_,R in right)
        out=cross_pack(left,H)
        out.update((w,''.join(R)) for w,_,R in right)
        return out
    groups=defaultdict(list)
    for w,L,R in rows:
        if dim==1:groups[L[0]].append((w,L[1:],R))
        else:groups[R[0]].append((w,L,R[1:]))
    return {w:x+p for x,g in groups.items() for w,p in cross_pack(g,H).items()}


def construct(D,K,B):
    H=B+1;S=spine(K,B)
    assert S<=D and all('b' in w and len(w)<=K and w.count('b')<=2*H for w in D)
    rows=[(w,*first_hole(w,S,H)) for w in sorted(D-S)]
    assert all(strict_cross(x,y,H) for x,y in combinations(rows,2)), (D-S,rows)
    M=cross_pack(rows,H)
    P={w:'b'*H+v for w,v in M.items()};P.update((w,w) for w in S)
    assert len(set(P.values()))==len(D)
    assert prefix_free(set(P.values())|{'a'*K})
    assert all(Counter(w)==Counter(v) for w,v in P.items())
    return P,rows


def main():
    rng=random.Random(262220);stats=Counter();witness=None
    for trial in range(5000):
        B=rng.choice([2,3,4,5]);H=B+1;K=rng.randrange(2*H+3,4*H+10)
        S=spine(K,B);D=set(S)
        for _ in range(rng.randrange(6,24)):
            if rng.randrange(3)==0:
                w='b'*H+'a'*rng.randrange(6)+'b'*H+'a'*rng.randrange(6)
            else:
                left=''.join(rng.choices(sorted(S),k=rng.randrange(3)))
                bmax=H-left.count('b')
                if bmax<0:continue
                right=list('a'*rng.randrange(7)+'b'*rng.randrange(bmax+1));rng.shuffle(right)
                w=left+'b'*H+''.join(right)
            if len(w)<=K and w.count('b')<=2*H and w not in D and ud(D|{w}):D.add(w)
        P,rows=construct(D,K,B)
        stats['tested']+=1
        stats['nontrivial']+=D!=S
        crosses=[(x,y) for x,y in combinations(rows,2) if (pre(x[1],y[1]) or pre(y[1],x[1])) and (pre(x[2],y[2]) or pre(y[2],x[2]))]
        if crosses:
            stats['strict_cross_cases']+=1
            stats['strict_cross_pairs']+=len(crosses)
            if witness is None:
                witness=(K,B,sorted(D-S),crosses,{w:P[w] for w in D-S})
        if any('b'*H in ''.join(R) for _,_,R in rows):stats['repeated_disjoint_hole']+=1
    print(dict(stats));print(witness)

if __name__=='__main__':main()
