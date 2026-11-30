from itertools import combinations
def check(k, rows):
    U=set(range(1,2*k+1))
    D={frozenset(map(int,s)) for s in rows.split()}
    assert len(D)==len(rows.split())
    assert all(len(d)==k and d<=U and frozenset(U-d) not in D for d in D)
    for t in combinations(U,k-1):
        assert any(set(t)<=d for d in D), t
    print(k,len(D),'valid complement-free covering blocks')
check(3,'346 256 135 145 234 126')
check(4,'1234 1256 1278 1357 1368 1458 1467 2345 2346 2378 2478 2578 2678 3467 3468 3568 4567')
