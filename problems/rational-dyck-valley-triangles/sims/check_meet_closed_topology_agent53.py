from itertools import product, combinations
from functools import lru_cache


def meet(a,b): return tuple(map(min,zip(a,b)))
def lt(a,b): return all(x<y for x,y in zip(a,b))
def closed(S): return all(meet(a,b) in S for a,b in combinations(S,2))
def comparable(a,b): return lt(a,b) or lt(b,a)

@lru_cache(None)
def prove(S):
    S=frozenset(S)
    if not S: return
    assert closed(S)
    p=tuple(map(min,zip(*S)))
    assert p in S
    bad=[v for v in S-{p} if any(x==y for x,y in zip(v,p))]
    if not bad:
        assert all(lt(p,v) for v in S-{p})
        prove(tuple(sorted(S-{p})))
        return
    v=max(bad,key=lambda v:(sum(v),v))
    L={u for u in S-{v} if comparable(u,v)}
    D=S-{v}
    assert p in D-L and all(lt(v,u) and lt(p,u) for u in L)
    assert closed(D) and closed(L)
    prove(tuple(sorted(D))); prove(tuple(sorted(L)))


@lru_cache(None)
def betti(S):
    if not S: return (1,)  # reduced H_-1 of {empty}
    p=tuple(map(min,zip(*S)))
    out=[0]*(len(S)+1)
    for v in S:
        if v==p or lt(p,v): continue
        L=tuple(u for u in S if lt(v,u))
        for k,b in enumerate(betti(L)): out[k+1]+=b
    while out and out[-1]==0: out.pop()
    return tuple(out)


def rank(columns):
    pivots={}
    for c in columns:
        while c:
            j=c.bit_length()-1
            if j not in pivots:
                pivots[j]=c; break
            c^=pivots[j]
    return len(pivots)


def brute_betti(S):
    # Independent reduced simplicial homology over F_2, including empty face.
    faces=[[()]]
    while True:
        new=[f+(v,) for f in faces[-1] for v in S if not f or lt(f[-1],v)]
        if not new: break
        faces.append(new)
    ranks=[0]
    for k in range(1,len(faces)):
        ids={f:i for i,f in enumerate(faces[k-1])}
        cols=[sum(1<<ids[f[:j]+f[j+1:]] for j in range(k)) for f in faces[k]]
        ranks.append(rank(cols))
    ranks.append(0)
    out=[len(faces[k])-ranks[k]-ranks[k+1] for k in range(len(faces))]
    while out and out[-1]==0: out.pop()
    return tuple(out)


def board_census(shape):
    universe=tuple(product(*(range(n) for n in shape)))
    count=0
    for mask in range(1<<len(universe)):
        S={v for i,v in enumerate(universe) if mask>>i&1}
        if closed(S):
            key=tuple(sorted(S))
            prove(key)
            assert betti(key)==brute_betti(key), (key,betti(key),brute_betti(key))
            count+=1
    return count


def critical_counts(B,A):
    # Independent DP counts all shelling-critical facets, excluding final gap
    # from the non-diagonal requirement. Every gap must have min=1.
    points=[(x,y) for x in range(1,B) for y in range(1,A) if B*y>=A*x]
    dp={(0,0):[1]+[0]*A}
    for x,y in points+[(B,A)]:
        row=[0]*(A+1)
        predecessors=[(x-1,v) for v in range(y-1)]+[(u,y-1) for u in range(x-1)]
        if (x,y)==(B,A): predecessors.append((x-1,y-1))
        for p in predecessors:
            if p not in dp: continue
            for i,c in enumerate(dp[p][:-1]): row[i+1]+=c
        dp[x,y]=row
    return dp[B,A]


def rational_cat(B,A):
    dp={(0,0):1}
    for x in range(B+1):
        for y in range(A+1):
            if (x,y)==(0,0) or B*y<A*x: continue
            dp[x,y]=dp.get((x-1,y),0)+dp.get((x,y-1),0)
    return dp[B,A]

for shape in [(3,3),(2,2,3),(2,2,2,2)]:
    print('meet-closed boards',shape,board_census(shape),flush=True)
checked=0; top_wide=0; top_tight=0
for A in range(2,26):
    for B in range(A,61):
        h=critical_counts(B,A)
        B0=B+1 if B==A else B
        M=min(A,(B0+A)//3)
        assert [m for m,c in enumerate(h) if c] == list(range(2,M+1)), (B,A,h,M)
        if A>=3: assert h[2]==1
        else: assert h[2]==B//2-1
        if B0>=2*A:
            assert h[A]==rational_cat(B0-2*A,A),(B,A,h)
            top_wide+=1
        elif (B0+A)%3==0 and M>=2:
            assert h[M]==rational_cat(B0-M,A-M),(B,A,h)
            top_tight+=1
        checked+=1
print('PASS',checked,'rational rectangles;',top_wide,'wide top Betti;',top_tight,'tight top Betti;',prove.cache_info())

for A in range(2,9):
    for B in range(A,13):
        board=tuple((x,y) for x in range(1,B) for y in range(1,A) if B*y>=A*x)
        h=critical_counts(B,A)
        # t exponent is cardinality i = m-1 (sphere dimension i-1).
        expected=h[1:]
        while expected and expected[-1]==0: expected.pop()
        assert betti(board)==tuple(expected),(B,A,betti(board),expected)
print('PASS independent topology recursion versus critical-facet DP on 56 rational boards')
