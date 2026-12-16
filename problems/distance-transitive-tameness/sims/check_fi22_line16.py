#!/usr/bin/env python3
"""Exact Fi22 14080-point graph matching certificate using public ATLAS data.

No external code execution: data are parsed as permutations.  The 3510 fixed-point
blocks are enumerated by closure under the two generators and checked literally.
Run with --folder to use local .m1/.m2 files (also .gz); --self-test tests the
orbit and matching routines without requiring network access.
"""
import argparse
from collections import deque
import gzip
import hashlib
from pathlib import Path
import re
import sys
import urllib.request

N = 14080
REP = "F22G1-p14080bB0"
BASE = "https://brauer.maths.qmul.ac.uk/Atlas/spor/F22/mtx/"

def parse(data, n):
    if data.startswith(b"\x1f\x8b"):
        data = gzip.decompress(data)
    lines = data.decode("ascii").strip().splitlines()
    header = lines.pop(0)
    if "degree" in header:
        assert int(re.search(r"degree\s*=\s*(\d+)", header)[1]) == n
    else:
        assert n in list(map(int, header.split())), header
    p = tuple(int(v)-1 for v in " ".join(lines).split())
    assert len(p) == n and set(p) == set(range(n))
    print("permutation data", hashlib.sha256(data).hexdigest(), len(data),
          flush=True)
    return p

def read_generator(i, folder):
    name = REP+".m"+str(i)
    for root in (folder, "/usr/share/gap/pkg/atlasrep/datagens",
                 "/usr/share/gap/pkg/AtlasRep/datagens"):
        if root:
            for suffix in ("", ".gz"):
                path = Path(root)/(name+suffix)
                if path.is_file():
                    print("input", path, flush=True)
                    return parse(path.read_bytes(), N)
    errors = []
    for suffix in ("", ".gz"):
        url = BASE+name+suffix
        try:
            with urllib.request.urlopen(url, timeout=30) as f:
                data = f.read(2_000_001)
            assert len(data) <= 2_000_000
            print("input", url, flush=True)
            return parse(data, N)
        except Exception as exc:
            errors.append((url, str(exc)))
    raise RuntimeError(("ATLAS input unavailable", errors))

def orbit(seed, gens, maximum):
    seed = tuple(sorted(seed))
    blocks = [seed]
    seen = {seed}
    for block in blocks:
        for p in gens:
            image = tuple(sorted(p[v] for v in block))
            if image not in seen:
                seen.add(image)
                blocks.append(image)
                assert len(blocks) <= maximum, "unexpected block orbit size"
    return blocks

def incidence(blocks, n):
    rows = [0]*n
    for j, b in enumerate(blocks):
        v = 1 << j
        assert len(b) == len(set(b))
        for u in b:
            rows[u] |= v
    return rows

def perfect_match(adj, m):
    """Deterministic augmenting paths; a failure is a literal Hall set."""
    M = [-1]*m
    R = [-1]*m
    allright = (1 << m)-1
    free = allright
    for u in range(m):
        fresh = adj[u] & free
        if fresh:
            bit = fresh & -fresh
            v = bit.bit_length()-1
            M[u] = v
            R[v] = u
            free ^= bit
            continue
        queue = deque([u])
        parent = {u: -1}
        seen_right = 0
        terminal = None
        while queue and terminal is None:
            x = queue.popleft()
            options = adj[x] & (allright ^ seen_right)
            while options:
                bit = options & -options
                options ^= bit
                seen_right |= bit
                y = bit.bit_length()-1
                if R[y] < 0:
                    terminal = (x, y)
                    break
                z = R[y]
                if z not in parent:
                    parent[z] = x
                    queue.append(z)
        if terminal is None:
            neigh = 0
            for z in parent:
                neigh |= adj[z]
            assert neigh.bit_count() < len(parent)
            raise AssertionError(("Hall obstruction", sorted(parent), neigh))
        x, y = terminal
        free ^= 1 << y
        while x >= 0:
            previous = M[x]
            M[x] = y
            R[y] = x
            x, y = parent[x], previous
    assert len(set(M)) == m and min(M) >= 0
    assert all((adj[u] >> v) & 1 for u,v in enumerate(M))
    assert not free
    return M

