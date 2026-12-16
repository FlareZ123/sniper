#!/usr/bin/env python3
"""Independent exact enumeration of Appendix A of arXiv:2611.25115v1.
The numbers in SOURCE are transcribed from the indexed PDF text at
https://arxiv.cnoctave.top/pdf/2611.25115 (printed pp. 11--14), in columns
as displayed by the text extraction. They are data, not generated outputs.
Only standard Python; no imported earlier solver. Exhaustive BFS over
literal valid ordered tuples, with no restriction on intermediate length.
"""
from itertools import permutations
from collections import Counter, deque

SOURCE3 = '''
123 164 263 365
124 165 264 415
125 175 265 425
132 213 274 435
134 214 314 436
135 215 315 456
142 234 324 465
143 235 325 475
145 243 345 476
152 245 346 526
153 253 354 536
154 254 356 546
162 256 364
'''
# Page 12, row-major in text extraction.
SOURCE4_PAGE12 = '''
1234 1456 1753 2436
1235 1462 1754 2453
1243 1463 1756 2456
1245 1465 1762 2463
1246 1475 1763 2465
1253 1523 1764 2513
1254 1524 1765 2514
1256 1526 1864 2516
1263 1532 1873 2534
1264 1534 2134 2536
1265 1536 2135 2543
1273 1542 2143 2546
1283 1543 2145 2563
1324 1546 2146 2564
1325 1562 2153 2576
1342 1563 2154 2613
1345 1564 2156 2614
1346 1574 2163 2615
1352 1623 2164 2634
1354 1624 2165 2635
1356 1625 2173 2643
1362 1632 2183 2645
1364 1634 2314 2647
1365 1635 2315 2653
1372 1642 2345 2654
1375 1643 2346 2657
1376 1645 2354 2673
1384 1652 2356 2674
1423 1653 2364 2675
1425 1654 2365 2713
1426 1723 2374 2735
1432 1732 2375 2736
1435 1735 2413 2745
1436 1736 2415 2746
1452 1745 2416 2753
1453 1746 2435 2754
'''
# Page 13, column-major in text extraction.
SOURCE4_PAGE13 = '''
2756 2763 2764 2765 2783 2786 2836 2845 2854 2863 2867 2876
3124 3125 3145 3146 3154 3156 3164 3165 3175 3176 3214 3215
3245 3246 3254 3256 3264 3265 3274 3275 3415 3416 3425 3426 3456 3465
3476 3514 3516 3524 3526 3546 3547 3564 3567 3574 3576 3614
3615 3624 3625 3645 3647 3654 3657 3674 3675 3726 3745 3746
3754 3756 3764 3765 3785 3827 3845 4125 4126 4135 4136 4156 4165 4175
4215 4216 4235 4236 4256 4265 4315 4316 4325 4326 4356 4365 4376
4516 4526 4536 4537 4567 4576 4586 4615 4625 4627 4635 4637
4657 4675 4678 4685 4687 4715 4726 4735 4736 4756 4765 4768 4786
4857 4867 4875 4876 5126 5136 5146 5216 5236 5246 5276 5316
5326 5346 5367 5376 5416 5426 5436 5467 5476 5486 5627 5637
5647 5687 5726 5736 5746 5837 5846 5867 5876 6257 6347 6357 6437 6457
'''
SOURCE4_PAGE14 = '''6478 6487 6527 6537 6547 6587 6748 6827 6847 7468 7648'''

def source(text, k, count):
    seq = [tuple(map(int, x)) for x in text.split()]
    assert len(seq) == count == len(set(seq)), (len(seq), count, len(set(seq)))
    assert all(len(x) == k and len(set(x)) == k and min(x)>0 and x[0]<x[-1] for x in seq)
    return set(seq)

def legal(n, s):
    return len(s)==len(set(s)) and all(0<x<=n for x in s)

def neighbors(n, s):
    for i, a in enumerate(s):
        if i+1<len(s):
            v=s[:i]+(a+s[i+1],)+s[i+2:]
            if legal(n,v): yield v
        for x in range(1,a):
            v=s[:i]+(x,a-x)+s[i+1:]
            if legal(n,v): yield v

def census(n, k):
    # BFS only components touching exact-max starts. Since sum is preserved,
    # this avoids irrelevant totals but never truncates the reachable component.
    comp={}
    failures=set()
    starts=0
    for s in permutations(range(1,n+1),k):
        if n not in s or s[0]>s[-1]: continue
        starts+=1
        if s not in comp:
            q=deque([s]); comp[s]=s
            while q:
                u=q.popleft()
                for v in neighbors(n,u):
                    if v not in comp:
                        comp[v]=s; q.append(v)
                    else:
                        assert comp[v]==s, (u,v,comp[v],s)
        if comp.get(s[::-1]) != comp[s]: failures.add(s)
    # For exact-max starts one chooses the location of n, then orders k-1
    # distinct entries from the other n-1. Reversal has no fixed points.
    from math import prod
    assert starts == k*prod(range(n-k+1,n))//2
    return failures, starts, len(comp)

def main():
    s3=source(SOURCE3,3,51)
    s4=source(SOURCE4_PAGE12+SOURCE4_PAGE13+SOURCE4_PAGE14,4,307)
    print('source page counts:',*(len(x.split()) for x in [SOURCE3,SOURCE4_PAGE12,SOURCE4_PAGE13,SOURCE4_PAGE14]))
    for k, wanted in [(3,s3),(4,s4)]:
        all_bad=set()
        for n in range(k,10):
            bad,starts,states=census(n,k)
            print(f'k={k} n={n}: starts={starts} visited={states} irreversible={len(bad)}')
            all_bad |= bad
        print('only computed:',sorted(all_bad-wanted),'only extracted source:',sorted(wanted-all_bad))
        assert all_bad==wanted
        print(f'PASS exact set equality k={k}: {len(all_bad)}')

if __name__=='__main__': main()
