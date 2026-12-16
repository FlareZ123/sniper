#!/usr/bin/env python3
"""Independent row-once construction, literal strict S/C2/C3 check.
All rows are lexicographic unordered pairs of zero-based columns."""
from itertools import combinations
from math import comb

W5 = [((0,2),(1,3)), ((2,1),(3,3)), ((4,0),(5,4)), ((6,2),(8,0)), ((7,1),(9,2))]

def check(n, E, row_once=False):
    R = list(combinations(range(n), 2))
    masks = [(1<<i)|(1<<j) for i,j in R]
    halves = [x for e in E for x in e]
    assert len(set(halves)) == len(halves)
    if row_once:
        assert len({r for r,c in halves}) == len(halves)
    for r,c in halves:
        assert 0<=r<len(R) and 0<=c<n and not (masks[r]>>c&1)
        masks[r] |= 1<<c
    # incidence bitset per column: exact witness-row enumeration in parallel
    column = [0]*n
    for r,M in enumerate(masks):
        while M:
            b = M & -M; M ^= b
            column[b.bit_length()-1] |= 1<<r
    for (r,j),(s,q) in E:
        assert r != s and j != q
        assert not (masks[r]>>q&1 and masks[s]>>j&1), ('C2',r,j,s,q)
        common = masks[r]&masks[s]&~((1<<j)|(1<<q))
        rows = column[j]&column[q]&~((1<<r)|(1<<s))
        while common:
            b = common & -common; common ^= b
            l = b.bit_length()-1
            assert not (rows&column[l]), ('C3',r,j,s,q,l)
    return len(R), len(E)

def row_once(n):
    if n==5:
        return W5[:]
    assert n>=6
    R = list(combinations(range(n),2)); m=len(R)
    d,r = divmod(n,3)
    sizes = [d+(i<r) for i in range(3)]
    blocks = [tuple(range(sum(sizes[:i]),sum(sizes[:i+1]))) for i in range(3)]
    b = {v:i for i,B in enumerate(blocks) for v in B}
    # type i means blocks i and (i+1)%3, missing (i+2)%3.
    types = [[],[],[]]
    for i,(u,v) in enumerate(R):
        a,c = b[u],b[v]
        k = a if a==c or c==(a+1)%3 else c
        types[k].append(i)
    if m%2:
        # drop a cross row of type AB, never an internal forced row.
        types[0].remove(next(i for i in types[0] if b[R[i][0]] != b[R[i][1]]))
    counts = list(map(len,types)); k=m//2
    assert sum(counts)==2*k and max(counts)<=k
    buckets={}
    for a in range(3):
        partners = [c for c in range(3) if c!=a]
        needs = {c:k-counts[3-a-c] for c in partners}
        allowed={}
        for i in types[a]:
            allowed[i] = {c for c in partners if any(j not in R[i] for j in blocks[(c+2)%3])}
            assert allowed[i]
        for c in partners:
            buckets[a,c] = [i for i in types[a] if allowed[i]=={c}]
            assert len(buckets[a,c])<=needs[c]
        free = [i for i in types[a] if len(allowed[i])==2]
        for c in partners:
            z=needs[c]-len(buckets[a,c]); buckets[a,c].extend(free[:z]); del free[:z]
        assert not free
    E=[]
    for a,c in combinations(range(3),2):
        assert len(buckets[a,c])==len(buckets[c,a])
        for i,j in zip(buckets[a,c],buckets[c,a]):
            p=next(x for x in blocks[(c+2)%3] if x not in R[i])
            q=next(x for x in blocks[(a+2)%3] if x not in R[j])
            E.append(((i,p),(j,q)))
    return E

PATCH = [((0,4,3),(1,5,7)),((1,7,4),(3,5,2)),((0,6,5),(1,7,0)),((0,4,6),(1,5,2)),((0,6,3),(2,4,7)),((1,4,0),(3,7,6)),((2,6,5),(3,7,1)),((0,6,4),(2,4,1)),((0,7,2),(2,6,4)),((1,7,2),(3,5,6))]

def cyclic(t, extended=False):
    R=list(combinations(range(4*t),2)); index={p:i for i,p in enumerate(R)}
    def cell(u,v,c): return (index[tuple(sorted((u,v)))],c)
    E=[]
    for a in range(0,4*t,4):
        E.extend([(cell(a,a+1,a+2),cell(a,a+2,a+3)),(cell(a+1,a+3,a),cell(a+2,a+3,a+1))])
    for i in range(t):
        for j in range(t):
            if i==j: continue
            for k in range(4):
                E.append((cell(4*i+k,4*j+(k+1)%4,4*j+(k+2)%4),cell(4*i+(k+1)%4,4*j+(k+2)%4,4*i+(k+3)%4)))
    if extended:
        for i,j in combinations(range(t),2):
            def lift(v): return 4*(i if v<4 else j)+v%4
            E.extend(tuple(cell(*(lift(v) for v in p)) for p in e) for e in PATCH)
    return E

if __name__=='__main__':
    for n in range(5,65):
        E=row_once(n); m,k=check(n,E,True); assert k==m//2
        if n<=12 or n%8==0: print('row-once',n,m,k,'PASS')
    for t in range(2,17):
        E0=cyclic(t); E=cyclic(t,True); assert E[:len(E0)]==E0
        m,k=check(4*t,E); assert k==9*t*t-7*t
        if t<=5 or t%4==0: print('cyclic extension',t,m,k,'PASS')
