"""Exact pile-type balance and two-edge near-witness certificates.
Only the Python standard library is needed; no optimizer or SAT status is trusted.
"""
from collections import Counter, deque
from functools import lru_cache
from itertools import combinations


def distances(n, edges):
    adj = [[] for _ in range(n)]
    for x, y in edges:
        adj[x].append(y)
        adj[y].append(x)
    d = []
    for t in range(n):
        r = [-1] * n
        r[t] = 0
        q = deque([t])
        while q:
            x = q.popleft()
            for y in adj[x]:
                if r[y] < 0:
                    r[y] = r[x] + 1
                    q.append(y)
        assert min(r) >= 0
        d.append(r)
    return d


def verify_play(d, t, play):
    n = len(d)
    a = [1] * n
    assert len(play) == n - 1
    for x, y in play:
        assert x != t and a[x] > 0 and a[y] > 0 and a[x] == d[x][y]
        a[y] += a[x]
        a[x] = 0
    assert a[t] == n


def transitions(d, t):
    """Columns of A: consume minus produce, with terminal drains."""
    vs = [v for v in range(len(d)) if v != t]
    E = max(d[t])
    for x in vs:
        for y in vs:
            p = d[x][y]
            if p > 0:
                for q in range(1, E + 1 - p):
                    yield (p, q, x, y), {(p,x):1, (q,y):1, (p+q,y):-1}
        yield (d[x][t], 0, x, t), {(d[x][t],x):1}


def to_flow(d, t, play):
    verify_play(d,t,play)
    a = [1] * len(d)
    f = Counter()
    for x,y in play:
        p,q = a[x], a[y]
        f[p, 0 if y == t else q, x, y] += 1
        a[y] += p
        a[x] = 0
    return f


def replay_flow(d,t,f):
    """Exact integer feasibility checker plus constructive replay theorem."""
    columns = dict(transitions(d,t))
    b = Counter({(1,v):1 for v in range(len(d)) if v != t})
    for k,c in f.items():
        assert k in columns and isinstance(c,int) and c >= 0
        for i,v in columns[k].items():
            b[i] -= v*c
    assert all(v == 0 for v in b.values())
    joins = sorted((p+q,x,y,p,q) for (p,q,x,y),c in f.items() if q for _ in range(c))
    drains = [(x,y,p) for (p,q,x,y),c in f.items() if not q for _ in range(c)]
    a = [1] * len(d)
    play = []
    for _,x,y,p,q in joins:
        assert a[x] == p and a[y] == q
        a[x],a[y] = 0,p+q
        play.append((x,y))
    for x,y,p in drains:
        assert a[x] == p
        a[x],a[y] = 0,a[y]+p
        play.append((x,y))
    verify_play(d,t,play)
    return play


def verify_dual(d,t,B):
    """An exact Farkas witness for the stronger repeated-label relaxation."""
    assert sum(B[1,v] for v in range(len(d)) if v != t) < 0
    for _,col in transitions(d,t):
        assert sum(B[k]*v for k,v in col.items()) >= 0


def repeated_label_bounds(d,t,w):
    E = max(d[t])
    vs = [v for v in range(len(d)) if v != t]
    B = {(1,v):w[v] for v in vs}
    # Finite sentinel caps are legitimate lower bounds for unreachable types.
    for m in range(2,E+1):
        for y in vs:
            B[m,y] = min([999] + [B[p,x]+B[m-p,y] for p in range(1,m)
                                  for x in vs if d[x][y]==p])
    return B


def gather_table(d):
    """Exhaustive rooted binary join recurrence with distinct vertex labels."""
    n = len(d)
    roots = {1<<v:{v:[]} for v in range(n)}
    for m in range(2,max(map(max,d))+1):
        for labels in combinations(range(n),m):
            S = sum(1<<v for v in labels)
            r = {}
            A = (S-1)&S
            while A:
                for x,p in roots.get(A,{}).items():
                    for y,q in roots.get(S^A,{}).items():
                        if y not in r and d[x][y] == A.bit_count():
                            r[y] = p+q+[(x,y)]
                A = (A-1)&S
            if r:
                roots[S] = r
    return roots


