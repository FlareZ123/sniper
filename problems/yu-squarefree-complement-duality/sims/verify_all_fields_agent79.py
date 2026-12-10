"""Exact integer checks for A48's S4 proof and A79's all-fields companion."""
from collections import Counter
from itertools import combinations

SUPPORT = [126,243,359,371,455,473,603,742,918,945,1254,1357,1370,1433,1716,1930,2362,2589,2659,2709,2732,2830,2835,3099,3117,3149,3155,3298,3425,3524,3610,3905]
A48 = dict([(23,-1),(141,-1),(57,-1),(225,-1),(102,1),(90,1),(178,1),(92,-1),(180,-1)])

def masks(n,k):
    return [s for s in range(1 << n) if s.bit_count() == k]

def squarefree_mul(f,g):
    r = Counter()
    for i,a in f.items():
        for j,b in g.items():
            if not (i&j):
                r[i|j] += a*b
    return {i:a for i,a in r.items() if a}

def pairing(f,P):
    return [{j:f[i|j] for j in P if not (i&j) and f.get(i|j,0)} for i in P]

def bareiss(a):
    a = [r[:] for r in a]
    n = len(a); prev = sign = 1
    for k in range(n-1):
        p = next((p for p in range(k,n) if a[p][k]),None)
        if p is None: return 0
        if p != k:
            a[p],a[k] = a[k],a[p]; sign = -sign
        pivot = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num = a[i][j]*pivot - a[i][k]*a[k][j]
                assert num % prev == 0
                a[i][j] = num//prev
            a[i][k] = 0
        prev = pivot
    return sign*a[-1][-1]

def unit_certificate(rows,P):
    rows = [r.copy() for r in rows]
    active = set(range(len(P)))
    pivots,ops = [],[]
    def update(i,j,sgn):
        assert i != j and sgn in (-1,1)
        for m,c in rows[j].items():
            rows[i][m] = rows[i].get(m,0)-sgn*c
            if rows[i][m] == 0: del rows[i][m]
        assert all(abs(c)==1 for c in rows[i].values())
        ops.append((i,j,sgn))
    while active:
        degrees = Counter(x for i in active for x in rows[i])
        _,_,_,i,x = min(((len(rows[i])-1)*(degrees[x]-1),len(rows[i]),degrees[x],i,x)
                      for i in active for x,c in rows[i].items() if abs(c)==1)
        active.remove(i); c=rows[i][x]; pivots.append((i,x))
        for j in sorted(active):
            if x in rows[j]: update(j,i,rows[j][x]*c)
    for k in range(len(pivots)-1,-1,-1):
        i,x=pivots[k]
        assert list(rows[i]) == [x]
        for j,_ in pivots[:k]:
            if x in rows[j]: update(j,i,rows[j][x]*rows[i][x])
    assert all(len(r)==1 for r in rows)
    perm=[next(iter(r)) for r in rows]
    assert sorted(perm)==P
    sign=(-1)**sum(perm[i]>perm[j] for i in range(len(P)) for j in range(i+1,len(P)))
    for r in rows: sign *= next(iter(r.values()))
    return sign,ops

def main():
    assert all(0<=m<256 and m.bit_count()==4 for m in A48)
    assert squarefree_mul(A48,{3:1,5:1}) == {}
    P=masks(8,2); R=pairing(A48,P)
    assert len(P)==28
    assert bareiss([[r.get(j,0) for j in P] for r in R])==4
    print("A48: all coefficients cancel, complementary determinant 4")
    assert len(SUPPORT)==len(set(SUPPORT))==32
    assert all(0<=s<4096 and s.bit_count()==6 and s&7 for s in SUPPORT)
    f=dict.fromkeys(SUPPORT,1)
    assert squarefree_mul(f,{7:1}) == {}
    P=masks(12,3); assert len(P)==220
    R=pairing(f,P)
    assert R==[{s^i:1 for s in SUPPORT if s&i==i} for i in P]
    d,ops=unit_certificate(R,P)
    assert d==1 and len(ops)==435
    print("A79: monomial annihilator, 220 unit pivots, 435 row operations, complementary determinant +1")
    # Independent dense fraction-free determinant:
    assert bareiss([[r.get(j,0) for j in P] for r in R])==1
    print("Independent dense Bareiss determinant +1")
if __name__=="__main__":
    main()
