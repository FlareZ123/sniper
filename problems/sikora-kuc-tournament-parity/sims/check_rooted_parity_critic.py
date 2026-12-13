"""Exact GF(2) rank diagnostics for the rooted-block joint-law theorem.
No sampling, dependencies beyond Python stdlib, or floating point.
"""
from itertools import combinations
from fractions import Fraction
from math import comb


def rank(rows):
    pivots = {}
    for x in rows:
        while x:
            j = x.bit_length() - 1
            if j in pivots:
                x ^= pivots[j]
            else:
                pivots[j] = x
                break
    return len(pivots)


def joint_probability(sets):
    # All edge variables toggle the increasing-order reference orientation.
    # Rank of augmented system detects inconsistent target parities.
    universe = sorted(set().union(*sets))
    edges = {e:i for i,e in enumerate(combinations(universe,2))}
    rows, augmented = [], []
    for S in sets:
        c = ((len(S)-1)//2) % 2
        for x in S:
            row = sum(1 << edges[tuple(sorted((x,y)))] for y in S if y != x)
            rhs = c ^ (sum(x < y for y in S) % 2)
            rows.append(row)
            augmented.append(row | (rhs << len(edges)))
    k = rank(rows)
    return Fraction(1,1 << k) if rank(augmented)==k else Fraction(0)


def components_and_bipartite(v, edges):
    adj = [[] for _ in range(v)]
    for i,j in edges:
        adj[i].append(j); adj[j].append(i)
    color = {}; c=0; bip=True
    for i in range(v):
        if i in color:
            continue
        c+=1; color[i]=0; todo=[i]
        while todo:
            x=todo.pop()
            for y in adj[x]:
                if y not in color:
                    color[y]=1-color[x]; todo.append(y)
                elif color[y]==color[x]:
                    bip=False
    return c,bip


def block_cases():
    checked=0
    for w in (1,3,5):
        for r in (1,2,3):
            W=set(range(w)); m=w+2*r
            for v in range(2,6):
                blocks=[set(range(w+i*r,w+(i+1)*r)) for i in range(v)]
                pairs=list(combinations(range(v),2))
                for mask in range(1,1 << len(pairs)):
                    H=[x for j,x in enumerate(pairs) if (mask>>j)&1]
                    c,bip=components_and_bipartite(v,H)
                    beta=len(H)-v+c
                    exponent=(m-1)*len(H)-w*beta+(0 if bip else w-1)
                    want=Fraction(0) if r%2 and not bip else Fraction(1,1 << exponent)
                    got=joint_probability([W|blocks[i]|blocks[j] for i,j in H])
                    assert got==want,(w,r,v,H,got,want)
                    checked+=1
    return checked


def triple_cases():
    checked=0
    for m in (3,5,7,9):
        for w in range(m+1):
            for x in range(m-w+1):
                for y in range(m-w-x+1):
                    for z in range(m-w-max(x,y)+1):
                        counts=(w,x,y,z,m-w-x-y,m-w-x-z,m-w-y-z)
                        memberships=(7,3,5,6,1,2,4)
                        S=[set() for _ in range(3)]; pos=0
                        for n,mask in zip(counts,memberships):
                            assert n>=0
                            for i in range(3):
                                if mask & (1<<i): S[i].update(range(pos,pos+n))
                            pos+=n
                        if len({frozenset(s) for s in S})!=3:
                            continue
                        p=Fraction(1,1<<(m-1))
                        if any(counts[4:]):
                            want=p**3
                        else:
                            assert x==y==z and x>0
                            want=(0 if x%2 else 2)*p**3
                        got=joint_probability(S)
                        assert got==want,(m,counts,got,want)
                        checked+=1
    return checked


def k4_triangle_cases():
    # No three triangles of K4 can all be cyclic, despite pair independence.
    pairs=list(combinations(range(4),2)); triples=list(combinations(range(4),3))
    counts=[0,0,0,0]
    for mask in range(1<<len(pairs)):
        arcs={e:bool(mask&(1<<i)) for i,e in enumerate(pairs)}
        def arc(x,y):
            return arcs[x,y] if x<y else not arcs[y,x]
        X=sum(all(sum(arc(x,y) for y in t if x!=y)==1 for x in t) for t in triples)
        for j in range(4): counts[j]+=comb(X,j)
    assert counts==[64,64,24,0],counts
    return counts


if __name__=='__main__':
    print('rooted block graphs:',block_cases())
    print('all distinct equal-size triple Venn patterns:',triple_cases())
    print('K4 cycle factorial counts over 64 orientations:',k4_triangle_cases())