def verify(p, q):
    assert all(p[p[i]] == i for i in range(N))
    fixed = [i for i in range(N) if p[i] == i]
    assert len(fixed) == 1408
    for i in range(N):
        v = i
        for _ in range(13):
            v = q[v]
        assert v == i
    assert any(q[i] != i for i in range(N))
    seen = {0}
    queue = deque([0])
    while queue:
        v = queue.popleft()
        for g in (p,q):
            u = g[v]
            if u not in seen:
                seen.add(u)
                queue.append(u)
    assert len(seen) == N, "point action not transitive"
    blocks = orbit(fixed, (p,q), 3510)
    assert len(blocks) == 3510
    print("block orbit",len(blocks),"block size",len(fixed),flush=True)
    rows = incidence(blocks, N)
    assert all(row.bit_count() == 351 for row in rows)
    def neighbors(x):
        S = set()
        for y in range(N):
            t = (rows[x] & rows[y]).bit_count()
            if x == y:
                assert t == 351
            else:
                assert t in (27, 63), (x,y,t)
                if t == 63:
                    S.add(y)
        assert len(S) == 3159
        return S
    S = neighbors(0)
    T = set(range(1,N))-S
    assert len(T) == 10920
    # Invariance of the incidence construction follows from the complete
    # block orbit. ATLAS independently identifies both pair relations as
    # single suborbits (3159 and 10920).
    for e, y, common in ((1,min(S),918),(0,min(T),648)):
        Q = neighbors(y)
        assert len(S & Q) == common
        X = sorted(S-Q-{y})
        Y = sorted(Q-S-{0})
        m = 3159-common-e
        assert len(X) == len(Y) == m
        masks = []
        col = [0]*m
        for x in X:
            mask = 0
            for j,z in enumerate(Y):
                t = (rows[x] & rows[z]).bit_count()
                assert t in (27,63)
                if t == 63:
                    mask |= 1 << j
                    col[j] += 1
            masks.append(mask)
        deg = [a.bit_count() for a in masks]+col
        print("relation",e,"endpoint",y,"m",m,
              "min/max degree",min(deg),max(deg),flush=True)
        for comp in (False,True):
            adj = [a ^ ((1<<m)-1) for a in masks] if comp else masks
            match = perfect_match(adj,m)
            actual = [(X[i],Y[j]) for i,j in enumerate(match)]
            assert set(x for x,y in actual) == set(X)
            assert set(y for x,y in actual) == set(Y)
            assert all((rows[x]&rows[y]).bit_count() == (27 if comp else 63)
                       for x,y in actual)
            digest=hashlib.sha256("".join(f"{x},{y}\n" for x,y in actual)
                                 .encode("ascii")).hexdigest()
            print("verified matching",e,comp,m,digest,flush=True)
    print("Fi22 line and complement: all four orbit certificates PASS",flush=True)

def self_test():
    assert orbit([0,1],([1,2,3,4,0],[1,0,2,3,4]),10) and len(orbit(
        [0,1],([1,2,3,4,0],[1,0,2,3,4]),10))==10
    for row in incidence([(0,1),(1,2),(2,0)],3):
        assert row.bit_count()==2
    assert perfect_match([0b11,0b01],2)==[1,0]
    assert perfect_match([0b001,0b110,0b010],3)==[0,2,1]
    try:
        perfect_match([1,1],2)
    except AssertionError:
        pass
    else:
        raise AssertionError("Hall obstruction not detected")
    print("Fi22 orbit/matching self-test PASS")

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--folder")
    ap.add_argument("--self-test",action="store_true")
    args=ap.parse_args()
    if args.self_test:
        self_test()
    else:
        verify(read_generator(1,args.folder),read_generator(2,args.folder))
