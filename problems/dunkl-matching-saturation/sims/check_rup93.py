"""Independent LRAT-RUP replay: no SAT solver needed for proof verification."""
from pathlib import Path
import sys

def require(ok, msg):
    if not ok:
        raise ValueError(msg)

def read_cnf(path):
    db = {}
    with open(path) as f:
        p, cnf, n, k = next(f).split()
        require((p, cnf) == ('p', 'cnf'), 'DIMACS header')
        n, k = int(n), int(k)
        for i, line in enumerate(f, 1):
            c = list(map(int, line.split()))
            require(c and c[-1] == 0 and all(0 < abs(x) <= n for x in c[:-1]), ('CNF', i))
            db[i] = tuple(dict.fromkeys(c[:-1]))
    require(len(db) == k, 'CNF clause count')
    return n, db

def replay(cnf, proof, trim=None):
    n, db = read_cnf(cnf)
    originals = len(db)
    parents = {}
    deriv = {}
    initial = db.copy()
    last_id = originals
    found = None
    with open(proof) as f:
        for row, line in enumerate(f, 1):
            a = line.split()
            require(len(a) >= 2, ('short line', row))
            i = int(a[0])
            if a[1] == 'd':
                require(a[-1] == '0', ('deletion syntax', row))
                for j in map(int, a[2:-1]):
                    db.pop(j, None)
                continue
            require(i > last_id, ('non-increasing addition id', row, i))
            last_id = i
            z = a.index('0', 1)
            c = tuple(dict.fromkeys(map(int, a[1:z])))
            hints = tuple(map(int, a[z+1:-1]))
            require(a[-1] == '0' and all(0 < abs(x) <= n for x in c) and all(j > 0 for j in hints), ('RUP syntax', row))
            # To prove C, temporarily falsify every literal in C.
            values = {-x for x in c}
            conflict = any(-x in values for x in values)
            for j in hints:
                require(j in db, ('unknown hint', row, j))
                if conflict:
                    break
                d = db[j]
                require(not any(x in values for x in d), ('satisfied hint', row, j))
                unknown = [x for x in d if -x not in values]
                require(len(unknown) <= 1, ('nonunit hint', row, j, unknown))
                if not unknown:
                    conflict = True
                else:
                    values.add(unknown[0])
            require(conflict, ('no contradiction', row, i))
            db[i] = c
            deriv[i] = c
            parents[i] = hints
            if not c:
                found = i
                break
    require(found is not None, 'no empty clause')
    # Dependency cone of the empty clause (deletion is inessential for RUP).
    used = {found}
    todo = [found]
    while todo:
        i = todo.pop()
        for j in parents.get(i, ()):
            if j not in used:
                used.add(j)
                todo.append(j)
    core = sorted(i for i in used if i <= originals)
    steps = sorted(i for i in used if i > originals)
    if trim is not None:
        mapping = {old: i for i, old in enumerate(core + steps, 1)}
        with open(str(trim)+'.cnf', 'w') as f:
            f.write(f'p cnf {n} {len(core)}\n')
            for i in core:
                f.write(' '.join(map(str, initial[i])) + ' 0\n')
        with open(str(trim)+'.lrat', 'w') as f:
            for i in steps:
                f.write(' '.join(map(str, (mapping[i],)+deriv[i]+(0,)+tuple(mapping[j] for j in parents[i])+(0,)))+'\n')
    return originals, len(deriv), len(core), len(steps)

if __name__ == '__main__':
    for arg in sys.argv[1:]:
        p = Path(arg)
        print(p.name, replay(p.with_suffix('.cnf'), p.with_suffix('.lrat'), p.with_name(p.name+'_core')))
