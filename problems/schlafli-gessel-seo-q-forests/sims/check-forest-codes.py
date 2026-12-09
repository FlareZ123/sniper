from itertools import product

# X=0, Y=-1. Internal arrows point from child to parent.
def edge_weight(n, f):
    p = list(f) + [None]
    seen = set()
    cycles = []
    for i in range(1, n):
        path = []
        j = i
        while 1 <= j < n and j not in seen and j not in path:
            path.append(j)
            j = p[j-1]
        if j in path:
            cyc = path[path.index(j):]
            m = max(cyc)
            cycles.append((m, p[m-1]))
        seen.update(path)
    last = n
    for m, target in sorted(cycles, reverse=True):
        p[last-1] = target
        last = m
    p[last-1] = 0
    root = last
    x = p.count(0)
    y = p.count(-1)
    a = sum(1 <= j < i for i,j in enumerate(p,1))
    b = sum(j > i for i,j in enumerate(p,1))
    q = sum(j-1 if j > 0 else i if j == 0 and i != root else 0
            for i,j in enumerate(p,1))
    chain = []
    j = p[n-1]
    while j > 0:
        chain.append(j)
        j = p[j-1]
    cuts = [i for i,v in enumerate(chain) if all(v > w for w in chain[i+1:])]
    inv = p[:n-1]
    start = 0
    for c in cuts:
        inv[chain[c]-1] = chain[start]
        start = c+1
    assert tuple(inv) == f
    return tuple(p), (x,y,a,b,q)

def leader_weight(n, f):
    used = {0}
    p = {}
    parent, color = 0, 0
    x,y,a,b,q = 1,0,0,0,0
    for i in range(n-1,0,-1):
        l = min(set(range(1,n+1))-used)
        improper = sorted(set(range(1,n+1))-used-{l})
        proper = sorted((used-{0})|{l})
        j = f[i-1]
        if j > 0:
            symbol = (improper+proper)[j-1]
            a += j <= i
            b += j > i
            q += j-1
            newcolor = None
        else:
            symbol = 0
            newcolor = j
            x += j == 0
            y += j == -1
            q += i if j == 0 else 0
        label = l if symbol in used else symbol
        p[label] = parent if parent else color
        used.add(label)
        parent,color = symbol,newcolor
    label = min(set(range(1,n+1))-used)
    p[label] = parent if parent else color
    nonleaders = set()
    for v in range(1,n+1):
        j = p[v]
        while j > 0:
            if j > v:
                nonleaders.add(j)
            j = p[j]
    assert len(nonleaders) == a
    assert n-len(nonleaders)-x-y == b
    j=1
    while p[j]>0: j=p[j]
    assert p[j]==0
    return tuple(p[i] for i in range(1,n+1)), (x,y,a,b,q)

def code_weight(f):
    x,y,a,b,q=1,0,0,0,0
    for i,j in enumerate(f,1):
        if j == 0:
            x+=1;q+=i
        elif j == -1:
            y+=1
        else:
            a+=j<=i;b+=j>i;q+=j-1
    return x,y,a,b,q

for n in range(1,7):
    e,l=set(),set()
    for f in product(range(-1,n+1),repeat=n-1):
        E,we=edge_weight(n,f);L,wl=leader_weight(n,f)
        w=code_weight(f)
        assert we==w==wl,(n,f,w,we,wl)
        assert E not in e and L not in l
        e.add(E);l.add(L)
    rev={tuple(n+1-j if j>0 else j for j in p[::-1]) for p in e}
    assert rev==l
    print(n,len(e),len(l))
