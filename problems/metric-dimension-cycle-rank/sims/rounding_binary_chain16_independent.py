"""Independent graph/CSP replay for the binary omission-chain family."""
from collections import deque
from itertools import combinations, product

def bfs(g,s,deleted=-1):
    d={s:0}; q=deque([s])
    while q:
        x=q.popleft()
        for y in g[x]:
            if y!=deleted and y not in d: d[y]=d[x]+1; q.append(y)
    return d

def verify(k):
    assert k>=1
    r,b,a,B,z0,c,u,v=range(8)
    E={(r,a),(r,B),(r,b),(a,z0),(B,z0),(B,c),(c,v),(v,u),(u,a),(u,b)}
    cot={(a,z0),(u,b),(u,v)}; q=[c]; z=[z0]; arms=[]; n=8
    for i in range(1,k+1):
        q.append(n); n+=1; arm=list(range(n,n+i+2)); n+=i+2
        arms.append(arm); z.append(arm[-1])
        E.update({(q[-2],q[-1]),(q[-1],z[-1])}); cot.add((q[-1],z[-1]))
        E.update(zip([a]+arm,arm))
    E={tuple(sorted(e)) for e in E}; cot={tuple(sorted(e)) for e in cot}
    G=[set() for _ in range(n)]; T=[set() for _ in range(n)]
    for x,y in E:
        G[x].add(y); G[y].add(x)
        if (x,y) not in cot: T[x].add(y); T[y].add(x)
    h=bfs(T,r); D=[bfs(G,s) for s in range(n)]
    assert len(h)==n and h==D[r] and len(E)-len(cot)==n-1
    assert len(E)-n+1==k+3 and n==8+3*k+k*(k+1)//2
    for x in range(n): assert len(bfs(G,(x+1)%n,x))==n-1
    comps=[{a,z0}]+[{q[i],z[i]} for i in range(1,k+1)]
    fixed={r,b,u,v}; ends=set().union(*comps,fixed)
    assert all(D[b][x]-h[x]==1 for x in ends-fixed)
    clauses={}
    for x,y in combinations(range(n),2):
        dh=h[x]-h[y]
        if any(D[s][x]-D[s][y]!=dh for s in fixed): continue
        diff=frozenset(s for s in ends-fixed if D[s][x]-D[s][y]!=dh)
        assert diff
        if any(len(diff&C)>1 for C in comps): continue
        clauses.setdefault(diff,[]).append((x,y))
    expected={frozenset({a,z[i]}):(q[i],z[i]) for i in range(1,k+1)}
    expected.update({frozenset({z0,*q[1:i],z[i]}):(z0,arms[i-1][0]) for i in range(1,k+1)})
    expected[frozenset({z0,*q[1:]})]=(a,z0)
    assert set(clauses)==set(expected)
    assert all(clauses[C]==[tuple(sorted(pair))] for C,pair in expected.items())
    assert len(clauses)==2*k+1 and min(map(len,clauses))==2 and max(map(len,clauses))==k+1
    unique={a,*q[1:]}
    def bad(H): return {C for C in clauses if C<=H}
    assert not bad(unique)
    for i in range(1,k+1):
        assert bad((unique-{q[i]})|{z[i]})=={frozenset({a,z[i]})}
        H={z0,*q[1:]}; H.remove(q[i]); H.add(z[i])
        assert bad(H)=={frozenset({z0,*q[1:i],z[i]})}
    assert bad({z0,*q[1:]})=={frozenset({z0,*q[1:]})}
    if k<=12:
        sols=[]
        for choice in product(*map(sorted,comps)):
            H=set(choice)
            codes={tuple(D[s][x]-h[x] for s in sorted(ends-H)) for x in range(n)}
            ok=not bad(H); assert ok==(len(codes)==n)
            if ok: sols.append(H)
        assert sols==[unique]
    return n,len(E),len(clauses),max(map(len,clauses))

if __name__=="__main__":
    for k in (1,2,3,4,5,6,7,8,9,10,12,16): print(k,*verify(k),flush=True)
    print("PASS: independent graph, clause, and assignment replay")
