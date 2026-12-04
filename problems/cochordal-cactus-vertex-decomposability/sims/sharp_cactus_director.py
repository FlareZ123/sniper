from itertools import combinations

def components(vertices, layers):
    pending = set(vertices)
    blocks = []
    while pending:
        todo = [pending.pop()]
        block = set(todo)
        while todo:
            x = todo.pop()
            near = {y for y in pending if (layers[x]-layers[y]) % 7 not in (0, 1, 6)}
            todo.extend(near)
            pending.difference_update(near)
            block.update(near)
        blocks.append(frozenset(block))
    return blocks

def verify(r):
    sizes = [1,r-1,r-1,1,r-1,r-1,1]
    layers = [i for i,s in enumerate(sizes) for _ in range(s)]
    V = set(range(len(layers)))
    assert len(V) == 4*r-1
    for x in V:
        neigh = {y for y in V-{x} if (layers[x]-layers[y]) % 7 in (0,1,6)}
        assert max(map(len,components(neigh,layers))) >= r
    C = set(); by_component = {}; connected = 0
    for f in combinations(sorted(V),r):
        f = frozenset(f); comps = components(f,layers)
        if len(comps)==1:
            connected += 1
            continue
        C.add(f)
        nontriv = [b for b in comps if len(b)>1]
        assert len(nontriv)<=1
        if nontriv:
            S=nontriv[0]
            by_component.setdefault(S,set()).add(f)
    initial = len(C); steps = 0
    def delete(e):
        nonlocal steps
        ext={z for z in V-e if e|{z} in C}
        if not ext: return
        N=e|ext
        assert all(frozenset(f) in C for f in combinations(sorted(N),r))
        C.difference_update(e|{z} for z in ext)
        steps += 1
    for S in sorted(by_component,key=lambda s:(-len(s),tuple(sorted(s)))):
        anti=sorted(z for z in V-S if all((layers[z]-layers[x])%7 in (0,1,6) for x in S))
        for T in combinations(anti,r-1-len(S)):
            delete(S|frozenset(T))
    assert all(all((layers[x]-layers[y])%7 in (0,1,6) for x,y in combinations(f,2)) for f in C)
    for i in range(7):
        A=sorted(x for x in V if layers[x]==i)
        B=sorted(x for x in V if layers[x]==(i+1)%7)
        for ai,a in enumerate(A):
            for bi,b in enumerate(B):
                remaining=A[ai+1:]+B[bi+1:]
                for T in combinations(sorted(remaining),r-3):
                    delete(frozenset((a,b,*T)))
    assert not C
    assert connected>1
    return len(V), connected, initial, steps

if __name__ == '__main__':
    for r in range(3,8):
        print(r, *verify(r))
