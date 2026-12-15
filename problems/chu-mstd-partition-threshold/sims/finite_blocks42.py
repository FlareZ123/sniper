#!/usr/bin/env python3
"""Exact certificates for the finite-block/constant-surplus theorem.
No optimization library is needed; LP discovery is not part of verification.
"""
from math import gcd

P = (0, 2, 3, 4, 7, 11, 12, 14)
Q = tuple(sorted(14 - x for x in P))
U = tuple(sorted(set(P) | set(Q)))

# First line is multiplicity r; subsequent lines (a,d,w) give
# w copies each of a+dP and its reflection in (n-1)/2.
COVER73 = """37296256
0 1 7499542
14 -1 2245486
1 1 13203121
2 1 4420709
20 -1 4088038
21 -1 3739326
14 1 2509001
15 1 392453
16 1 4308983
31 -1 1957597
33 -1 2454827
38 -1 1727056
27 1 1330570
28 -2 10905032
29 -2 12208003
2 2 5242811
31 -2 6556837
32 -2 1267852
33 -2 7464423
41 -2 6317215
44 -2 505359
17 2 2876705
46 -2 9036283
47 -2 730588
22 2 1092411
42 -3 6662506
1 3 5047062
44 -3 9821882
45 -3 4364417
52 -3 5710733
13 3 793258
56 -4 1917864
3 4 3426853
62 -4 5977160
8 4 877344
0 5 8065826
1 5 3419035"""

COVER128 = """6406032937154656
14 -1 2377317680735956
1 1 1667085306476553
2 1 2156605200895506
4 1 300170314422860
20 -1 532629380014487
21 -1 841033374122267
22 -1 839965920590057
16 1 412141695817397
42 -1 8942545478668
32 1 993379816784350
39 1 963860846518548
52 1 16292507831180
53 1 239537141779716
69 -1 1485148767744875
28 -2 543884916511257
1 2 2379727702651299
30 -2 1255731780439700
41 -2 318890218770374
48 -2 206179983426090
49 -2 1053857530140679
51 -2 137838829746868
30 2 385685362272236
61 -2 96394971785065
64 -2 957285094643675
45 2 598828333286993
4 3 313240293268863
53 -3 1271145659544606
21 3 1629023621557877
25 3 144410516324572
26 3 1398105301865394
56 -4 360790818175902
4 4 846697246243814
67 -4 728612766939592
78 -4 1152483071088142
23 4 173627685217759
84 -4 547529187927627
29 4 163334570660546
31 4 1231367772548806
33 4 1651715067159136
70 -5 539817118683628
72 -5 69701548562588
7 5 88716573479396
89 -5 703554305756867
91 -5 1761076737763384
28 5 1042679846494036
1 6 363814551030920
86 -6 487191764889670
87 -6 90449548278230
90 -6 846852254224665
10 6 1494658549753885
11 6 888820594921585
96 -6 71704555962822
13 6 994283025066717
101 -7 2271180401663917
102 -7 578349659335803
5 7 202614727131298
6 7 770159090646181
106 -7 1030592125292219
9 7 496037279471097
110 -7 1012735780997021
0 8 588817026052029
2 8 59484961631236
119 -8 419067291742878
126 -9 1995405376995884"""

MINOR1 = [18,5,14,6,24,17,29,23,10,36,22,13,38,33,37,21,20,2,19,27,42,31,7,34,41,12,8,28,35,32,43,25]
MINOR2 = [3,14,2,20,25,17,4,13,40,36,31,39,29,37,8,30,7,23,38,32,33,18,34,22,12,11,27,28,15,1,19,0]


def excess(xs):
    return len({x+y for x in xs for y in xs}) - len({x-y for x in xs for y in xs})


def check_cover(n, cert):
    rows = cert.splitlines()
    r = int(rows[0])
    count = [0]*n
    for row in rows[1:]:
        a, d, w = map(int, row.split())
        assert d != 0 and w > 0
        tile = {a+d*p for p in P}
        assert len(tile) == 8 and min(tile) >= 0 and max(tile) < n
        for x in tile:
            count[x] += w
            count[n-1-x] += w
    assert count == [r]*n
    print(f"exact {n}-point multicover: {len(rows)-1} reflected pairs, r={r}")
    return r


def det_bareiss(matrix):
    a = [row[:] for row in matrix]
    n = len(a)
    sign, prev = 1, 1
    for k in range(n-1):
        if a[k][k] == 0:
            j = next((j for j in range(k+1,n) if a[j][k]), None)
            if j is None:
                return 0
            a[k], a[j] = a[j], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                numerator = pivot*a[i][j]-a[i][k]*a[k][j]
                q, rem = divmod(numerator,prev)
                assert rem == 0
                a[i][j] = q
            a[i][k] = 0
        prev = pivot
    return sign*a[-1][-1]


def check_lattice():
    # Column numbering: d=1,2; lower endpoint ascending; orientation +,-.
    edges = [set((a if sig==1 else a+14*d)+sig*d*p for p in P)
             for d in (1,2) for a in range(32-14*d) for sig in (1,-1)]
    assert len(edges) == 44
    assert all(len(e)==8 and min(e)>=0 and max(e)<32 for e in edges)
    ds=[]
    for inds in (MINOR1,MINOR2):
        assert len(inds)==len(set(inds))==32
        ds.append(det_bareiss([[int(x in edges[i]) for i in inds] for x in range(32)]))
    assert ds == [32,24] and gcd(*ds)==8
    print("integer lattice: two determinants 32,24; index exactly 8")


def main():
    assert len(P)==len(Q)==8 and excess(P)==excess(Q)==1
    assert len(U)==9 and set(U)-set(P)=={10} and set(U)-set(Q)=={4}
    check_cover(73,COVER73)
    check_cover(128,COVER128)
    check_lattice()
    assert 73%8==1 and 72//8==9 and 128==2**7
    print("PASS: exact certificates for coprime perfect finite blocks")

if __name__ == '__main__':
    main()
