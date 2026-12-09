"""Independent exact check and bounded kernel replay of the literal Lean data."""
import argparse
import math
import re
import subprocess
import tempfile
from pathlib import Path


def prem(a, b):
    while a and a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length() - b.bit_length())
    return a


def pmul(a, b, p):
    r = 0
    for i in range(b.bit_length()):
        if b >> i & 1:
            r ^= a << i
    return prem(r, p)


def pgcd(a, b):
    while b:
        a, b = b, prem(a, b)
    return a


def frob(x, j, p):
    for _ in range(j):
        x = pmul(x, x, p)
    return x


def ap(m, a, b):
    return (2*a-b) % m == 0 or (2*b-a) % m == 0 or (a+b) % m == 0


def needed(m, a, b):
    return 0 < a < b < m and all(math.gcd(d, m) == 1 for d in (a, b, b-a)) and not ap(m, a, b)


def orbit(m, a, b):
    return {tuple(sorted((sign*(x-t) % m, sign*(y-t) % m)))
            for sign in (-1, 1) for t, x, y in ((0, a, b), (a, 0, b), (b, 0, a))}


def verify(m, p, ws):
    assert p.bit_length() == m+1 and p & 1 and frob(2, m, p) == 2
    for i in range(1, m//2+1):
        assert pgcd(frob(2, i, p)^2, p) == 1
    assert len({(a, b) for a,b,x,y in ws}) == len(ws)
    for a,b,x,y in ws:
        assert needed(m,a,b) and 1 < x < 2**m and 1 < y < 2**m and x != y and x^y != 1
        assert pmul(frob(x,a,p)^x, frob(y,b,p)^y, p) == pmul(frob(x,b,p)^x, frob(y,a,p)^y, p)
    cover = {(a,b) for a,b,_,_ in ws}
    target = {(a,b) for a in range(m) for b in range(m) if needed(m,a,b)}
    assert all(orbit(m,a,b) & cover for a,b in target)
    print(f'degree={m}: {len(ws)} witnesses, {len(target)} admissible non-AP pairs PASS', flush=True)


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('source', type=Path, nargs='?', default=Path(__file__).with_name('HereditaryMooreAgent56.lean'))
    parser.add_argument('--lean', help='Lean executable; omit for independent Python arithmetic only')
    parser.add_argument('--degrees', type=int, nargs='*')
    args=parser.parse_args()
    source=args.source.read_text(); core, body=source.split('-- CASES BEGIN\n')
    blocks=re.findall(r'(def case(\d+) : Case := ⟨(\d+), (\d+), \[\n(.*?)\n\]⟩\n.*?)(?=\ndef case|\nend MooreCert)',body,re.S)
    assert [int(r[1]) for r in blocks]==[7,11,13,17,19,23,25,29,31]
    with tempfile.TemporaryDirectory() as d:
        for block,n,m,p,data in blocks:
            n,m,p=map(int,(n,m,p)); assert n==m
            if args.degrees is not None and m not in args.degrees: continue
            ws=[tuple(map(int,t)) for t in re.findall(r'⟨(\d+), (\d+), (\d+), (\d+)⟩',data)]
            verify(m,p,ws)
            if args.lean:
                case=Path(d)/f'MooreCase{m}.lean'
                case.write_text(core+block+f'\n#print axioms checked{m}\n#print axioms checked_witness\nend MooreCert\n')
                subprocess.run([args.lean,str(case)],check=True)


if __name__=='__main__':
    main()
