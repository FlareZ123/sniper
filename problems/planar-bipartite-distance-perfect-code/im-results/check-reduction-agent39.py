from itertools import combinations, product

def construct(n, clauses, d):
    g = [set() for _ in range(n + len(clauses))]
    def vertex():
        g.append(set())
        return len(g) - 1
    def edge(a, b):
        g[a].add(b)
        g[b].add(a)
    def path(a, b, length):
        assert length >= 1
        for _ in range(length - 1):
            c = vertex()
            edge(a, c)
            a = c
        edge(a, b)
    tails = []
    for i in range(n):
        t = vertex()
        edge(i, t)
        tails.append(t)
        for _ in range(d - 1):
            q = vertex()
            edge(t, q)
            t = q
        cs = [n+j for j,c in enumerate(clauses) if i in c]
        if len(cs) == 3:
            h = vertex()
            edge(i, h)
            for c in cs[:2]:
                path(h, c, d-1)
            path(i, cs[2], d)
        else:
            for c in cs:
                path(i, c, d)
    return g, tails

def codes(g, d):
    N = len(g)
    balls = []
    for v in range(N):
        seen = {v}
        fr = {v}
        for _ in range(d):
            fr = set().union(*(g[x] for x in fr)) - seen
            seen |= fr
        balls.append(sum(1 << x for x in seen))
    cont = [[i for i,b in enumerate(balls) if (b >> x) & 1] for x in range(N)]
    def rec(U, chosen):
        if not U:
            yield frozenset(chosen)
            return
        cand = min(([i for i in cont[x] if balls[i] & U == balls[i]]
                    for x in range(N) if U >> x & 1), key=len)
        for i in cand:
            yield from rec(U ^ balls[i], chosen + [i])
    return set(rec((1 << N) - 1, []))

def check():
    tested = 0
    for n in range(3, 6):
        cs = list(combinations(range(n), 3))
        for m in range(1, min(4,len(cs)) + 1):
            for clauses in combinations(cs,m):
                if any(not 1 <= sum(i in c for c in clauses) <= 3 for i in range(n)):
                    continue
                for d in range(2, 5):
                    g,tails = construct(n,clauses,d)
                    assert max(map(len,g)) <= 3
                    expected = {frozenset(i if b else tails[i] for i,b in enumerate(a))
                                for a in product((0,1),repeat=n)
                                if all(sum(a[i] for i in c) == 1 for c in clauses)}
                    actual = codes(g,d)
                    assert actual == expected, (n,clauses,d,actual,expected)
                    tested += 1
    print(f'{tested} exact-cover code-family comparisons, d=2..4, n=3..5, all passed')

if __name__ == '__main__':
    check()
