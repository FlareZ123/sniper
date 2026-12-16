from collections import Counter
roots = {line.split()[1] for line in open('roots5.out')}
assert len(roots) == 53
counts = Counter(line.split()[1] for line in open('local5.out'))
assert set(counts) <= roots and sum(counts.values()) == 121
geometries = list(open('poor5.out'))
assert len(geometries) == 219
H, K = Counter(), Counter()
rows = list(open('map5.out'))
assert len(rows) == len(geometries)
for i, row in enumerate(rows):
    index, *codes = row.split()
    assert int(index) == i and len(codes) == 13 and set(codes) <= roots
    bad = [c for c in codes if not counts[c]]
    assert bad
    H[len(bad)] += 1
    K.update(sum(x != '0' for x in c) for c in bad)
assert H == {3:11, 6:28, 7:24, 8:2, 9:12, 10:40, 11:34, 12:68}
assert K == {5:151, 6:1932}
print('PASS: all 219 geometries have an empty exact local domain', dict(sorted(H.items())))
