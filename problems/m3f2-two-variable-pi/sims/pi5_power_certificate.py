"""Exact exterior certificate for the degree-15 identity of M5(F2)."""
from itertools import permutations
from collections import Counter

TRIPLES=[(0,1,4),(0,1,5),(0,2,5),(1,2,4),(0,1,7),(1,2,5),(1,3,4),(0,1,8),(0,2,7),(0,3,6),(0,4,5)]
TERMS=[(0,)+tuple(i+1 for i in t) for t in TRIPLES]

def wedge(v,w,n):
    z=0
    for i in range(n):
        if w>>i&1:
            a=v
            while a:
                b=a&-a;a^=b
                m=b.bit_length()-1
                if not m>>i&1:z^=1<<(m|(1<<i))
    return z

def check(n,terms):
    for p in range(1<<n):
        v=[1<<i for i in range(n)]
        for j in range(n,1+max(map(max,terms))):
            z=v[-1]<<1
            if z&(1<<n):z^=(1<<n)|p
            v.append(z)
        a=0
        for t in terms:
            z=1
            for j in t:z=wedge(z,v[j],n)
            a^=z
        assert not a

if __name__=='__main__':
    check(4,TRIPLES);check(5,TERMS)
    f={'Y'.join('X'*i for i in p) for t in TERMS for p in permutations(t)}
    assert len(f)==264 and max(map(len,f))==15
    assert Counter(map(len,f))[15]==96
    h=set()
    for w in f:
        p={''}
        for c in w:
            q=set()
            for u in p:
                for v in ('X','Y') if c=='X' else ('Y',):q^={u+v}
            p=q
        h^=p
    g={w.translate(str.maketrans('XY','YX')) for w in f}
    assert 'XXXXXXXXXYXYXYY' in h-f-g
    assert f.isdisjoint(g) and h not in [set(),f,g,f^g]
    print('all 16 quartics and 32 quintics: exterior identity verified; 264 words; 3 independent degree-15 identities')
