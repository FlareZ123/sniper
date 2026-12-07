"""Symmetry-reduced exact counterexample search; uses CPTransDirector's RUP checker.
Usage: python3 CPTransSymDirector.py 6 /path/to/cadical
The first pair is fixed; sort the endpoints and remaining pairs by their
arc-bit codes relative to its two vertices. No other symmetry is assumed.
"""
import hashlib
import itertools
import pathlib
import subprocess
import sys
import tempfile
from CPTransDirector import cnf, check_rup_lrat, require


def sym_cnf(r):
    n = 2*r
    nv, clauses = cnf(r)
    def variables(j):
        return [1+0*n+2*j, 1+1*n+2*j, 1+0*n+2*j+1, 1+1*n+2*j+1]
    def forbid(v, code):
        return [-x if (code >> (len(v)-1-i))&1 else x for i,x in enumerate(v)]
    valid = [4*a+b for a in range(4) for b in range(a,4)]
    for j in range(1,r):
        for z in range(16):
            if z not in valid:
                clauses.append(forbid(variables(j), z))
    for j in range(1,r-1):
        for a,b in itertools.product(valid, repeat=2):
            if a > b:
                clauses.append(forbid(variables(j), a)+forbid(variables(j+1), b))
    return nv, clauses


def main():
    r, solver = int(sys.argv[1]), sys.argv[2]
    nv, clauses = sym_cnf(r)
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
