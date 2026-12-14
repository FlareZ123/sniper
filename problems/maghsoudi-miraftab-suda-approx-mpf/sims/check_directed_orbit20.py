from itertools import combinations

def matchings(vertices):
    if not vertices:
        yield {}
        return
    a = vertices[0]
    for i in range(1, len(vertices)):
        b = vertices[i]
        rest = vertices[1:i] + vertices[i+1:]
        for m in matchings(rest):
            yield {**m, a:b, b:a}

def check(u):
    V = tuple(range(u))
    pairs = {frozenset(p) for p in combinations(V, 2)}
    count = 0
    for f in matchings(list(V)):
        seen = set()
        selected = []
        for P in sorted(pairs, key=lambda x: tuple(sorted(x))):
            if P in seen:
                continue
            i,j = sorted(P)
            Q = frozenset((f[i], f[j]))
            if Q == P:
                selected.append((i, f[i]))
                seen.add(P)
            else:
                selected.append((i,j))
                selected.append((f[j],f[i]))
                seen.add(P); seen.add(Q)
        unordered = [frozenset(x) for x in selected]
        assert len(unordered) == len(pairs)
        assert set(unordered) == pairs
        assert len(set(unordered)) == len(unordered)
        count += 1
    return count

for u in (2,4,6,8):
    print(f"u={u}: PASS {check(u)} perfect matchings; each unordered pair receives exactly one selected orientation")
