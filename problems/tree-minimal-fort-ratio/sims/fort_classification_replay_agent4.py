#!/usr/bin/env python3
"""Compile/replay exact finite and interval certificates for all-order classification.

Python 3 + GNU C++17 + Boost.Multiprecision headers. By default compiles and
runs all certificates; --tables accepts existing exact, diameter, radius CSVs.
"""
import argparse
import csv
import pathlib
import re
import subprocess
import sys
import tempfile


def expected_radius(n):
    if n <= 3:
        return 1, None
    if n <= 18:
        return (n-1)*(n-2)//2, None
    if n == 22:
        return 348, [4,4,4,5]
    k = (n+3)//5
    a = 5*k-(n-1)
    return 3**a*4**(k-a)+3*a+6*(k-a), [3]*a+[4]*(k-a)


def table(path, end):
    rows = list(csv.DictReader(open(path, newline='')))
    assert [int(r['n']) for r in rows] == list(range(1, end+1))
    return {int(r['n']):r for r in rows}


def verify(exact, diameter, radius):
    E = table(exact,159)
    D = table(diameter,81)
    H = table(radius,81)
    P = [0,1,1,1]
    for n in range(4,160): P.append(P[n-2]+P[n-3])
    for n in range(1,160):
        path_wins = n<=3 or 77<=n<=79 or n>=82
        value = P[n] if path_wins else expected_radius(n)[0]
        e = E[n]
        assert int(e['M']) == value, (n,e,value)
        assert int(e['path']) == P[n]
        if path_wins:
            assert int(e['nonpath']) < value, (n,e)
        else:
            assert int(e['nonpath']) == value and P[n]<value
        if n<=81:
            d,h = D[n],H[n]
            assert int(d['M']) == value
            if not path_wins:
                assert int(d['diameter_ge_5']) < value
            rv,part = expected_radius(n)
            assert int(h['M_radius_le_2']) == rv
            parts = [[int(v) for v in group.split()] for group in re.findall(r'\[([^]]*)\]',h['partitions'])]
            assert len(parts)==int(h['num_root_partitions'])
            if n>=19:
                assert parts == [part], (n,parts,part)
            elif n>=3:
                assert sorted(parts)==sorted([[0]*(n-1),[n-2]])
            elif n==2:
                assert parts==[[0]]
            else:
                assert parts==[[]]
    print('PASS: exact M_n and unique unrooted extremizer for 1<=n<=159; last nonpath order 81')
    print('PASS: all nonpath winning orders have radius<=2 and the listed unique shape')


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--tables', nargs=3, metavar=('EXACT','DIAMETER','RADIUS'))
    args=parser.parse_args()
    root=pathlib.Path(__file__).resolve().parent
    subprocess.run([sys.executable,str(root/'fort_norm_induction_agent4.py')],check=True)
    if args.tables:
        verify(*args.tables)
        return
    with tempfile.TemporaryDirectory() as td:
        td=pathlib.Path(td)
        paths=[]
        for name,argv in [('fort_exact_agent4',['159']),('fort_diameter_agent4',['81']),('fort_height_two_agent4',[])]:
            binary=td/name
            subprocess.run(['g++','-O3','-std=c++17',str(root/(name+'.cpp')),'-o',str(binary)],check=True)
            path=td/(name+'.csv')
            with open(path,'w') as f:subprocess.run([str(binary),*argv],stdout=f,check=True)
            paths.append(path)
        verify(*paths)

if __name__=='__main__':main()
