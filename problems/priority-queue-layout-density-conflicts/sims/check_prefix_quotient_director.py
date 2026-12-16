"""Literal geometry, projected count and cut-identity checks (stdlib only)."""
from itertools import product


def fixture(k, m):
    n = 2*k + 2*m
    sites = [(0, n, -2*m-2, (0, 2))]
    sites += [(i, 2*k, 0, (0, 1)) for i in range(1, k+1)]
    sites += [(i, i, 1, (0, 1)) for i in range(k+1, 2*k+1)]
    off = 2*k+1
    sites += [(off+i, off+2*m-1-i, -2*i, (0, 1, 2)) for i in range(m)]
    sites += [(off+2*m-1-i, off+2*m-1-i, -2*i+1, (0, 1, 2))
              for i in reversed(range(m))]
    assert [s[0] for s in sites] == list(range(n+1))
    edges = {(a, b) for a, r, h, _ in sites for b, _, g, _ in sites
             if a < b <= r and h < g}
    target = {(0, b) for b in range(1, n+1)}
    target |= {(a, b) for a in range(1, k+1) for b in range(k+1, 2*k+1)}
    target |= {(off+i, off+2*m-1-i) for i in range(m)}
    assert edges == target
    return sites, edges


def projected(sites, edges, p):
    return any(all(c[a] != c[b] for a, b in edges)
               for h in sites[0][3] for c in [(h,) + tuple(p)])


def main():
    geometries = counts = words = cut_pairs = 0
    for k in range(1, 13):
        for m in range(1, 13):
            fixture(k, m)
            geometries += 1
    for k in range(1, 4):
        for m in range(1, 4):
            sites, edges = fixture(k, m)
            count = 0
            for p in product(*(s[3] for s in sites[1:])):
                count += projected(sites, edges, p)
                words += 1
            assert count == 2**(m+1)
            counts += 1
    for m in range(1, 8):
        k = 2
        sites, edges = fixture(k, m)
        dense = (0,)*k + (1,)*k
        binary = list(product((0, 1), repeat=m))
        for x in binary:
            for y in binary:
                suffix = tuple(1-c for c in reversed(y))
                assert projected(sites, edges, dense+x+suffix) == (x == y)
                cut_pairs += 1
    print(f'PASS geometries={geometries} projected_counts={counts} '
          f'literal_words={words} cut_pairs={cut_pairs}')


if __name__ == '__main__':
    main()
