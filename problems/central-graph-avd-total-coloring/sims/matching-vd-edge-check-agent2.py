#!/usr/bin/env python3
"""Exact replay of matching-graph VD-edge constructions; standard library only."""
from itertools import combinations

BLOCKS = {
    3: (9, [2, 5, 4]),
    4: (9, [2, 5, 6, 3]),
    5: (12, [3, 7, 8, 4, 5]),
    6: (12, [2, 6, 7, 9, 5, 4]),
    7: (16, [2, 5, 9, 12, 11, 7, 4]),
    8: (16, [2, 5, 10, 12, 9, 11, 7, 4]),
}

def cycles(n, m):
    assert n % 2 and 3 <= m <= (n-1)//2
    if n == 2*m+1 and m % 2:
        a = [0, 1, 3]
        for j in range(1, (m-3)//2+1):
            a += [4*j+2, 4*j+3]
        return [a]
    r = 3 + (m-3)%6
    q = (m-r)//6
    length, a = BLOCKS[r]
    result = [a]
    offset = length
    for _ in range(q):
        length6, a6 = BLOCKS[6]
        result.append([offset+x for x in a6])
        offset += length6
    assert offset <= n
    return result

def midpoint_pairs(n,m):
    pairs=[]; palette_pairs=[]
    for a in cycles(n,m):
        for i,u in enumerate(a):
            v=a[(i+1)%len(a)]
            b=(2*v-u)%n
            pairs.append((u,b))
            palette_pairs.append(frozenset((2*u%n,2*v%n)))
    assert len(pairs)==m and len({u for p in pairs for u in p})==2*m
    assert len(set(palette_pairs))==m and all(len(p)==2 for p in palette_pairs)
    return pairs

def check_rows(n,m):
    pairs=midpoint_pairs(n,m) if m else []
    matching={frozenset(p):p for p in pairs}
    rows=[set() for _ in range(n)]; subs=[]
    for u,v in combinations(range(n),2):
        c=(u+v)%n
        p=matching.get(frozenset((u,v)))
        if p:
            a,b=p; d=2*a%n
            rows[a].add(d); rows[b].add(c); subs.append(frozenset((d,c)))
        else:
            rows[u].add(c);rows[v].add(c)
    assert all(len(r)==n-1 for r in rows)
    assert len(set(map(frozenset,rows)))==n
    assert len(set(subs))==m and all(len(s)==2 for s in subs)
    assert not set(map(frozenset,rows))&set(subs)

def main():
    for r,(length,a) in BLOCKS.items():
        b=[2*a[(i+1)%r]-a[i] for i in range(r)]
        assert len(a)==r and len(set(a+b))==2*r
        assert min(a+b)>=0 and max(a+b)<length
    count=0
    for n in range(7,502,2):
        for m in range(3,(n-1)//2+1):
            midpoint_pairs(n,m); count+=1
    full=0
    for n in range(5,42,2):
        for m in [0,*range(3,(n-1)//2+1)]:
            check_rows(n,m);full+=1
    print(f'{count} exact midpoint parameter cases; {full} complete row checks; all passed')
if __name__=='__main__':main()
