"""Direct integral homology of non-connected-dominating complexes for the two witnesses."""
from collections import Counter
from itertools import combinations
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form


def complex_faces(n, edges):
    adj = [0] * n
    for i, j in edges:
        adj[i] |= 1 << j
        adj[j] |= 1 << i
    full = (1 << n) - 1
    faces = {0}

    def visit(s, first):
        for v in range(first, n):
            t = s | (1 << v)
            reached = 1 << v
            todo = reached
            neighborhood = reached
            while todo:
                bit = todo & -todo
                todo ^= bit
                neighbors = adj[bit.bit_length() - 1]
                neighborhood |= neighbors
                new = neighbors & t & ~reached
                reached |= new
                todo |= new
            if reached != t or neighborhood != full:
                faces.add(t)
                visit(t, v + 1)
    visit(0, 0)
    return faces


def boundary_bits(s):
    while s:
        b = s & -s
        yield b
        s ^= b


def reduce_faces(faces):
    cofaces = {s: set() for s in faces}
    for t in faces:
        for b in boundary_bits(t):
            cofaces[t ^ b].add(t)
    queue = [s for s in sorted(faces) if s and len(cofaces[s]) == 1]
    while queue:
        s = queue.pop()
        if s not in faces or len(cofaces[s]) != 1:
            continue
        t, = cofaces[s]
        assert not cofaces[t]
        for u in (t, s):
            faces.remove(u)
            for b in boundary_bits(u):
                f = u ^ b
                cofaces[f].remove(u)
                if f and len(cofaces[f]) == 1:
                    queue.append(f)


def check(n, edges):
    faces = complex_faces(n, edges)
    print("order", n, "initial", sorted(Counter(s.bit_count() for s in faces).items()))
    reduce_faces(faces)
    levels = [sorted(s for s in faces if s.bit_count() == k)
              for k in range(max(s.bit_count() for s in faces) + 1)]
    ranks = [0]
    torsion = [()]
    for rows, cols in zip(levels, levels[1:]):
        index = {s: i for i, s in enumerate(rows)}
        matrix = Matrix.zeros(len(rows), len(cols))
        for j, t in enumerate(cols):
            for i, b in enumerate(boundary_bits(t)):
                matrix[index[t ^ b], j] = (-1)**i
        diag = smith_normal_form(matrix, domain=ZZ).diagonal()
        ranks.append(sum(d != 0 for d in diag))
        torsion.append(tuple(abs(d) for d in diag if abs(d) > 1))
    ranks.append(0)
    print("cardinality chain dimensions", list(map(len, levels)))
    print("boundary ranks", ranks, "torsion diagonals", torsion)
    free = [len(layer)-ranks[k]-ranks[k+1] for k, layer in enumerate(levels)]
    return free, torsion


if __name__ == "__main__":
    triangles = ["012","013","024","035","045","125","134","145","234","235"]
    old = list(combinations(range(6), 2))
    subdiv = set()
    for word in triangles:
        tri = tuple(map(int, word))
        mids = [6 + old.index(e) for e in combinations(tri, 2)]
        subdiv.update(combinations(sorted(mids), 2))
        for mid in mids:
            subdiv.update((a, mid) for a in old[mid-6])
    free, torsion = check(21, set(combinations(range(21), 2)) - subdiv)
    assert not any(free) and [(i,t) for i,t in enumerate(torsion) if t] == [(3,(2,))]
    cycle_join = [(i,(i+1)%5) for i in range(5)] + [(i,j) for i in range(5) for j in (5,6)]
    free, torsion = check(7, cycle_join)
    assert free[:3] == [0,1,1] and not any(free[3:]) and not any(torsion)
