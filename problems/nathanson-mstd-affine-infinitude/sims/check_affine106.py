from itertools import combinations
from math import gcd, comb, isqrt

H={0,2,3,4,7,11,12,14}
def s(a,b): return {x+y for x in a for y in b}
def d(a,b): return {x-y for x in a for y in b}
assert len(s(H,H))==26 and len(d(H,H))==25
fringes=[
({0,2,3},{11,12,14},0),
({11,12,14},{0,2,3,4},0),
({0,2,3,7},{7,11,12,14},0),
({7,11,12,14},{0,2,3,4,7},1),
({0,2,3,7,11},{3,7,11,12,14},0),
({3,7,11,12,14},{0,2,3,4,7,11},1),
({0,2,3,7,11,12},{2,3,7,11,12,14},0),
({2,3,7,11,12,14},{0,2,3,4,7,11,12},1)]
for q,(l,r,c) in enumerate(fringes,6):
    assert len(l)+len(r)==q and l<=H and r<=H
    assert len(s(l,l))+len(s(l,H))+len(s(H,r))+len(s(r,r))-2*len(d(H,l)|d(r,H))-2*len(d(r,l))==c
    for ell in (1,2,3,7):
        for m in (29,31,100,10001):
            a=l|{x+i*m for i in range(1,ell+1) for x in H}|{x+(ell+1)*m for x in r}
            assert len(a)==8*ell+q
            assert len(s(a,a))-len(d(a,a))==2*ell-1+c
            assert gcd(*(x-min(a) for x in a))==1
            assert max(a)-min(a)==(ell+1)*m+max(r)-min(l)
witnesses=[
(11,{0,2,4},{0,1,2,6,7},{3,5,7},48,47),
(12,{0,3,6},{0,1,4,5,9,10},{4,7,10},58,57),
(13,{0,2,3,5},{0,1,2,7,8},{3,5,6,8},62,61)]
for n,l,b,r,sc,dc in witnesses:
    pts={(x,j) for j,row in enumerate((l,b,r)) for x in row}
    assert len(pts)==n
    assert len({(x+u,y+v) for x,y in pts for u,v in pts})==sc
    assert len({(x-u,y-v) for x,y in pts for u,v in pts})==dc
    for m in (21,29,100,10001):
        a={x+m*y for x,y in pts}
        assert len(a)==n and len(s(a,a))==sc and len(d(a,a))==dc
        assert gcd(*(x-min(a) for x in a))==1
        assert max(a)-min(a)==2*m+max(r)
# Exhaustive tiny arithmetic certificate for the nice-class forcing bound.
for n in (9,10):
    N=comb(n,2); S=comb(n+1,2)
    for delta in range(3,(S-2)//2+1):
        q,r=divmod(N-2,delta-2)
        Emin=(delta-2-r)*comb(q,2)+r*comb(q+1,2)
        assert Emin>2*(S-2*delta-2)
assert all(65521%p for p in range(2,isqrt(65521)+1))
assert 8**9<65521**2
print("Independent witness/fringe/nice-class checks PASS")
