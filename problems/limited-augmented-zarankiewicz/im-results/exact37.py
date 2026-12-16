"""Literal strict forbidden-pattern witness checker; cells encoded as 6*i+j."""
N=6

def check(B,pairs,target=None):
    m=len(B);occ=list(B);seen=set()
    for a,b in pairs:
        assert a!=b
        for h in (a,b):
            i,j=divmod(h,N);assert 0<=i<m and h not in seen and not B[i]>>j&1
            seen.add(h);occ[i]|=1<<j
    for a,b in pairs:
        i,j=divmod(a,N);p,q=divmod(b,N)
        if i!=p and j!=q:assert not(occ[i]>>q&1 and occ[p]>>j&1)
        for k in range(m):
            if k in (i,p):continue
            for l in range(N):
                if l in (j,q):continue
                assert not all(occ[r]>>s&1 for r,s in [(k,l),(k,j),(k,q),(i,l),(p,l)])
    if target is not None:assert len(pairs)==target
    return True

