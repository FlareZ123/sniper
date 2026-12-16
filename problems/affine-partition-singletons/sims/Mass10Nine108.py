"""Replay the normalized nine-uniform signed census. Python 3.9+, g++17."""
from collections import Counter, defaultdict
from hashlib import sha1
from itertools import combinations
from math import prod
from pathlib import Path
from subprocess import check_call, check_output
from tempfile import TemporaryDirectory

p = 17


def profiles():
    # Keep the existing enumeration unchanged. Emit its literal lifts before sorting.
    src = Path(__file__).with_name("Mass10SignedProfile138.cpp").read_bytes()
    assert sha1(b"blob %d\0" % len(src) + src).hexdigest() == "c930406db7bc3705f3425df1690ee720c0423e41"
    assert src.count(b"counts[neg]++;") == 1
    src = src.replace(b"counts[neg]++;", br'''counts[neg]++;
        cout<<"ROW";for(int i=0;i<17;i++)cout<<" "<<tail[i];cout<<"\n";''')
    with TemporaryDirectory() as tmp:
        cpp, exe = Path(tmp)/"lift.cpp", Path(tmp)/"lift"
        cpp.write_bytes(src)
        check_call(["g++", "-std=c++17", "-O3", cpp, "-o", exe])
        for arg in [[], ["nonneg"]]:
            out = check_output([exe, "7", "17", *arg], text=True)
            rows = [tuple(map(int, s.split()[1:])) for s in out.splitlines() if s.startswith("ROW")]
            assert len(rows) == (1 if arg else 280)
            for v in rows:
                assert len(v) == p
                for i in range(p):
                    yield v[i:]+v[:i]


def interpolate(nodes, x, f):
    return sum(f(i)*prod((x-j)*pow(i-j, -1, p) for j in nodes if i != j)
               for i in nodes) % p


def check():
    table = defaultdict(list)
    for v in sorted(set(profiles())):
        m = [sum(a*pow(i, k, p) for i, a in enumerate(v)) % p for k in range(16)]
        assert not any(m[:9])
        if m[9] and not m[10]:
            table[m[9]].append(([a*pow(m[9], -1, p) % p for a in m], v))
    assert len(table) == 16 and set(map(len, table.values())) == {4}
    count, high = Counter(), {}
    for roots in combinations(range(2, 17), 6):
        X = [x for x in range(2, 17) if x not in roots]
        D = {x: prod(x-y for y in (0, 1, *roots)) % p for x in X}
        rows = {}

        def dfs(i):
            count[i] += 1
            if i == len(X):
                for a in range(p):
                    for b in range(p):
                        s = 9+sum(v[(a+b*x) % p] for x, (_, v) in rows.items())
                        if s % 17:
                            count["nonint"] += 1
                            return
                assert roots not in high
                big = [x for x, (_, v) in rows.items() if sorted(v) == [-1]*4+[0]*7+[1]*4+[8, 9]]
                assert len(big) == 1
                assert sorted(sum(a*a for a in v) for _, v in rows.values()) == [51]*8+[153]
                high[roots] = big[0]
                return
            x = X[i]
            constraints = {j+9: interpolate(X[:j+1], x, lambda y: rows[y][0][j+9])
                           for j in range(2, min(i, 7))}
            for m, v in table[D[x]]:
                if all(m[z] == u for z, u in constraints.items()):
                    rows[x] = m, v
                    dfs(i+1)
                    del rows[x]
        dfs(0)
    print(count, "integral masks", len(high))
    assert [count[i] for i in range(10)] == [5005, 20020, 80080, 320320, 75750, 1980, 523, 412, 395, 371]
    assert count["nonint"] == 308 and len(high) == 63


if __name__ == "__main__":
    assert __debug__
    check()
