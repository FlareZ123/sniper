#!/usr/bin/env python3
"""Independent stdlib verification of the literal rank-12 upper witness."""
from functools import reduce
from operator import xor
from pathlib import Path
L = [1, 1, 6, 6, 2, 2, 208, 1, 1, 6, 4, 2, 210, 208, 32, 32, 8, 14, 66, 16, 208, 32, 40, 8, 72, 64, 128, 192, 256, 288, 1032, 576, 64, 192, 192, 256, 1280, 1024, 1536, 512, 2048, 2048, 256, 1024, 1024, 512, 512, 2048, 2048]
P = [[1], [8], [3], [4, 10], [5], [6, 12], [13], [0], [7], [2], [9, 11], [4], [11, 13], [20], [15], [16, 22], [9, 17], [10, 18, 24], [11, 25], [12, 18, 26], [19, 27], [14], [21, 23], [16], [23, 25], [32], [25, 27], [34], [21, 29], [22, 30, 36], [23, 37], [24, 30, 38], [31, 39], [26, 32], [33], [28], [35, 37], [44], [37, 39], [46], [41], [48], [35], [36, 42], [43], [38, 44], [45], [40], [47]]
H = [0, 5, 10, 16, 19, 21, 25, 26, 28, 39, 43, 48]
def main():
    s = Path(__file__).with_name('grid77orientation.txt').read_text().splitlines()
    assert tuple(map(int,s[0].split())) == (7,7,12)
    arcs = [tuple(map(int,l.split())) for l in s[1:]]
    D = set(arcs)
    E = {(u,v) for u in range(49) for v in (u+1,u+7)
         if v<49 and (v-u==7 or u//7==v//7)}
    assert len(arcs)==len(D)==len(E)==84
    assert {tuple(sorted(a)) for a in D} == E
    assert all((v,u) not in D for u,v in D)
    assert len(L)==len(P)==49 and all(0<=x<4096 for x in L)
    assert all(len(q)==len(set(q)) and all((u,v) in D for u in q)
               for v,q in enumerate(P))
    assert all(reduce(xor,(L[u] for u in P[v]),0)==L[v] for v in range(49))
    assert len(set(H))==12 and [L[v] for v in H]==[1<<i for i in range(12)]
    print('PASS: 84 directed grid edges; 49 XOR equations; 76 selected arcs; 12 independent holes')
if __name__=='__main__':main()
