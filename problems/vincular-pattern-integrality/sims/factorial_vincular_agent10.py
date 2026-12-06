#!/usr/bin/env python3
"""Exact diagnostics for permutation-coded modular vincular obstructions."""
from itertools import product
from math import factorial
from random import Random

# Ordinary categories: left 0..3, right 4..7, common payload 8.
# Anchor symbols have category -1. A distinct integer key supplies the
# relative value order within the payload category.

def parameters(m):
    p = 2
    while factorial(p) < m:
        p += 1
    return p, p + 2, 2 * p + 12


def rank_perm(vals):
    if len(set(vals)) != len(vals):
        return None
    n = len(vals)
    return sum(sum(b < a for b in vals[i+1:]) * factorial(n-i-1)
               for i, a in enumerate(vals))


def unrank_perm(p, v):
    assert 0 <= v < factorial(p)
    pool = list(range(p))
    out = []
    for i in range(p-1, -1, -1):
        q, v = divmod(v, factorial(i))
        out.append(pool.pop(q))
    return out


def state(w, side):
    lo = 4 * side
    marker = None
    for c, _ in w:
        if lo <= c < lo + 4:
            marker = c - lo
        elif c != 8:
            return None
    return marker


def active(w, side, m):
    lo = 4 * side
    c = w[0][0] - lo
    if not 0 <= c < 4 or w[-1][0] != lo + ((c+1) % 4):
        return None
    if any(v[0] != 8 for v in w[1:-1]):
        return None
    x = rank_perm([v[1] for v in w[1:-1]])
    return (c, x) if x is not None and x < m else None


def sigma(i, j):
    return (-1)**(i+j) if i//2 == j//2 else 0


def df(i, j):
    return int((i,j)==(0,0)) - int((i,j)==(0,2))


def db(i, j):
    return int((i,j)==(0,2)) - int((i,j)==(2,2))


def phi(e, j):
    if e is None or j is None:
        return 0
    i, x = e
    return sum(sigma(i,b)*x+df(i,b) for b in range(j))


def psi(p, i):
    if p is None or i is None:
        return 0
    j, y = p
    return sum(-sigma(a,j)*y+db(a,j) for a in range(i))


def windows(word, m, side):
    p,k,_ = parameters(m)
    return [(active(word[i:i+k],side,m),
             state(word[i:i+k-1],side),state(word[i+1:i+k],side))
            for i in range(max(0,len(word)-k+1))]


def residue(e, p, m):
    a, il, ir = e
    b, jl, jr = p
    return (phi(a,jr)-phi(a,jl)+psi(b,ir)-psi(b,il)) % m


def doubled_span(word,m):
    """Returns m times the span value (word has end anchor symbols)."""
    L,R = windows(word,m,0),windows(word,m,1)
    return sum(residue(e,p,m) for i,e in enumerate(L) for p in R[i+1:])


def raw_target(i,j,x,y):
    return sigma(i,j)*(x-y)+df(i,j)+db(i,j)


def zone(side,i,x,m,H):
    p,_,_ = parameters(m)
    lo=4*side
    # Disjoint payload bands on opposite sides, same rank order in each.
    return [(lo+i,0)]*H+[(8,side*p+a) for a in unrank_perm(p,x)]+[(lo+(i+1)%4,0)]*H


def period(side, labels,m,H):
    p,_,_ = parameters(m)
    lo=4*side
    out=[]
    for i,x in enumerate(labels):
        out.extend([(lo+i,0)]*H)
        out.extend((8,side*p+a) for a in unrank_perm(p,x))
    out.extend([(lo,0)]*H)
    return out


def cross(L,R,m):
    a=windows(L,m,0); b=windows(R,m,1)
    return sum(residue(e,p,m) for e in a for p in b)


def cross_nonzero(L,R,m):
    a=windows(L,m,0); b=windows(R,m,1)
    return [(i,j,residue(e,p,m)) for i,e in enumerate(a)
            for j,p in enumerate(b) if residue(e,p,m)]


def literal_symbols(word, anchors):
    """Classify actual distinct integer ranks via the eight anchor cuts."""
    aset=set(anchors)
    return [(-1,x) if x in aset else (sum(a<x for a in anchors),x)
            for x in word]


def realize_symbols(symbols):
    """Turn categories/bands into distinct actual ranks plus eight anchors.
    Occurrences of each band are decreasing in position; anchors are cuts.
    """
    keys=[(2*c,v,-i) for i,(c,v) in enumerate(symbols)]
    cuts=[(2*c+1,0,0) for c in range(8)]
    rank={key:i for i,key in enumerate(sorted(keys+cuts))}
    return [rank[key] for key in keys],[rank[key] for key in cuts]


def main():
    rng=Random(20261206)
    parity=zone_count=period_count=literal_count=permutation_count=0
    for m in (2,3,4,5,7,11,16,23,101,1000,10**12):
        p,k,D=parameters(m)
        # Arbitrary repeated category words; perturb payload values to make
        # the literal ranks distinct. The path always has anchor endpoints.
        for _ in range(250):
            s=[(rng.randrange(9),rng.randrange(100)) for __ in range(rng.randrange(1,35))]
            ranks,anc=realize_symbols(s)
            path=literal_symbols([anc[6]]+ranks+[anc[7]],anc)
            assert doubled_span(path,m)%m==0,(m,path)
            parity+=1
        # All pair labels for modest m, exact random labels otherwise.
        if m<=11:
            xy=list(product(range(m),repeat=2))
        else:
            xy=[(rng.randrange(m),rng.randrange(m)) for _ in range(80)]
        H=k+1
        for i,j in product(range(4),repeat=2):
            for x,y in xy:
                L=zone(0,i,x,m,H); R=zone(1,j,y,m,H)
                found=cross_nonzero(L,R,m)
                v=raw_target(i,j,x,y)%m
                assert found==([(H-1,H-1,v)] if v else []),(m,i,j,x,y,found,v)
                zone_count+=1
        for _ in range(30):
            x=[rng.randrange(m) for __ in range(4)]
            y=[rng.randrange(m) for __ in range(4)]
            L=period(0,x,m,H); R=period(1,y,m,H)
            total=sum(raw_target(i,j,x[i],y[j])%m for i,j in product(range(4),repeat=2))
            assert total%m==0
            assert cross(L,R,m)==total
            period_count+=1
            # Check classification and the cross count after realization as
            # actual distinct ranks (shared payload category, disjoint bands).
            ranks,anc=realize_symbols(L+R)
            l=literal_symbols(ranks[:len(L)],anc); r=literal_symbols(ranks[len(L):],anc)
            assert cross(l,r,m)==total
            literal_count+=1
        for _ in range(100):
            x=rng.randrange(m)
            assert rank_perm(unrank_perm(p,x))==x
            permutation_count+=1
        print('m',m,'payload',p,'D',D,flush=True)
    print('PASS',parity,'arbitrary literal parity;',zone_count,'exact zone costs;',period_count,'period identities;',literal_count,'distinct-rank realizations;',permutation_count,'rank roundtrips',flush=True)

if __name__ == '__main__':
    main()
