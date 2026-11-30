"""Generate and Lean-check the Q8 (19,19,0 isolates, 10 P3) exclusion.

Usage:
  python3 q8-profile-exclusion-agent17.py OUTDIR CADICAL LEAN [ISOLATES P3_REQUIRED]

The binary LRAT proof is generated on demand; it is not checked in because it
is large. The companion checker is q7-lrat-check-agent17.lean.
"""
import hashlib
import pathlib
import subprocess
import sys

class CNF:
    def __init__(self, n):
        self.n, self.clauses = n, []
    def new(self):
        self.n += 1
        return self.n
    def add(self, *lits):
        self.clauses.append(tuple(lits))
    def totalizer(self, lits, cap):
        if len(lits) == 1:
            return lits
        a = self.totalizer(lits[:len(lits)//2], cap)
        b = self.totalizer(lits[len(lits)//2:], cap)
        out = [self.new() for _ in range(min(cap, len(a)+len(b)))]
        for i in range(len(a)+1):
            for j in range(len(b)+1):
                if 0 < i+j <= len(out):
                    self.add(*([-a[i-1]] if i else []),
                             *([-b[j-1]] if j else []), out[i+j-1])
                if i+j < len(out):
                    self.add(*([a[i]] if i < len(a) else []),
                             *([b[j]] if j < len(b) else []), -out[i+j])
        for i in range(1, len(out)):
            self.add(-out[i], out[i-1])
        return out
    def exact(self, lits, count):
        if count == 0:
            for v in lits:
                self.add(-v)
            return
        out = self.totalizer(lits, count+1)
        self.add(out[count-1])
        if len(out) > count:
            self.add(-out[count])
    def lex_min(self, permutation):
        prev = None
        for a, b in enumerate(permutation, 1):
            if a >= b:
                continue
            self.add(*([-prev] if prev else []), a, -b)
            p = self.new()
            if prev:
                self.add(-p, prev)
            self.add(-p, -a, b)
            self.add(-p, a, -b)
            self.add(*([-prev] if prev else []), a, b, p)
            self.add(*([-prev] if prev else []), -a, -b, p)
            prev = p
    def write(self, path):
        path.write_text(f"p cnf {self.n} {len(self.clauses)}\n" +
            ''.join(' '.join(map(str, c)) + ' 0\n' for c in self.clauses))

def generate(path, isolates=0, p3_required=10):
    n, k, parity_even, parity_odd = 8, 38, 19, 19
    N = 1 << n
    neighbors = [[v ^ (1 << i) for i in range(n)] for v in range(N)]
    f = CNF(N)

    for x in range(N):
        f.add(x+1, *[y+1 for y in neighbors[x]])
        for y in neighbors[x]:
            if x < y:
                f.add(*[z+1 for z in neighbors[x] if z != y],
                      *[z+1 for z in neighbors[y] if z != x])

    f.exact(list(range(1, N+1)), k)
    f.exact([v+1 for v in range(N) if v.bit_count() % 2 == 0], parity_even)
    f.exact([v+1 for v in range(N) if v.bit_count() % 2 == 1], parity_odd)

    isolate_vars = []
    for x in range(N):
        z = f.new()
        isolate_vars.append(z)
        f.add(-z, x+1)
        for y in neighbors[x]:
            f.add(-z, -(y+1))
        f.add(-(x+1), *[y+1 for y in neighbors[x]], z)
    f.exact(isolate_vars, isolates)

    p3_vars = []
    for x in range(N):
        z = f.new()
        p3_vars.append(z)
        f.add(-z, x+1)
        for y in neighbors[x]:
            f.add(-z, -(y+1), *[w+1 for w in neighbors[x] if w != y])
        for i in range(n):
            for j in range(i+1, n):
                for h in range(j+1, n):
                    f.add(-z, -(neighbors[x][i]+1),
                          -(neighbors[x][j]+1), -(neighbors[x][h]+1))
        for y in neighbors[x]:
            for w in neighbors[y]:
                if w != x:
                    f.add(-z, -(y+1), -(w+1))
    f.add(f.totalizer(p3_vars, p3_required)[p3_required-1])

    for x in (0, 1, 2):
        f.add(x+1)
    for i, j in [(0, 1)] + [(i, i+1) for i in range(2, n-1)]:
        perm = [1 + (v ^ ((1 << i) | (1 << j))
                     if ((v >> i) ^ (v >> j)) & 1 else v)
                for v in range(N)]
        f.lex_min(perm)

    f.write(path)
    return f.n, len(f.clauses)

def main():
    if len(sys.argv) not in (4, 6):
        raise SystemExit(__doc__)
    isolates, p3_required = (map(int, sys.argv[4:6]) if len(sys.argv) == 6 else (0, 10))
    out = pathlib.Path(sys.argv[1])
    out.mkdir(parents=True, exist_ok=True)
    cnf, proof = out/'q8-38-p3.cnf', out/'q8-38-p3.lratb'
    variables, clauses = generate(cnf, isolates, p3_required)
    digest = hashlib.sha256(cnf.read_bytes()).hexdigest()
    print(f"variables={variables} clauses={clauses} cnf_sha256={digest}", flush=True)
    expected = {(0, 10): '79e3f46b24d41cc248a1ab8e0458915b9389b00f2fa93153c1ff1a954b6d81bf', (1, 10): 'e09e2366b8d8f11a30e9129b99c994a8b8c7f7d232f653c49e99161ae5c626a5'}.get((isolates, p3_required))
    if expected is not None:
        assert digest == expected
    result = subprocess.run([sys.argv[2], '--lrat', str(cnf), str(proof)])
    if result.returncode != 20:
        raise SystemExit(f'expected CaDiCaL UNSAT exit 20, got {result.returncode}')
    print('lrat_sha256=' + hashlib.sha256(proof.read_bytes()).hexdigest(), flush=True)
    checker = pathlib.Path(__file__).with_name('q7-lrat-check-agent17.lean')
    subprocess.run([sys.argv[3], '--run', str(checker), str(cnf), str(proof)], check=True)

if __name__ == '__main__':
    main()
