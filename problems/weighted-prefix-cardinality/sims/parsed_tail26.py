#!/usr/bin/env python3
"""Exact parsed-hole tag packing with asymmetric partial-tail completion."""
from collections import Counter, defaultdict
from itertools import combinations
import random
from extended_spine26 import ud, spine, prefix_free, pre, pack


def parse(w,S,H):
    tokens=[];hole='b'*H
    while w:
        t=next((x for x in S if w.startswith(x)),None)
        if t is None and w.startswith(hole):t=hole
        if t is None:
            assert len(set(w))==1 and (w[0]=='a' or len(w)<H)
            break
        tokens.append(t);w=w[len(t):]
    return tokens,w


def row(w,S,H):
    T,r=parse(w,S,H);h='b'*H
    I=[i for i,t in enumerate(T) if t==h]
    assert I
    i,j=I[0],I[-1]
    return ''.join(T[i:j+1]),tuple(reversed(T[:i])),tuple(''.join(T[j+1:])+r),r,len(I)


def gooddiff(x,y,S,H):
    if not pre(x,y):return True
    T,r=parse(''.join(y[len(x):]),S,H)
    return 'b'*H not in T


def construct(D,K,B):
    S=spine(K,B);H=B+1
    slices=defaultdict(list)
    for w in D-S:
        tag,L,R,r,count=row(w,S,H)
        slices[tag].append((w,L,R))
    if not prefix_free(slices):return None
    for rows in slices.values():
        for (w,L,R),(v,M,V) in combinations(rows,2):
            if (pre(L,M) or pre(M,L)) and (pre(R,V) or pre(V,R)):
                assert not gooddiff(R,V,S,H) or not gooddiff(V,R,S,H)
                return None
    out={s:s for s in S}
    for tag,rows in slices.items():out.update((w,tag+p) for w,p in pack(rows).items())
    assert len(set(out.values()))==len(D)
    assert prefix_free(set(out.values())|{'a'*K})
    assert all(Counter(w)==Counter(v) for w,v in out.items())
    return out


def main():
    rng=random.Random(262320);stats=Counter();witness=None
    for _ in range(6000):
        B=rng.randrange(2,6);H=B+1;rank=rng.randrange(1,6);K=rng.randrange(rank*H+5,rank*H+28)
        S=spine(K,B);D=set(S)
        for j in range(rng.randrange(8,24)):
            T=rng.choices(sorted(S),k=rng.randrange(8))+['b'*H]*rank
            rng.shuffle(T)
            w=''.join(T)+'b'*rng.randrange(H)
            if len(w)<=K and w not in D and ud(D|{w}):D.add(w)
        if D==S:continue
        rows=[row(w,S,H) for w in D-S]
        assert all(count==rank and not r.startswith('a') for tag,L,R,r,count in rows)
        P=construct(D,K,B);assert P is not None
        stats['nontrivial']+=1
        if any('b'*H in ''.join(R) for tag,L,R,r,count in rows):
            stats['literal_hole_in_exterior']+=1
            if rank>=2:stats['repeated_parsed_holes_and_crossing']+=1
            if witness is None and rank>=2 and not prefix_free(D):witness=K,B,rank,sorted(D-S),{w:P[w] for w in D-S}
        if any(r for tag,L,R,r,count in rows):stats['nonempty_b_residual']+=1
    print(dict(stats));print('witness',witness)

if __name__=='__main__':main()
