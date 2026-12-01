#!/usr/bin/env python3
"""Independent exact regression for product-embedded, unbalanced palettes."""
from itertools import combinations
from math import ceil, log2

def check(p, D, suffix_limit=None):
    A = tuple(range(D))
    B = tuple(range(D, p))
    H = len(B)
    nu = next(t for t in range(1, p) if pow(t, (p - 1) // 2, p) == p - 1)
    # E=F_p[t]/(t^2-nu). Represent a+b*t by a+p*b.
    def sub(v, w):
        return (v % p - w % p) % p + p * ((v // p - w // p) % p)
    def mul(v, w):
        a,b = v % p,v // p
        c,d = w % p,w // p
        return (a*c + nu*b*d) % p + p*((a*d + b*c) % p)
    def proj(i, v):
        d,a,b,m = v
        return sub(b + p*m, mul(i[0] + p*i[1], d + p*a))
    def owner(x,y,d,lead):
        c = (d - 2*lead*x) % p
        e = (y - lead*x*x - c*x) % p
        return lead,c,e
    labels = [(x,y) for x in range(p) for y in range(p)]
    suffix = [(d,a,b,m) for d in range(p) for a in A for b in B for m in range(p)]
    if suffix_limit is not None:
        suffix = [v for v in suffix if (v[2]-D)*p+v[3] < suffix_limit]
    vertices = [(i,v) for i in labels for v in suffix]
    colors = {}
    def encode(c):
        if c not in colors:
            colors[c] = len(colors)
        return colors[c]
    bcnt = ceil(log2(p))
    def col(V,W):
        i,v = V; j,w = W
        assert V < W
        if i != j:
            return (0,(i[0]+j[0])%p,(i[1]+j[1])%p,i[0],proj(i,w))
        x,y = i
        d,a,b,m = v
        if v[:2] == w[:2]:
            assert all(proj(t,v) != proj(t,w) for t in labels)
            return (2,owner(x,y,d,b),(m,(a-m*x)%p),d%2)
        bad = [t for t in labels if proj(t,v)==proj(t,w)]
        assert len(bad)<=1
        r = 0
        if bad and bad[0][0] != x:
            r = next(k for k in range(bcnt) if ((x^bad[0][0])>>k)&1)
            assert ((bad[0][0]>>r)&1) != ((x>>r)&1)
        return (1,owner(x,y,d,a),(b,m),d%2,r,(x>>r)&1)
    N = len(vertices)
    edges = [[-1]*N for _ in range(N)]
    for i,j in combinations(range(N),2):
        edges[i][j] = encode(col(vertices[i],vertices[j]))
    common = {}
    by_case = [0]*5
    for i,j,k in combinations(range(N),3):
        key = tuple(sorted((edges[i][j],edges[i][k],edges[j][k])))
        tri = (1<<i)|(1<<j)|(1<<k)
        common[key] = common.get(key,tri)&tri
        assert common[key], (p,D,vertices[i],vertices[j],vertices[k],key)
        top = len({vertices[t][0] for t in (i,j,k)})
        if top==1:
            by_case[len({vertices[t][1][:2] for t in (i,j,k)})-1]+=1
        else:
            by_case[top+1]+=1
    bound = p**5 + 4*bcnt*D*H*p**3 + 2*H*p**4
    assert len(colors) <= bound
    print(f'p={p}, D={D}, H={H}, vertices={N}, colors={len(colors)}, types={len(common)}, cases={by_case}, total={sum(by_case)}; PASS', flush=True)

if __name__ == '__main__':
    check(3,1)
    check(5,1,2)
    check(5,2,2)
