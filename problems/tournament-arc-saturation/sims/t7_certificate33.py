#!/usr/bin/env python3
"""Exact order-seven normality certificates. Python 3, no dependencies.
Catalog is reconstructed by adjacent-transposition orbit traversal, independent
of the discovery code's full-permutation catalog. Bit order as t6_certificate33.
"""
from itertools import combinations
from array import array
from collections import Counter

K=7
P=tuple(combinations(range(K),2)); IX={p:i for i,p in enumerate(P)}
M=len(P)

def generators():
    g=[]
    for i in range(K-1):
        a=sum(1<<IX[j,i] for j in range(i))
        b=sum(1<<IX[i,j] for j in range(i+2,K))
        g.append((1<<IX[i,i+1],a,b,K-i-2))
    return g

def catalog():
    C=array('i',[-1])*(1<<M); reps=[]; gen=generators()
    for x in range(1<<M):
        if C[x]>=0:continue
        reps.append(x); C[x]=x; todo=[x]
        for y in todo:
            for f,a,b,d in gen:
                t=(y^(y>>1))&a; u=(y^(y>>d))&b
                z=y^f^t^(t<<1)^u^(u<<d)
                if C[z]<0:C[z]=x;todo.append(z)
                else:assert C[z]==x
    assert len(reps)==456 and min(C)>=0
    return C,set(reps)

# All explicit hosts, general (g), circulant (c), low-bit-first (b).
HOSTS=(
    ('g', 7, 85298),
    ('c', 11, 1),
    ('c', 11, 2),
    ('c', 13, 1),
    ('c', 13, 2),
    ('c', 13, 5),
    ('c', 13, 11),
    ('c', 15, 1),
    ('c', 15, 2),
    ('c', 15, 3),
    ('c', 15, 4),
    ('c', 15, 5),
    ('c', 15, 9),
    ('c', 15, 11),
    ('c', 15, 13),
    ('c', 15, 14),
    ('c', 15, 19),
    ('c', 15, 30),
    ('c', 17, 2),
    ('c', 17, 3),
    ('c', 17, 4),
    ('c', 17, 5),
    ('c', 17, 6),
    ('c', 17, 9),
    ('c', 17, 11),
    ('c', 17, 16),
    ('c', 17, 17),
    ('c', 17, 25),
    ('c', 17, 27),
    ('c', 19, 2),
    ('c', 19, 3),
    ('c', 19, 4),
    ('c', 19, 5),
    ('c', 19, 6),
    ('c', 19, 8),
    ('c', 19, 10),
    ('c', 19, 11),
    ('c', 19, 16),
    ('c', 19, 19),
    ('c', 19, 20),
    ('c', 19, 22),
    ('c', 19, 27),
    ('c', 19, 36),
    ('c', 19, 71),
    ('c', 19, 92),
    ('c', 19, 134),
    ('c', 21, 6),
    ('c', 21, 22),
    ('c', 21, 25),
    ('c', 21, 35),
    ('c', 21, 44),
    ('c', 23, 72),
    ('c', 23, 431),
    ('c', 25, 141),
    ('b', 16, '101011110000100100101011011101000101101011111010001100101000011011110111011010110011011111000100110100001011001011110101'),
    ('b', 14, '0010111011000001010101100001000101100010001011001000101011000100110001110100110101101110111'),
    ('b', 14, '1101000100111110101010011110111010011101110100110111010100111011001110001011001010010001000'),
)

def verify():
    C,reps=catalog(); covered=set(); checks=Counter()
    for kind,n,code in HOSTS:
        if kind=='c':
            assert n%2==1 and 0<=code<1<<(n//2)
            dirs=[False]+[bool(code>>(d-1)&1) if d<=n//2 else not bool(code>>(n-d-1)&1) for d in range(1,n)]
            def mask(s):return sum(1<<k for k,(i,j) in enumerate(P) if dirs[s[j]-s[i]])
            subsets=((0,)+s for s in combinations(range(1,n),K-1))
            edges=tuple((0,d) for d in range(1,n//2+1))
        else:
            if kind=='b':
                assert len(code)==n*(n-1)//2 and set(code)<=set('01')
                code=sum(int(b)<<i for i,b in enumerate(code))
            assert 0<=code<1<<(n*(n-1)//2)
            idx={p:i for i,p in enumerate(combinations(range(n),2))}
            def mask(s):return sum(1<<k for k,(i,j) in enumerate(P) if code>>idx[s[i],s[j]]&1)
            subsets=combinations(range(n),K); edges=tuple(combinations(range(n),2))
        present=set(); cover={e:set() for e in edges}
        for s in subsets:
            x=mask(s);checks['subsets']+=1;present.add(C[x])
            for k,(i,j) in enumerate(P):
                e=s[i],s[j]
                if e not in cover:continue
                cover[e].add(C[x^(1<<k)]);checks['flip-subset']+=1
        good=set.intersection(*cover.values())-present
        new=good-covered; covered|=good
        checks['target-arc']+=len(new)*len(edges)
        print('PASS',kind,n,code,'new',len(new),sorted(new),flush=True)
    assert covered==reps
    print('PASS',len(covered),'of',len(reps),'classes;',dict(checks),'residual',sorted(reps-covered),flush=True)
    return C,reps,covered

if __name__=='__main__':verify()
