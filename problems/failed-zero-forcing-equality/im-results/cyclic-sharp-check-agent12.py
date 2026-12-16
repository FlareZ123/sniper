#!/usr/bin/env python3
"""Direct zero-forcing certificate, no classification assumption."""
from itertools import combinations

CERTS = {
    34:(1,2,8,13),37:(1,2,8,16),38:(1,2,7,14),39:(1,2,9,15),
    40:(1,2,10,15),41:(1,2,7,17),42:(1,2,10,16),43:(1,2,8,16),
    44:(1,2,10,17),48:(1,2,9,18,24),55:(1,15,21,22,25),
    59:(1,2,8,13,21),60:(1,5,10,17,18),66:(1,10,11,18,24),
    68:(2,4,16,17,26),70:(2,12,14,20,25),84:(1,13,14,21,24,30),
}

def check(n,reps):
    D=set(reps)|{(-x)%n for x in reps}
    assert 0 not in D
    full=(1<<n)-1
    H=[sum(1<<((v+a)%n) for a in D) for v in range(n)]
    G=[full^H[v]^(1<<v) for v in range(n)]
    assert all(H[a]>>b&1==H[b]>>a&1 for a,b in combinations(range(n),2))
    seen=1
    while True:
        nxt=seen
        for v in range(n):
            if seen>>v&1:nxt|=G[v]
        if nxt==seen:break
        seen=nxt
    assert seen==full
    def peels(W):
        W=sum(1<<v for v in W)
        while W:
            for v in range(n):
                if W>>v&1:continue
                z=G[v]&W
                if z and not z&(z-1):
                    W^=z
                    break
            else:return False
        return True
    for k in (1,2,3):
        assert all(peels(W) for W in combinations(range(n),k))
    yes=no=None
    for W in combinations(range(n),4):
        if peels(W):yes=W
        else:no=W
        if yes is not None and no is not None:break
    assert yes is not None and no is not None
    # After the first force on five whites the four remaining whites
    # are H-neighbors of the source. A second force would require a
    # different vertex to have three common H-neighbors with it.
    assert max((H[a]&H[b]).bit_count() for a,b in combinations(range(n),2))<=2
    print(n,'degree',len(D),'peelable4',yes,'fort-containing4',no,'F=Z=',n-4)

if __name__=='__main__':
    for n,reps in CERTS.items():check(n,reps)
