"""Exact finite module verifier, no external dependencies."""
from itertools import combinations
cases = {
7: [
([12908,7508,1643,13701,11714,10949,2359,11832,5722,5541,926,12530,11019,6329],[0,4,1,1,0,5,1,5,2,2,4,3,3,0],[0,1,7]),
([58982,65041,53737,30436,56738,27037,38797,35708,23796,44235,13147,58290,42334,24107,10559,6871],[3,3,5,2,1,4,5,0,2,1,4,4,0,3,2,5],[0,1,4,14])],
8: [
([3380,876,2643,5346,8421,411,12318,11320,5667,14598,6537,9861,10056,6864],[1,3,3,5,6,5,0,1,2,4,4,0,6,2],[0,1,2]),
([3380,876,2643,5346,8421,411,12318,11320,5667,14598,6537,9861,10056,6864],[5,3,6,4,4,2,3,5,1,2,0,1,0,6],[0,1,2]),
([3380,876,2643,5346,8421,411,12318,11320,5667,14598,6537,9861,10056,6864],[2,1,1,4,2,0,3,6,6,5,4,5,0,3],[0,3,5])],
9: [
([9416,14864,1392,5889,9478,6340,8357,865,668,2442,4125,12834,3114,2131],[0,0,0,0,0,0,0,1,1,1,1,1,1,1],[0,1,7])]
}
def profile(d,r,H,owner,witness):
    n=len(H); allv=(1<<n)-1
    assert len(owner)==n and all(0<=j<r for j in owner)
    assert all(0<=row<=allv and not(row>>v&1) and row.bit_count()==n-d for v,row in enumerate(H))
    assert all((H[v]>>w&1)==(H[w]>>v&1) for v in range(n) for w in range(n))
    C=[allv^h for h in H]
    seen=1
    for _ in range(n):
        for v in range(n):
            if seen>>v&1: seen|=C[v]
    assert seen==allv and set(owner)==set(range(r))
    cover=0
    assert len(set(witness))==len(witness)<d-1
    for v in witness: cover|=C[v]
    assert cover==allv
    # Exact dynamic program on remaining uncovered vertices.
    dp=[0]*(1<<n)
    for s in range(1,1<<n):
        v=(s&-s).bit_length()-1
        dp[s]=1+min(dp[s&~c] for c in C if c>>v&1)
    target=[sum(1<<v for v,j in enumerate(owner) if x>>j&1) for x in range(1<<r)]
    return [dp[t] for t in target]
for d,cs in cases.items():
    r={7:6,8:7,9:2}[d]
    cost=[profile(d,r,*c) for c in cs]
    total=[sum(p[x] for p in cost) for x in range(1<<r)]
    assert all(total[x]>x.bit_count() for x in range(1,1<<r))
    assert all(sum(a.count(j) for h,a,w in cs)==d-2 for j in range(r))
    assert all(0<sum(sum(a[v]==j for v in w) for h,a,w in cs)<d-2 for j in range(r))
    assert total[-1]==sum(len(w) for h,a,w in cs)==r+{7:1,8:2,9:1}[d]
    print(d,r,[min(total[x] for x in range(1<<r) if x.bit_count()==s) for s in range(r+1)])
# Odd-degree circulant check of the exceptional k=4 instance; general proof in manuscript.
S={1,2,7,9,11,16,17}
assert {(a-b)%18 for a in S for b in S}==set(range(18))
print("PASS")
