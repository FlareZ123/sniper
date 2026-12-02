"""Self-contained exhaustive proof certificate, no external dependencies."""
EDGES = ((0,1),(0,3),(0,4),(1,2),(2,3),(2,4),(3,6),(4,5),(5,6))


def certify(n, edges):
    V = (1 << n) - 1
    N = [0]*n
    for a,b in edges:
        N[a] |= 1 << b
        N[b] |= 1 << a
    forts = [f for f in range(1,V+1)
             if all((f >> v)&1 or (N[v]&f).bit_count() != 1 for v in range(n))]
    zir = [[] for _ in range(n+1)]
    for s in range(V+1):
        if all(any(s&f == 1<<v for f in forts) for v in range(n) if (s>>v)&1):
            zir[s.bit_count()].append(s)
    upper = next(z for z in reversed(zir) if z)
    abandoned = [(s,f) for s in upper for f in forts if not s&f]
    return forts, [len(z) for z in zir], upper, abandoned


if __name__ == '__main__':
    f,h,u,a = certify(7, EDGES)
    assert len(f)==38 and h==[1,7,21,30,0,0,0,0]
    assert (26,5) in a  # S={1,3,4}, F={0,2}
    print('H: forts',len(f),'ZIr histogram',h,'upper ZIr size',u[0].bit_count())
    f,h,u,a = certify(8, EDGES+tuple((7,v) for v in range(7)))
    assert len(f)==119 and h==[1,8,28,56,64,1,0,0,0]
    assert u==[103] and not a
    print('H join K1: forts',len(f),'ZIr histogram',h,'unique upper mask',u[0], 'no abandoned fort')
