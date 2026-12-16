from itertools import product

# Independent incidence-bit enumeration of A91's three-mark quotient.
# This deliberately enumerates endpoint bits rather than using residue-pair formulas.

def group_vectors(U, V, W):
    pool = sorted((x, y, z) for x in range(U + 1)
                  for y in range(V + 1) for z in range(min(W, 2) + 1)
                  if x + y + z >= 3 and x + y >= 1)

    def rec(rem, first):
        if rem == (0, 0, 0):
            yield ()
            return
        for q in range(first, len(pool)):
            g = pool[q]
            if all(g[i] <= rem[i] for i in range(3)):
                left = tuple(rem[i] - g[i] for i in range(3))
                for tail in rec(left, q):
                    yield (g,) + tail

    yield from rec((U, V, W), 0)


def group_support(g, parity):
    x, y, z = g
    rows = [0] * x + [1] * y + [2] * z
    out = set()
    for bits in product((0, 1), repeat=len(rows)):
        if sum(bits) % 2 != parity:
            continue
        r = [0, 0, 0]
        for row, bit in zip(rows, bits):
            r[row] += bit
        out.add(tuple(t % 4 for t in r))
    return out


def bundle_support(i, j, count, negative):
    signs = [1] * negative + [0] * (count - negative)
    out = set()
    choices = [((0, s), (1, 1 ^ s)) for s in signs]
    assignments = product(*choices) if choices else [()]
    for assignment in assignments:
        r = [0, 0, 0]
        for left, right in assignment:
            r[i] += left
            r[j] += right
        out.add(tuple(t % 4 for t in r))
    return out


def sumsets(a, b):
    return {tuple((x[i] + y[i]) % 4 for i in range(3))
            for x in a for y in b}


def cut_ok(a, b, c, groups):
    direct = (a + b, a + c, b + c)
    for i in range(3):
        boundary = direct[i]
        for g in groups:
            boundary += min(g[i], sum(g) - g[i])
        if boundary < 3:
            return False
    return True


def run(d):
    shapes = profiles = 0
    deficient = []
    for a in range(4):
        for b in range(4 - a):
            for c in range(4 - a):
                if b + c > d:
                    continue
                U, V, W = 3 - a - b, 3 - a - c, d - b - c
                for groups in group_vectors(U, V, W):
                    if not cut_ok(a, b, c, groups):
                        continue
                    shapes += 1
                    for nu, nv, nw in product(range(a + 1),
                                               range(b + 1),
                                               range(c + 1)):
                        for parities in product((0, 1), repeat=len(groups)):
                            if (nu + nv + nw + sum(parities)) % 2:
                                continue
                            profiles += 1
                            states = {(0, 0, 0)}
                            for i, j, size, neg in (
                                (0, 1, a, nu), (0, 2, b, nv), (1, 2, c, nw)
                            ):
                                states = sumsets(
                                    states, bundle_support(i, j, size, neg)
                                )
                            for g, parity in zip(groups, parities):
                                states = sumsets(
                                    states, group_support(g, parity)
                                )
                            response = set()
                            for r in states:
                                if all(x % 2 == 0 for x in r):
                                    h = tuple((x // 2) % 2 for x in r)
                                    response.add((h[0] ^ h[1],
                                                  h[0] ^ h[2]))
                            assert response
                            if len(response) != 4:
                                deficient.append(
                                    ((a, b, c, groups), (nu, nv, nw),
                                     parities, tuple(sorted(response)))
                                )
    return shapes, profiles, deficient


if __name__ == "__main__":
    total_shapes = total_profiles = 0
    all_deficient = []
    for degree in (3, 5, 7, 9, 11):
        shapes, profiles, deficient = run(degree)
        total_shapes += shapes
        total_profiles += profiles
        all_deficient.extend((degree, x) for x in deficient)
        print(f"d={degree}: shapes={shapes}, profiles={profiles}, "
              f"deficient={len(deficient)}")
        for item in deficient:
            print("  ", item)
    print(f"total: shapes={total_shapes}, profiles={total_profiles}, "
          f"deficient={len(all_deficient)}")
