"""Exhaustive local lemma for one unprotected isolated degree-two vertex.
C has odd order 3 or 5; vertex 0 has internal neighbours 1,2 and no
external credit. All others have global degree >=3, hence at least
max(0,3-d_C(v)) neighbours already selected outside C.
Enumerate all residual pairs, with no connectivity assumption.
"""
from itertools import combinations
for n in (3,5):
    pairs=list(combinations(range(1,n),2))
    tested=0
    for mask in range(1<<len(pairs)):
        adj=[0]*n
        for i,j in [(0,1),(0,2)]+[p for k,p in enumerate(pairs) if mask>>k&1]:
            adj[i]|=1<<j; adj[j]|=1<<i
        credit=[0]+[max(0,3-adj[i].bit_count()) for i in range(1,n)]
        assert any(all((S>>i&1) or (adj[i]&S).bit_count()+credit[i]>=2 for i in range(n))
                   for S in range(1<<n) if S.bit_count()==n//2), (n,mask)
        tested+=1
    print(f'n={n}: {tested} cases; all locally 2-dominated within floor(n/2)')