def final_groups(d,roots,t):
    groups = {}
    for S,r in roots.items():
        if S>>t&1:
            continue
        for y,p in r.items():
            if d[y][t] == S.bit_count():
                groups[S] = p+[(y,t)]
                break
    return groups


def cover(d,t,groups):
    n = len(d)
    per = [[S for S in groups if S>>v&1] for v in range(n)]
    @lru_cache(None)
    def go(S):
        if not S:
            return []
        v = min((v for v in range(n) if S>>v&1),key=lambda v:len(per[v]))
        for A in per[v]:
            if A&S == A:
                tail = go(S^A)
                if tail is not None:
                    return groups[A]+tail
        return None
    return go(((1<<n)-1)^(1<<t))


def verify_group_weights(groups,t,w):
    assert w[t] == 0 and sum(w) < 0
    assert all(sum(w[v] for v in range(len(w)) if S>>v&1)>=0 for S in groups)


H = [(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),
     (1,6),(1,9),(1,10),(1,11),(1,12),(1,13),(1,14),(1,15),(1,17),
     (2,6),(3,5),(3,6),(4,5),(5,16),(6,8),(6,16),(9,11),(9,13),
     (9,16),(10,12),(12,14),(16,17)]
G = [e for e in H if e not in [(0,1),(1,10)]]
W = """0+0000000+--+---+-
+0---++--000000000
+00--++--000000000
+0-000+--000000000
+0--0++--000000000
+0-000+--000000000
++00-+0-0+--+---00
+0---++0-000000000
+0---++-0000000000
0+00000000-0+0--00
0+0000000+0-0-0-00
0+0000000+-0+---00
0+0000000+0-0-0-00
0+00000000-0+0--00
0+0000000+0-0-0-00
0+0000000+--+--000
++---++0-+0-0-0000
0+0000000+--+---00""".splitlines()


def main():
    dg,dh = distances(18,G),distances(18,H)
    assert max(map(max,dg)) == 5 and max(map(max,dh)) == 3
    rg,rh = gather_table(dg),gather_table(dh)
    for t in range(18):
        g,h = final_groups(dg,rg,t),final_groups(dh,rh,t)
        w = [{'+':1,'-':-1,'0':0}[x] for x in W[t]]
        assert len(w)==18
        verify_group_weights(h,t,w)
        if t==6:
            verify_group_weights(g,t,[1,1,0,0,-1,1,0,-1,0,1,0,-1,0,-1,0,-1,1,-1])
        else:
            p = cover(dg,t,g)
            assert p is not None
            replay_flow(dg,t,to_flow(dg,t,p))
    # Strict fractional gap example: cone over two disjoint triangles, with
    # target attached only to the apex. No integral cover (two odd branches).
    es = [(0,1)]+[(1,v) for v in range(2,8)]+list(combinations(range(2,5),2))+list(combinations(range(5,8),2))
    d=distances(8,es)
    assert cover(d,0,final_groups(d,gather_table(d),0)) is None
    # Multiply all half-integral flows by two to check integer arithmetic.
    f=Counter({(1,0,1,0):2})
    for u,v,z in [(2,3,4),(5,6,7)]:
        for x,y in [(u,v),(v,z),(z,u)]:
            f[1,1,x,y]+=1
            f[2,0,y,0]+=1
    b=Counter({(1,v):2 for v in range(1,8)})
    cols=dict(transitions(d,0))
    for k,c in f.items():
        for i,a in cols[k].items():b[i]-=c*a
    assert all(v==0 for v in b.values())
    print('PASS: 17 integral flows, 19 exact negative-weight obstructions; strict fractional gap.')

if __name__ == '__main__':
    main()
