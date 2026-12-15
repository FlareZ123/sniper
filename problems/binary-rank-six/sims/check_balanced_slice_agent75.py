"""Exact scalar checks for the balanced signed-slice partition theorem.
The manuscript proves the unbounded theorem; these are finite cross-checks.
"""
from fractions import Fraction as F
from math import comb


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def table(d):
    k = d // 2
    P, Q, s = C(d-1, k-1), C(d-1, k), C(d-2, k-1)
    W = {}
    for w in range(1, d+1):
        for a in range(w+1):
            b = w-a
            h = C(d-w, k-a)
            W[a,b] = h * (F(a,P) + F(b,Q))
    return k, P, Q, s, W


# Exact small odd cases used in the proof (no asymptotic inference).
expected = {
    7: (F(1), F(11,15)),
    9: (F(13,14), F(3,4)),
    11: (F(8,9), F(34,45)),
    13: (F(19,22), F(25,33)),
}
for d, (all_wide, many_pos) in expected.items():
    k,P,Q,s,W = table(d)
    assert max(v for (a,b),v in W.items() if a+b >= 3) == all_wide
    assert max(v for (a,b),v in W.items() if a+b >= 3 and a >= 2) == many_pos
    assert many_pos < F(d-2,d-1)
    if d == 7:
        assert [(a,b) for (a,b),v in W.items() if a+b >= 3 and v == 1] == [(1,2)]
        assert C(4,2) == 6 > P-s == 5

# Cross-check the analytic rectangle and fractional-dual inequalities.
checks=0
for d in range(6,201):
    k,P,Q,s,W = table(d)
    A=F(d,d-1)
    R=F(d-2,d-1)
    assert s*(F(1,P)+F(1,Q)) == A
    assert P<=Q and s<P
    assert W[2,0] == F(2*(k-1),d-1) < 1
    assert W[0,2] == F(2*(d-k-1),d-1) <= 1
    assert all(v<=1 for ab,v in W.items() if ab!=(1,1))
    assert all(v<=R for (a,b),v in W.items() if a+b>=3 and d%2==0 and d>=8)
    assert all(v<R for (a,b),v in W.items() if a+b>=3 and a>=2 and d%2==1)
    if d%2:
        assert F(2*(k-1),d-1)<R
        assert F(k,d-k)<R
        assert F(k,d) < R
    assert (P-s)*(F(1,P)+F(1,Q)) < 1
    # Fractional partition: full mixed rectangles with weight 1/(d-k),
    # all negative stars with weight 1-k/(d-k).
    assert F(d-k,d-k)==1
    assert F(k,d-k)+1-F(k,d-k)==1
    primal=F(d*(d-1),d-k)+d*(1-F(k,d-k))
    wp,wn=F(1,s)-F(1,Q),F(1,Q)
    assert 0<wp<=F(1,P) and wn>0
    assert primal==d*(P*wp+Q*wn)==d*(2-F(1,d-k))
    for (a,b),v in W.items():
        assert C(d-a-b,k-a)*(a*wp+b*wn)<=1
        checks+=1

# Rank-six original witness: independently check the whole column-subset
# geometry, not an optimization solver or a floating-point rank test.
from itertools import combinations
rows=[sum(1<<i for i in S) for S in combinations(range(6),3)]
M=[x | ((63^x)<<6) for x in rows]
assert len(M)==20 and all(x.bit_count()==6 for x in M)
assert all(sum(x>>j&1 for x in M)==10 for j in range(12))
maxarea=[0]*13
heavy=[]
for mask in range(1,1<<12):
    H=sum(x&mask==mask for x in M)
    w=mask.bit_count()
    maxarea[w]=max(maxarea[w],w*H)
    if w*H==12:
        heavy.append(mask)
        assert w==2 and (mask&63).bit_count()==1 and (mask>>6).bit_count()==1
assert maxarea[1:7]==[10,12,9,8,5,6] and maxarea[7:]==[0]*6
assert len(heavy)==30
for U,V in combinations(heavy,2):
    if U&V:
        assert any(x&(U|V)==U|V for x in M)
print(f'PASS balanced-slice scalar types {checks}; exact d=7,9,11,13 table; all 4095 rank-six column masks')
