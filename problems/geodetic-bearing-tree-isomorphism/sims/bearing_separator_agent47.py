"""Exact regression for the short-segment separator and equal-side obstruction.
Only standard library. The theorem is analytic; these are finite diagnostics.
"""
from collections import Counter, deque
from random import Random


def graph(n, edges):
    g = [set() for _ in range(n)]
    for a, b in edges:
        assert a != b and b not in g[a]
        g[a].add(b); g[b].add(a)
    return g


def edges(g):
    return [(u, v) for u, row in enumerate(g) for v in row if u < v]


def bearing(g, r):
    n = len(g); dist = [-1] * n; dist[r] = 0
    queue = deque([r]); es = []
    while queue:
        u = queue.popleft()
        for v in g[u]:
            if dist[v] < 0:
                dist[v] = dist[u] + 1; es.append((u, v)); queue.append(v)
            elif dist[v] == dist[u] + 1:
                raise AssertionError('not geodetic')
    assert len(es) == n - 1
    return graph(n, es)


def code(t, r, marker=-1, parent=-1, root_mark=-1):
    return (int(r == marker), int(r == root_mark), tuple(sorted(
        code(t, x, marker, r, root_mark) for x in t[r] if x != parent)))


def deck(g, marker=-1):
    return Counter(code(bearing(g, r), r, marker) for r in range(len(g)))


def segments(t):
    out = []
    for u in range(len(t)):
        if len(t[u]) == 2:
            continue
        for v in t[u]:
            path = [u, v]
            while len(t[path[-1]]) == 2:
                w, = t[path[-1]] - {path[-2]}
                path.append(w)
            if path[0] < path[-1]:
                out.append(path)
    return out


def join(a, b, d):
    m, n = len(a), len(b)
    path = [0] + list(range(m+n, m+n+d-1)) + [m]
    return graph(m+n+d-1, edges(a) + [(u+m, v+m) for u,v in edges(b)]
                 + list(zip(path, path[1:])))


def aug(t):
    return graph(len(t)+1, edges(t) + [(0, len(t))])


def side_mu(g):
    m = len(g)
    return max(sum(v != m for v in p)-1
               for r in range(m) for p in segments(aug(bearing(g,r))))


def depth(t, r):
    out = [-1]*len(t); out[r] = 0; q = deque([r])
    while q:
        u = q.popleft()
        for v in t[u]:
            if out[v] < 0:
                out[v] = out[u]+1; q.append(v)
    return out


def arms(t):
    a = aug(t); out = {}
    for v in range(1,len(t)):
        if len(t[v]) == 2:
            out[v] = 0
        elif len(t[v]) == 1:
            p = next(p for p in segments(a) if v in (p[0],p[-1]))
            assert len(t) not in p # marker has two side children
            out[v] = len(p)-1
    return out


def eligible(a,b,d):
    if d < 3 or max(side_mu(a),side_mu(b)) >= d:
        return False
    x,y = bearing(a,0),bearing(b,0); k = d//2
    dx,dy = depth(x,0),depth(y,0)
    ax,ay = arms(x),arms(y)
    return all(1+ax[u]+ay[v] < d for u in ax for v in ay
               if k+dx[u] == d-k+dy[v])


def check_parse(a,b,d):
    assert eligible(a,b,d)
    g=join(a,b,d); m,n=len(a),len(b); out=Counter(); want=Counter()
    for near,far in [(a,b),(b,a)]:
        f=code(bearing(far,0),0)
        for r in range(len(near)):
            want[(f,code(bearing(near,r),r,0))]+=1
    for r in range(len(g)):
        t=bearing(g,r)
        long=[p for p in segments(t) if len(p)-1>=d]
        assert len(long)==1
        p=long[0]; L=len(p)-1
        assert L<2*d
        ds=depth(t,r); i=min(range(len(p)),key=lambda i:ds[p[i]])
        if L==d and 0<i<L:
            assert r in p[1:-1] and r>=m+n
            continue
        if L-i < d:
            p=p[::-1]; i=L-i
        assert L-i>=d and i<d
        # p[0] is the near end; far marker at p[L].
        pm,qm=p[L-d],p[L]
        # Cut S; extract components and their marked codes directly.
        t2=[set(row) for row in t]
        for u,v in zip(p[L-d:],p[L-d+1:]):
            t2[u].remove(v);t2[v].remove(u)
        out[(code(t2,qm),code(t2,r,pm))]+=1
    assert out==want


