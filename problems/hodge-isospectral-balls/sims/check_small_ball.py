"""Literal integer Hodge certificate for two punctures of a stacked sphere."""
from itertools import combinations

SPHERE = [(0,1,2),(0,1,3),(0,2,3),(1,2,6),(1,3,4),
          (1,4,5),(1,5,6),(2,3,5),(2,5,6),(3,4,5)]

def transpose(a):
    return list(map(list, zip(*a)))

def mul(a,b):
    bt = transpose(b)
    return [[sum(x*y for x,y in zip(row,col)) for col in bt] for row in a]

def traces(a):
    p = a
    out = []
    for _ in range(len(a)):
        out.append(sum(p[i][i] for i in range(len(p))))
        p = mul(p,a)
    return out

def data(delete):
    facets = [t+(7,) for t in SPHERE if t != delete]
    faces = [sorted({s for t in facets for s in combinations(t,k+1)}) for k in range(4)]
    assert list(map(len,faces)) == [8,22,24,9]
    d = [None]
    for k in range(1,4):
        lo,hi = faces[k-1],faces[k]
        mat = [[0]*len(hi) for _ in lo]
        for j,t in enumerate(hi):
            for i in range(k+1):
                mat[lo.index(t[:i]+t[i+1:])][j] = (-1)**i
        d.append(mat)
    assert all(not any(map(any,mul(d[k],d[k+1]))) for k in (1,2))
    spectra = []
    for k in range(4):
        n = len(faces[k])
        down = mul(transpose(d[k]),d[k]) if k else [[0]*n for _ in range(n)]
        up = mul(d[k+1],transpose(d[k+1])) if k<3 else [[0]*n for _ in range(n)]
        lap = [[down[i][j]+up[i][j] for j in range(n)] for i in range(n)]
        spectra.append(traces(lap))
    # Ordinary face-connected incidence, including every individual vertex star.
    dual = [{j for j,t in enumerate(facets) if i!=j and len(set(f)&set(t))==3}
            for i,f in enumerate(facets)]
    def connected(nodes):
        seen = {next(iter(nodes))}
        while True:
            new = seen | {v for u in seen for v in dual[u] if v in nodes}
            if new == seen:
                return seen == nodes
            seen = new
    assert connected(set(range(9)))
    assert all(connected({i for i,f in enumerate(facets) if v in f}) for v in range(8))
    assert set.intersection(*(set(f) for f in facets)) == {7}
    return spectra

assert data((0,1,2)) == data((0,2,3))
print('PASS: literal cone all-degree integral Hodge power traces, d^2=0, f-vector, connected vertex stars, unique facet apex')
