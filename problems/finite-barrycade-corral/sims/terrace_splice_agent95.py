"""Explicit graceful-prefix families and literal corral verifier."""
from itertools import accumulate

def splice(q, cuts, order):
    m = 2*q
    w = [v for i in range(1, q+1) for v in (i, m+1-i)]
    assert cuts == sorted(set(cuts)) and 0 < cuts[0] < cuts[-1] < m
    e = [0] + cuts + [m]
    segments = [w[a:b] for a, b in zip(e, e[1:])]
    assert sorted(i for i, _ in order) == list(range(len(segments)))
    return [v for i, rev in order for v in (segments[i][::-1] if rev else segments[i])]

def family3(k):
    assert k >= 1
    q, p = 3*k+1, 2*k+1
    return p, q, splice(q, [k,2*k,2*k+1,3*k+1,4*k+1,4*k+2,6*k+1],
                        [(5,0),(2,0),(7,1),(3,0),(0,1),(1,1),(4,0),(6,0)])

def family7(k):
    assert k >= 1
    q, p = 7*k+3, 4*k+2
    return p, q, splice(q, [5*k+2,6*k+2,6*k+3,7*k+3,8*k+3,8*k+4,10*k+4,10*k+5,12*k+5],
                        [(5,0),(2,0),(9,1),(6,0),(0,0),(3,1),(7,0),(1,1),(4,0),(8,1)])

def verify(p, q, g):
    m, n, h = 2*q, 4*q+1, 2*q+1
    assert 0 < p < q
    assert sorted(g) == list(range(1, m+1))
    assert sorted(abs(a-b) for a,b in zip(g,g[1:])) == list(range(1,m))
    assert g[:3] == [m+1-p,q+1-p,q+1]
    t = g+[x+m for x in g[::-1]]
    assert sorted(t) == list(range(1,n))
    assert sorted((b-a)%n for a,b in zip(t,t[1:]+t[:1])) == list(range(1,n))
    v = [-q,-p-q,-p,-p-2*q,-p-3*q]
    s = t.index(v[0]%n)
    t = t[s:]+t[:s]
    assert t[:5] == [x%n for x in v]
    A,B,C,D = n-p,q,n-2*q,n-q
    pair = [(A,n,B,C,D),(B,n,A,C,D)]
    triple = [(A,n,D,B,C),(B,A,n,C,D),(B,n,A,C,D)]
    prefixes = triple+pair*((h-3)//2)
    tail = [(b-a)%n for a,b in zip(t[4:],t[5:]+t[:1])]
    W = n*h
    seen = bytearray(W)
    for i, pre in enumerate(prefixes):
        row = list(pre)+tail
        assert sorted(row) == list(range(1,n+1)) and sum(row)==W
        for x in [0]+list(accumulate(row))[:-1]:
            j = (v[0]+i*n+x)%W
            assert not seen[j]
            seen[j]=1
    assert all(seen)

if __name__ == '__main__':
    import sys
    lim = int(sys.argv[1]) if len(sys.argv)>1 else 40
    for family in (family3, family7):
        for k in range(1,lim+1):
            verify(*family(k))
    print(f'PASS {2*lim} full corrals')
