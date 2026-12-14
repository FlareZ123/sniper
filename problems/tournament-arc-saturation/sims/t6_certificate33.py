#!/usr/bin/env python3
"""Independent exact certificates: all 56 six-vertex tournament types normal.
Code bits are lexicographic unordered pairs (i,j), i<j, low bit first;
bit 1 means i->j. Circulant mask bit d-1 means 0->d for 1<=d<=n//2.
No external libraries. Run Python 3; no search or randomness.
"""
from itertools import combinations, permutations
from collections import Counter

P = tuple(combinations(range(6), 2))
IX = {p:i for i,p in enumerate(P)}
PERMS = tuple(permutations(range(6)))

def arc(code, i, j):
    return bool(code >> IX[tuple(sorted((i,j)))] & 1) == (i < j)

def relabel(code, p):
    return sum(1 << k for k,(i,j) in enumerate(P) if arc(code,p[i],p[j]))

def catalog():
    C = {}
    for code in range(1 << 15):
        if code in C:
            continue
        orbit = {relabel(code,p) for p in PERMS}
        assert min(orbit) == code and not (orbit & C.keys())
        C.update((x,code) for x in orbit)
    assert len(C) == 32768 and len(set(C.values())) == 56
    return C

# (kind, order, code or mask, exact canonical target codes)
# "b" means a low-bit-first bitstring, not base-two in usual writing order.
CASES = (
    ('g',7,85298,(148,154,313,344,345)),
    ('g',9,305424612,(152,281)),
    ('c',11,1,(10,18,20,21,22,24,26,28,81,147)),
    ('c',11,2,(12,25,72,73,83,88,89,144,145,150,156,177,178,179,181,280,282,377,408,1332)),
    ('c',13,1,(8,17)),
    ('c',13,2,(4,19)),
    ('c',13,5,(9,80,140,176,314)),
    ('c',15,2,(5,11)),
    ('c',15,5,(2,23)),
    ('c',19,71,(0,)),
    ('c',19,134,(16,)),
    ('c',23,431,(87,)),
    ('b',10,'100011010001101010111001010010101001111010011',(146,)),
    ('b',10,'011100101110010101000110101101010110000101100',(149,)),
    ('b',10,'011001010000010010111100010010011110010101010',(153,)),
)

def host_arc(kind,n,code):
    if kind == 'c':
        assert n%2==1 and 0<=code<1<<(n//2)
        def f(i,j):
            d=(j-i)%n
            return bool(code>>(d-1)&1) if d<=n//2 else not bool(code>>(n-d-1)&1)
    else:
        if kind == 'b':
            assert len(code)==n*(n-1)//2 and set(code)<=set('01')
            code=sum(int(b)<<i for i,b in enumerate(code))
        assert 0<=code<1<<(n*(n-1)//2)
        idx={p:i for i,p in enumerate(combinations(range(n),2))}
        def f(i,j):
            return bool(code>>idx[tuple(sorted((i,j)))]&1)==(i<j)
    return f

def verify():
    C=catalog(); covered=set(); checks=Counter(); allw=[]
    for kind,n,code,targets in CASES:
        assert not covered.intersection(targets)
        covered.update(targets)
        f=host_arc(kind,n,code)
        # For circulants, every six-set translates to a six-set containing 0.
        # Every arc translates as an unordered pair to (0,d), 1<=d<=floor(n/2).
        subsets=((0,)+s for s in combinations(range(1,n),5)) if kind=='c' else combinations(range(n),6)
        edges=tuple((0,d) for d in range(1,n//2+1)) if kind=='c' else tuple(combinations(range(n),2))
        need={(h,e) for h in targets for e in edges}; found={}; present=set()
        for s in subsets:
            mask=sum(1<<k for k,(i,j) in enumerate(P) if f(s[i],s[j]))
            checks['subsets']+=1
            present.add(C[mask]); assert C[mask] not in targets
            for k,(i,j) in enumerate(P):
                e=(s[i],s[j])
                if kind=='c' and (i!=0 or e[1]>n//2):continue
                h=C[mask^(1<<k)]; checks['flip-subset']+=1
                if (h,e) in need and (h,e) not in found:
                    found[h,e]=s
        assert found.keys()==need,(kind,n,code,need-found.keys())
        checks['target-arc']+=len(need)
        allw.append((kind,n,code,targets,found,present))
        print('PASS',kind,n,code,'targets',len(targets),'required arc witnesses',len(need))
    assert covered==set(C.values())
    print('PASS all',len(covered),'isomorphism classes;',dict(checks))
    return C,allw

if __name__=='__main__':verify()
