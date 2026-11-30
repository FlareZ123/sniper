from itertools import combinations
def check(k, rows):
    U=set(range(1,2*k+1))
    D={frozenset((int(c,16) for c in s)) for s in rows.split()}
    assert len(D)==len(rows.split())
    assert all(len(d)==k and d<=U and frozenset(U-d) not in D for d in D)
    for t in combinations(U,k-1):
        assert any(set(t)<=d for d in D), t
    print(k,len(D),'valid complement-free covering blocks')
check(3,'346 256 135 145 234 126')
check(4,'1234 1256 1278 1357 1368 1458 1467 2345 2346 2378 2478 2578 2678 3467 3468 3568 4567')

check(5,'1367a 2567a 1578a 14567 3457a 12456 1259a 24578 1268a 23579 13459 12369 23467 1469a 12358 12357 2589a 35678 1356a 24569 45789 34568 3589a 15689 23568 2345a 1489a 1458a 4678a 13468 12678 34689 1247a 13789 2468a 26789 13478 2378a 3468a 2369a 6789a 12489 23489 5689a 2479a 1234a 35679 4569a 3479a 14679 1579a 1389a 12379')
