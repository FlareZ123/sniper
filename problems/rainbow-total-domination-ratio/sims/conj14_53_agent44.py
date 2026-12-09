from functools import lru_cache
from collections import Counter
C=(range(3),range(3,7),range(7,13),range(13,19))
EDGES=((0,1),(0,2))+tuple((i,i+1) for i in range(3,19,2))
# First 34-row construction obtained by two successive two-out/one-in swaps.
T=(8340,8386,8468,8513,8514,16532,16578,16660,16705,16706,32905,32908,33036,34826,34833,34834,36874,36881,36882,65673,65676,65804,66058,66065,66066,66570,66577,66578,131234,131361,131362,262306,262433,262434)
ROWS=tuple(tuple(i for i in range(19) if t>>i&1) for t in T)
ALL=(1<<19)-1
assert len(T)==len(set(T))==34
assert all(t.bit_count()==4 and all(sum(t>>i&1 for i in c)==1 for c in C) for t in T)
N=[1<<i for i in range(19)]
for i,j in EDGES:N[i]|=1<<j;N[j]|=1<<i
C_MASK=[sum(1<<i for i in c) for c in C]
G=N[:]+[1<<(19+j) for j in range(len(T))]
for j,t in enumerate(T):
    G[19+j]|=t
    for i in ROWS[j]:G[i]|=1<<(19+j)
assert sum(x.bit_count()-1 for x in G)==2*146
# All rows meet the star, and each matching edge has an endpoint in a row.
assert all(any(t&(3<<i) for t in T) for i in range(3,19,2))
# Each support has a same-color neighbor; every empty vertex sees every color.
assert all((N[i]&C_MASK[j]&~(1<<i)) for j,c in enumerate(C) for i in c)
def union(xs):
    u=0
    for x in xs:u|=x
    return u
assert union(G[i] for i in (0,1,2,3,5,7,9,11,13,15,17))==(1<<53)-1
@lru_cache(None)
def cover(R):
    if not R:return 0
    v=min((v for v in range(19) if R>>v&1),key=lambda v:sum(t>>v&1 for t in T))
    return min((1+cover(R&~t) for t in T if t>>v&1),default=20)
H=Counter(); minslack=20
for S in range(1<<19):
    s=S.bit_count()
    if s>10:continue
    U=tuple(t for t in T if not S&t)
    r=10-s-len(U)
    if r<0:H['forced']+=1;continue
    R=ALL^union([union(U),union(N[i] for i in range(19) if S>>i&1)])
    if any((R&c).bit_count()>r for c in C_MASK):H['color']+=1;continue
    k=cover(R)
    assert k>r,(S,U,R,k,r)
    H['exact cover']+=1
    minslack=min(minslack,k-r)
print('PASS: n=53, m=146, gamma=11, gamma_4rt<=19')
print('support subsets:',sum(H.values()),'histogram:',dict(H),'cache:',cover.cache_info(),'min slack:',minslack)
print('Rows:',ROWS)
