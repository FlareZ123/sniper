#!/usr/bin/env python3
"""Generate and kernel-check the four singleton disjoint-triple relation proofs.
Requires Lean 4.36.0-rc2 and its CaDiCaL (on PATH, or explicit --lean/--cadical).
CaDiCaL is an untrusted certificate generator; the Lean checker uses pure lists,
explicit resolution, and kernel `decide`, not native_decide or bv_decide.
"""
from itertools import combinations as combinations
from pathlib import Path
import argparse
import hashlib
import subprocess
import tempfile

PAIRS = list(combinations(range(6), 2))
INDEX = {p: i for i, p in enumerate(PAIRS)}
TYPES = (57, 27, 59, 63)  # 1+3, 2+2, 2+3, 3+3, up to swapping sides


def formula(n):
    """30 DIMACS variables: 1..15 center edges, 16..30 pair colors."""
    def edge(i, j):
        i, j = sorted((i, j))
        return bool(n >> i & 1) if j == 6 else 1 + INDEX[i, j]

    def color(i, j):
        return 16 + INDEX[tuple(sorted((i, j)))]

    positive = []
    # No singleton or pair can be separated by any disjoint two-vertex cut.
    for size in (1, 2):
        for x in combinations(range(7), size):
            for cut in combinations([v for v in range(7) if v not in x], 2):
                y = sorted(set(range(7)) - set(x) - set(cut))
                lits = [edge(i, j) for i in x for j in y]
                if any(lit is True for lit in lits):
                    continue
                positive.append(tuple(sorted(set(lit for lit in lits if lit is not False))))
    # Only remove exact duplicates and supersets of already-retained clauses.
    clauses = []
    for c in sorted(set(positive), key=lambda x: (len(x), x)):
        if not any(set(d) <= set(c) for d in clauses):
            clauses.append(c)
    # A mixed triple with fixed q-neighbor k gives pair relation ik--jk.
    for i, j in PAIRS:
        for k in range(6):
            if not (n >> k & 1) or k in (i, j) or i // 3 == j // 3 == k // 3:
                continue
            clauses += [(-edge(i, j), -color(i, k), color(j, k)),
                        (-edge(i, j), color(i, k), -color(j, k))]
    active = [color(i, j) for i, j in PAIRS if (n >> i & 1) or (n >> j & 1)]
    # Any nonconstant component coloring can orient its first active bit false.
    clauses += [(-active[0],), tuple(active[1:])]
    return [list(c) for c in clauses]


def convert_rup(clauses, trace):
    """Untrusted translation from CaDiCaL LRAT RUP hints to resolution chains.
    Forget deletions (keeping more valid clauses is safe). The final Lean proof
    checks each actual resolution, subset weakening, and empty-clause derivation.
    """
    db = {i + 1: set(c) for i, c in enumerate(clauses)}
    steps = []
    for line in trace.splitlines():
        x = line.split()
        if not x or x[0] == 'c' or x[1] == 'd':
            continue
        ident = int(x[0])
        sep = x.index('0', 1)
        target = set(map(int, x[1:sep]))
        hints = list(map(int, x[sep + 1:-1]))
        assert x[-1] == '0' and all(i > 0 for i in hints), 'non-RUP trace'
        assert ident == len(db) + 1, 'nonconsecutive clause ids'
        true = {-lit for lit in target}
        units = []
        conflict = None
        for i in hints:
            row = db[i]
            assert not row & true, ('satisfied hint', ident, i)
            left = {lit for lit in row if -lit not in true}
            if not left:
                conflict = i
                break
            assert len(left) == 1, ('not unit', ident, i)
            v = left.pop()
            true.add(v)
            units.append((i, v))
        assert conflict is not None, ('no conflict', ident)
        cur = db[conflict].copy()
        links = []
        for i, v in reversed(units):
            if -v in cur:
                cur = (cur - {-v}) | (db[i] - {v})
                links.append((i - 1, -v))
        assert cur <= target, ('weakening failed', ident)
        steps.append((conflict - 1, links, sorted(target)))
        db[ident] = target
    assert steps[-1][-1] == [], 'no empty clause'
    return steps


def lean_source(core, clauses, steps):
    assert core.endswith('end SingletonResolution24\n')
    s = core.removesuffix('end SingletonResolution24\n')
    s += '\nset_option maxRecDepth 8192\nset_option maxHeartbeats 0\n'
    s += 'def raw : List Clause := [\n' + ',\n'.join('  ' + str(c) for c in clauses) + '\n]\n'
    s += 'def steps : List Step := [\n' + ',\n'.join(
        '  ⟨' + str(start) + ', [' + ', '.join(f'({i}, {p})' for i, p in links)
        + '], ' + str(c) + '⟩' for start, links, c in steps) + '\n]\n'
    s += ('theorem checked : verify raw steps = true := by decide\n'
          'theorem unsat : ∀ a : Nat → Bool, ¬ DBSat a raw := unsat_of_verify checked\n'
          '#print axioms checked\n#print axioms unsat\nend SingletonResolution24\n')
    return s


def run(output, lean, cadical, types=TYPES):
    core = Path(__file__).with_name('SingletonResolution24.lean').read_text(encoding='utf-8')
    output.mkdir(parents=True, exist_ok=True)
    for n in types:
        clauses = formula(n)
        cnf = output / f'singleton{n}.cnf'
        cert = output / f'singleton{n}.lrat'
        src = output / f'SingletonResolved{n}.lean'
        cnf.write_text(f'p cnf 30 {len(clauses)}\n' + ''.join(' '.join(map(str, c)) + ' 0\n' for c in clauses), encoding='utf-8')
        r = subprocess.run([cadical, '-q', '--lrat', '--no-binary', str(cnf), str(cert)], capture_output=True, text=True, check=False)
        assert r.returncode == 20, (r.returncode, r.stdout, r.stderr)
        steps = convert_rup(clauses, cert.read_text(encoding='utf-8'))
        src.write_text(lean_source(core, clauses, steps), encoding='utf-8')
        r = subprocess.run([lean, str(src)], capture_output=True, text=True, check=False)
        log = r.stdout + r.stderr
        (output / f'SingletonResolved{n}.log').write_text(log, encoding='utf-8')
        assert r.returncode == 0, log
        for theorem in ('unsat_of_verify', 'checked', 'unsat'):
            marker = f"'SingletonResolution24.{theorem}' depends on axioms: [propext, Classical.choice, Quot.sound]"
            assert marker in log, log
        digest = hashlib.sha256(src.read_bytes()).hexdigest()
        print(f'N={n}: clauses={len(clauses)} learned={len(steps)} resolution_links={sum(len(s[1]) for s in steps)} Lean PASS sha256={digest}', flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--lean', default='lean')
    p.add_argument('--cadical', default='cadical')
    p.add_argument('--output-dir', type=Path)
    p.add_argument('--type', type=int, choices=TYPES, action='append')
    a = p.parse_args()
    if a.output_dir is None:
        with tempfile.TemporaryDirectory(prefix='singleton24-') as d:
            run(Path(d), a.lean, a.cadical, a.type or TYPES)
    else:
        run(a.output_dir, a.lean, a.cadical, a.type or TYPES)
