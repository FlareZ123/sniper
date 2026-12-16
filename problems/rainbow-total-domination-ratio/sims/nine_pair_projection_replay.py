#!/usr/bin/env python3
"""Generate and independently RUP-check the 9-pair obstruction.

Usage: python3 nine_pair_projection_replay.py /path/to/cadical
CaDiCaL must support --lrat --no-binary. No Python dependencies.
Every generated clause is a necessary condition, proved in the companion note.
Run without Python -O (assertions are the certificate checks).
"""
from itertools import combinations, permutations, product
from pathlib import Path
import hashlib
import subprocess
import sys
import tempfile


def build_cnf():
    sizes = (2, 2, 3)
    groups = (range(4), range(4, 8), range(8, 14))
    colors = tuple(tuple(g[::2]) for g in groups)
    C = tuple(sum(1 << x for x in t) for t in product(*groups))
    n = len(C)
    assert n == 96
    E = sum(1 << (2*j) for j in range(7))
    clauses, variables = [], {}

    def ext(p):
        return tuple(j+1 for j,c in enumerate(C) if c&p == p)

    def presence(p):
        if p in variables:
            return variables[p]
        x = ext(p)
        assert x
        if len(x) == 1:
            return x[0]
        v = n + len(variables) + 1
        variables[p] = v
        clauses.extend((-a, v) for a in x)
        clauses.append((-v, *x))
        return v

    # Every support set with exactly one doubled pair misses a clause.
    for d in range(7):
        for b in product((0,1), repeat=6):
            S, j = 3 << (2*d), 0
            for i in range(7):
                if i != d:
                    S |= 1 << (2*i + b[j]); j += 1
            clauses.append(tuple(j+1 for j,c in enumerate(C) if not c&S))
    assert len(set(clauses)) == len(clauses) == 448

    # Opposite triples would mix three pairs using only two leaves.
    for i,c in enumerate(C):
        d = ((c&E)<<1) | ((c&(E<<1))>>1)
        j = C.index(d)
        if i < j:
            clauses.append((-i-1, -j-1))
    assert len(clauses) == 496

    # Four distinct leaves mixing at least five pairs. Two heavy colors
    # each supply all four endpoints of two distinct pairs; one light
    # color supplies both endpoints of one pair in two different leaves.
    cuts = 0
    for light in range(3):
        a,b = [i for i in range(3) if i != light]
        for pa,pb in product(combinations(colors[a],2), combinations(colors[b],2)):
            A = tuple(e for p in pa for e in (p,p+1))
            B = tuple(e for p in pb for e in (p,p+1))
            for pp in permutations(B):
                S = [(1<<x)|(1<<y) for x,y in zip(A,pp)]
                for i,j in combinations(range(4),2):
                    for p in colors[light]:
                        for swap in range(2):
                            T = S.copy()
                            T[i] |= 1 << (p+swap)
                            T[j] |= 1 << (p+1-swap)
                            u = 0
                            for t in T:
                                assert ext(t)
                                u |= t
                            assert (u & (u>>1) & E).bit_count() >= 5
                            assert all(not set(ext(x)) & set(ext(y)) for x,y in combinations(T,2))
                            clauses.append(tuple(-presence(t) for t in T))
                            cuts += 1
    assert cuts == 4320 and n+len(variables) == 160 and len(clauses) == 5168
    return f'p cnf {n+len(variables)} {len(clauses)}\n' + ''.join(' '.join(map(str,c))+' 0\n' for c in clauses)


def check_rup(cnf, proof):
    """Independent exact checker for the RUP-only LRAT fragment.
    Deletions are harmless. Negative RAT hints are deliberately rejected.
    """
    lines = cnf.splitlines(); hd = lines[0].split()
    assert hd[:2] == ['p','cnf']; n,m = map(int,hd[2:]); db = {}
    for i,line in enumerate(lines[1:],1):
        a = list(map(int,line.split())); assert a[-1] == 0 and 0 not in a[:-1]
        assert all(1 <= abs(x) <= n for x in a[:-1]); db[i] = tuple(a[:-1])
    assert len(db) == m
    add = delete = 0; last = m; done = False
    for line in proof.splitlines():
        a = line.split(); k = int(a[0]); assert k >= last
        if a[1] == 'd':
            assert a[-1] == '0'
            for i in map(int,a[2:-1]):
                assert i in db; del db[i]; delete += 1
            continue
        a = list(map(int,a)); assert a[-1] == 0
        j = a.index(0); c = tuple(a[1:j]); hints = a[j+1:-1]
        assert k > last and all(1 <= abs(x) <= n for x in c) and all(i > 0 for i in hints)
        last = k; assigned = set(-x for x in c); conflict = False
        assert not any(-x in assigned for x in assigned)
        for i in hints:
            h = db[i]; assert not any(x in assigned for x in h)
            u = set(x for x in h if -x not in assigned)
            assert len(u) <= 1
            if not u:
                conflict = True; break
            assigned.add(u.pop())
        assert conflict
        db[k] = c; add += 1
        if not c:
            done = True; break
    assert done
    print(f'PASS: {n} variables, {m} initial clauses; {add} checked RUP additions, {delete} clause deletions; empty clause proved.')


def main():
    if not __debug__:
        raise RuntimeError('Do not disable certificate assertions')
    cnf = build_cnf()
    print('CNF SHA256:', hashlib.sha256(cnf.encode()).hexdigest())
    with tempfile.TemporaryDirectory() as d:
        f = Path(d)/'projection.cnf'; p = Path(d)/'projection.lrat'
        f.write_text(cnf)
        run = subprocess.run([sys.argv[1] if len(sys.argv)>1 else 'cadical', '--lrat', '--no-binary', str(f), str(p)], stdout=subprocess.DEVNULL)
        assert run.returncode == 20
        proof = p.read_text()
        print('LRAT SHA256:', hashlib.sha256(proof.encode()).hexdigest())
        check_rup(cnf, proof)


if __name__ == '__main__':
    main()
