"""Exact richer recurrence check for the 34 length-three witnesses.
Place beside spanner-length-three-certificate-agent28.py in the repository.
"""
from itertools import product
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
base = HERE / 'spanner-length-three-certificate-agent28.py'
if not base.exists():
    base = HERE / 'spanner_length_three_certificate_agent28.py'
spec = importlib.util.spec_from_file_location('length3', base)
c = importlib.util.module_from_spec(spec)
spec.loader.exec_module(c)


def component(V, s):
    def reach(back):
        R = {s}
        todo = [s]
        for x in todo:
            for y in V:
                if y not in R and (y[1] != x[0] if back else x[1] != y[0]):
                    R.add(y)
                    todo.append(y)
        return R
    return reach(False) & reach(True)


def rich(C):
    signs = {s[2] for s in C}
    turns = {(s[1]-t[0]) % 3 for s,t in product(C, repeat=2)
             if s[1] != t[0]}
    return len(signs) >= 2 or len(turns) >= 2


def main():
    n = 0
    for key, entries in c.CERT.items():
        M = frozenset((int(s[0]), int(s[1])) for s in key.split(','))
        V = c.states(M)
        c.verify_cert(M, entries)
        for typ, word, j in entries:
            found = False
            for path in c.lifts(V, word):
                C = component(V, path[0])
                if all(s in C for s in path) and rich(C):
                    found = True
                    break
            assert found, (key, typ, word, j)
            n += 1
    assert n == 34
    print('PASS 34 forced-generator witnesses admit rich cyclic extensions')


if __name__ == '__main__':
    main()