def full_binary_side(height, outside=False, extra=0):
    # Marker 0 has exactly two side neighbors.
    es=[]; n=1
    def new(parent):
        nonlocal n
        v=n;n+=1;es.append((parent,v));return v
    def binary(parent,h):
        x=new(parent)
        if h:
            binary(x,h-1);binary(x,h-1)
    if outside:
        q=new(0);binary(0,extra)
    else:
        q=0
    a=new(q);b=new(q);es.append((a,b))
    binary(a,height);binary(b,height)
    return graph(n,es)


def random_side(rng):
    h=rng.randint(1,4); outside=rng.choice([True,False])
    es=[]; n=1
    def new(parent):
        nonlocal n
        v=n;n+=1;es.append((parent,v));return v
    if outside:
        q=new(0);new(0)
    else:
        q=0
    last=q; cyc=[q]
    for _ in range(2*h):
        last=new(last);cyc.append(last)
    es.append((last,q))
    for v in cyc[1:]:
        if rng.randrange(3):
            new(v)
    for _ in range(rng.randrange(9)):
        ds=[0]*n
        for u,v in es:ds[u]+=1;ds[v]+=1
        allowed=[u for u in range(1,n) if ds[u]<3 and u not in cyc]
        if allowed:new(rng.choice(allowed))
    return graph(n,es)


def obstruction(d):
    # H contains two disjoint potential nonpendant triangles.
    h=graph(9,[(0,1),(1,2),(1,3),(2,4),(0,5),(5,6),(5,7),(6,8)])
    a=graph(9,edges(h)+[(2,3)])
    b=graph(9,edges(h)+[(6,7)])
    w=graph(9,edges(h)+[(2,3),(6,7)])
    assert deck(w,0)+deck(h,0)==deck(a,0)+deck(b,0)
    split,concentrated=join(a,b,d),join(w,h,d)
    assert deck(split)==deck(concentrated)
    assert eligible(a,b,d) or d<6
    # Unique long segment in graph itself; its deletion separates ranks 1/1 vs 2/0.
    for g,rs in [(split,[1,1]),(concentrated,[0,2])]:
        paths=[p for p in segments(g) if len(p)-1>=d]
        assert len(paths)==1
        p=paths[0];t=[set(row) for row in g]
        for u,v in zip(p,p[1:]):t[u].remove(v);t[v].remove(u)
        ranks=[]
        for s in [p[0],p[-1]]:
            vis={s};q=deque([s])
            while q:
                u=q.popleft()
                for v in t[u]-vis:vis.add(v);q.append(v)
            ranks.append(sum(len(t[u]) for u in vis)//2-len(vis)+1)
        assert sorted(ranks)==rs


def recognition_exhaust(a,b,d):
    # Enumerate every admissible omitted-edge pair in the central card. If an
    # alternative crosses the root, explicitly reroot and check short maximum.
    g=join(a,b,d);m,n=len(a),len(b);p=[0]+list(range(m+n,m+n+d-1))+[m]
    r=p[d//2];t=bearing(g,r);dep=depth(t,r)
    can=[(u,v) for u in range(len(t)) for v in range(u+1,len(t))
         if dep[u]==dep[v] and len(t[u])<=2 and len(t[v])<=2]
    count=0
    for u,v in can:
        if not ((u<m or u in p[:d//2]) and (m<=v<m+n or v in p[d//2+1:]) or
                (v<m or v in p[:d//2]) and (m<=u<m+n or u in p[d//2+1:])):
            continue
        # Orient u to left of r, verify chord swap tree and segment bound.
        if not (u<m or u in p[:d//2]):u,v=v,u
        es=edges(t);f=tuple(sorted((r,p[d//2+1])))
        es.remove(f);es.append((u,v));tt=graph(len(t),es)
        assert max(len(path)-1 for path in segments(tt))<d
        count+=1
    return count


if __name__=='__main__':
    rng=Random(4713); cases=0; chords=0
    for h in range(1,6):
        a=full_binary_side(h)
        assert side_mu(a)==2 and eligible(a,a,3)
        check_parse(a,a,3);cases+=1
        b=full_binary_side(h,True,1)
        assert eligible(a,b,4)
        check_parse(a,b,4);cases+=1
    for _ in range(120):
        a,b=random_side(rng),random_side(rng)
        d=3
        while not eligible(a,b,d):d+=1
        check_parse(a,b,d);chords+=recognition_exhaust(a,b,d);cases+=1
    for d in range(3,15):obstruction(d)
    print(f'PASS {cases} separator parses, {chords} crossing-chord swaps, 12 exact nonpendant collision pairs')
