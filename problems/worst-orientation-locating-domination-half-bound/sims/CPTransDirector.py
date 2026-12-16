"""Exact counterexample CNF for locating transversals of CP_r; strict RUP-LRAT replay.
Usage: python3 CPTransDirector.py 5 /path/to/cadical
No solver result is accepted without independently checking the proof.
"""
import hashlib
import itertools
import pathlib
import subprocess
import sys
import tempfile


def cnf(r):
    n = 2*r
    nv, clauses = n*n, []
    def arc(u, v):
        if u//2 == v//2:
            return 0
        return 1+u*n+v if u < v else -(1+v*n+u)
    for mask in range(1 << r):
        S = [2*k+((mask >> k)&1) for k in range(r)]
        U = [2*k+1-((mask >> k)&1) for k in range(r)]
        witnesses = []
        for u, v in itertools.combinations(U, 2):
            nv += 1
            c = nv
            witnesses.append(c)
            for w in S:
                a, b = arc(w, u), arc(w, v)
                if a == b == 0:
                    continue
                if a == 0:
                    clauses.append([-c, -b])
                elif b == 0:
                    clauses.append([-c, -a])
                else:
                    clauses.extend([[-c, -a, b], [-c, a, -b]])
        clauses.append(witnesses)
    return nv, clauses


def require(ok, message):
    if not ok:
        raise ValueError(message)


def check_rup_lrat(nv, clauses, path):
    active = {i+1: tuple(c) for i, c in enumerate(clauses)}
    last = len(clauses)
    additions = 0
    empty = False
    with path.open() as f:
        for lineno, line in enumerate(f, 1):
            parts = line.split()
            if not parts or parts[0] == 'c':
                continue
            ident = int(parts[0])
            if parts[1] == 'd':
                ids = list(map(int, parts[2:]))
                require(ids[-1] == 0 and all(i > 0 for i in ids[:-1]), (lineno, 'deletion'))
                for i in ids[:-1]:
                    require(i in active, (lineno, 'absent deletion', i))
                    del active[i]
                continue
            require(ident > last, (lineno, 'nonfresh id'))
            last = ident
            data = list(map(int, parts[1:]))
            sep = data.index(0)
            clause, hints = data[:sep], data[sep+1:-1]
            require(data[-1] == 0 and all(h > 0 for h in hints), (lineno, 'non-RUP hints'))
            require(all(0 < abs(lit) <= nv for lit in clause), (lineno, 'literal'))
            assigned = set(-lit for lit in clause)
            conflict = any(-lit in assigned for lit in assigned)
            for h in hints:
                require(not conflict, (lineno, 'hint after conflict'))
                require(h in active, (lineno, 'missing hint', h))
                reason = active[h]
                require(not any(lit in assigned for lit in reason), (lineno, 'satisfied hint'))
                unset = {lit for lit in reason if -lit not in assigned}
                require(len(unset) <= 1, (lineno, 'nonunit hint'))
                if not unset:
                    conflict = True
                else:
                    assigned.update(unset)
            require(conflict, (lineno, 'no conflict'))
            active[ident] = tuple(clause)
            additions += 1
            if not clause:
                empty = True
    require(empty, 'no empty clause proved')
    return additions


def main():
    r, solver = int(sys.argv[1]), sys.argv[2]
    nv, clauses = cnf(r)
    with tempfile.TemporaryDirectory() as work:
        dimacs = pathlib.Path(work)/'input.cnf'
        proof = pathlib.Path(work)/'proof.lrat'
        dimacs.write_text(f'p cnf {nv} {len(clauses)}\n' + ''.join(' '.join(map(str,c))+' 0\n' for c in clauses))
        print(subprocess.check_output([solver, '--version'], text=True).strip(), flush=True)
        status = subprocess.run([solver, '--plain', '--lrat', '--no-binary', '-q', str(dimacs), str(proof)], check=False)
        require(status.returncode == 20, ('solver did not prove UNSAT', status.returncode))
        print('r, variables, clauses, checked RUP additions:', r, nv, len(clauses), check_rup_lrat(nv, clauses, proof))
        for p in (dimacs, proof):
            print(p.name, hashlib.sha256(p.read_bytes()).hexdigest())


if __name__ == '__main__':
    main()
