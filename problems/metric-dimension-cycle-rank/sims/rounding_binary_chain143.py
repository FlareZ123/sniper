"""Exact all-binary omission chain with unbounded essential clause arity.

The theorem is in ../im-results/binary-omission-chain-agent143.md.
No external dependencies. Every pair and every candidate clause is checked;
small instances additionally enumerate all 2**(k+1) assignments directly.
"""
from collections import deque
from itertools import combinations, product


def bfs(g, s, banned=None):
    d={s:0}; q=deque([s])
    while q:
        v=q.popleft()
        for w in g[v]:
            if w!=banned and w not in d:
                d[w]=d[v]+1;q.append(w)
    return d


def family(k):
    assert k>=1
    r,b,a,B,z0,c,u,v=range(8)
    E={(r,a),(r,B),(r,b),(a,z0),(B,z0),(B,c),(c,v),(v,u),(u,a),(u,b)}
    cot={(a,z0),(u,b),(u,v)}
    q=[c]; z=[z0]; arms=[]; n=8
    for i in range(1,k+1):
        q.append(n);n+=1
        arm=list(range(n,n+i+2));n+=i+2;arms.append(arm);z.append(arm[-1])
        E.add((q[-2],q[-1]));E.add((q[-1],z[-1]));cot.add((q[-1],z[-1]))
        E.update(zip([a]+arm,arm))
    E={tuple(sorted(e)) for e in E};cot={tuple(sorted(e)) for e in cot}
    G=[set() for _ in range(n)];T=[set() for _ in range(n)]
    for x,y in E:
        G[x].add(y);G[y].add(x)
        if (x,y) not in cot:T[x].add(y);T[y].add(x)
    H=bfs(T,r);D=[bfs(G,s) for s in range(n)]
    assert len(E)-len(cot)==n-1 and len(H)==n
    assert H==D[r]
    assert n==8+3*k+k*(k+1)//2 and len(E)-n+1==k+3
    assert all(len(bfs(G,(x+1)%n,x))==n-1 for x in range(n))
    fixed={r,b,u,v};ds=[{a,z0}]+[{q[i],z[i]} for i in range(1,k+1)]
    ends=set().union(*ds,fixed)
    assert all(D[b][x]-H[x]==1 for x in ends-fixed)
    expected={frozenset({a,z[i]}):(q[i],z[i]) for i in range(1,k+1)}
    expected.update({frozenset({z0,*q[1:i],z[i]}):(z0,arms[i-1][0]) for i in range(1,k+1)})
    expected[frozenset({z0,*q[1:]})]=(a,z0)
    pairs={};cl=[]
    for x,y in combinations(range(n),2):
        delta=H[x]-H[y]
        if any(D[s][x]-D[s][y]!=delta for s in fixed):continue
        diff=frozenset(s for s in ends-fixed if D[s][x]-D[s][y]!=delta)
        assert diff
        if any(len(diff&C)>1 for C in ds):continue
        cl.append(diff);pairs.setdefault(diff,[]).append((x,y))
    assert set(pairs)==set(expected)
    assert all(pairs[C]==[tuple(sorted(pair))] for C,pair in expected.items())
    assert len(cl)==2*k+1 and min(map(len,cl))==2 and max(map(len,cl))==k+1
    assert set().union(*cl)==ends-fixed
    assert not any(C<C2 for C,C2 in combinations(cl,2))
    # Each clause is essential: explicit assignments violating precisely that clause.
    unique={a,*q[1:]}
    def violated(holes):return {C for C in cl if C<=holes}
    assert not violated(unique)
    for i in range(1,k+1):
        C=frozenset({a,z[i]});assert violated((unique-{q[i]})|{z[i]})=={C}
        C=frozenset({z0,*q[1:i],z[i]})
        holes={z0,*q[1:]};holes.remove(q[i]);holes.add(z[i])
        assert violated(holes)=={C}
    assert violated({z0,*q[1:]})=={frozenset({z0,*q[1:]})}
    # Check direct signature injectivity of the unique selection.
    def resolves(holes):
        M=sorted(ends-holes)
        return len({tuple(D[s][x]-H[x] for s in M) for x in range(n)})==n
    assert resolves(unique)
    if k<=10:
        sols=[]
        for t in product(*map(sorted,ds)):
            h=set(t);ok=not violated(h)
            assert resolves(h)==ok
            if ok:sols.append(h)
        assert sols==[unique]
    return n,len(E)-n+1,len(cl),max(map(len,cl))


if __name__=='__main__':
    for k in (1,2,3,4,5,6,7,8,9,10,12,16,24,32):
        print('k,n,c,clauses,max_arity:',k,*family(k),flush=True)
