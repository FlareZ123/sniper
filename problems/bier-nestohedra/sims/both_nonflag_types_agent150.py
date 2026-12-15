"""Exact finite checks of the A150 both-nonflag stratum corollaries.

Independent generation from actual ideal and Alexander dual, not from
the asserted minimal-nonface hypergraph. Standard library only.
"""
from itertools import combinations
from math import factorial

def minimal_nonfaces(faces, n):
    return [s for s in range(1,1<<n) if s not in faces and all(s^(1<<i) in faces for i in range(n) if s>>i&1)]

def make(n,r,s):
    R=set(range(1,r+1)); S={1,*range(r+1,r+s)}
    rm=sum(1<<j for j in R); sm=sum(1<<j for j in S); full=(1<<n)-1
    dual={a for a in range(1<<n) if (not a&1 and a&rm!=rm) or not a&sm}
    K={a for a in range(1<<n) if full^a not in dual}
    mf=[frozenset(j for j in range(n) if m>>j&1) for m in minimal_nonfaces(K,n)]
    mf += [frozenset(n+j for j in range(n) if m>>j&1) for m in minimal_nonfaces(dual,n)]
    assert all(len(e)>=2 for e in mf)
    mf += [frozenset((j,n+j)) for j in range(n)]
    expected={frozenset((j,n+j)) for j in range(n)}
    expected|={frozenset((0,j)) for j in R}
    expected|={frozenset((n,n+j)) for j in S}
    expected|={frozenset(S),frozenset(n+j for j in R)}
    assert set(mf)==expected
    return set(mf)

def matchings(adj, rem):
    if not rem:
        yield frozenset(); return
    v=min(rem,key=lambda j:len(adj[j]&rem))
    for w in adj[v]&rem:
        for rest in matchings(adj,rem-{v,w}):
            yield rest|{frozenset((v,w))}

def signed_components(adj,M):
    color={}; comps=[]
    for v in range(len(adj)):
        if v in color: continue
        color[v]=0; todo=[v]; comp={v}
        while todo:
            x=todo.pop()
            for y in adj[x]:
                c=color[x]^(frozenset((x,y)) in M)
                if y in color:
                    if color[y]!=c:return None
                else:
                    color[y]=c; todo.append(y); comp.add(y)
        comps.append(comp)
    return color,comps

def automorphisms(adj, higher):
    n=len(adj); order=sorted(range(n),key=lambda j:-len(adj[j]))
    deg=[len(a) for a in adj]
    P={}; used=set()
    def dfs(k):
        if k==n:
            return int({frozenset(P[v] for v in e) for e in higher}==higher)
        a=order[k]; total=0
        for b in range(n):
            if b in used or deg[a]!=deg[b]:continue
            if any((x in adj[a])!=(y in adj[b]) for x,y in P.items()):continue
            P[a]=b;used.add(b);total+=dfs(k+1);used.remove(b);del P[a]
        return total
    return dfs(0)

def test(n,r,s):
    H=make(n,r,s)
    G=[set() for _ in range(2*n)]
    big={e for e in H if len(e)>2}
    for e in H:
        if len(e)==2:
            a,b=e;G[a].add(b);G[b].add(a)
    M=list(matchings(G,set(range(2*n))))
    assert len(M)==2
    sign_types=[]
    for m in M:
        result=signed_components(G,m);assert result
        color,comps=result
        assert len(comps)==n-r-s+1
        assert all(len({color[v] for v in e})==1 for e in big)
        sign_types.append(len({color[next(iter(e))] for e in big}))
    assert sorted(sign_types)==[1,2]
    t=n-r-s
    predicted=(2**(t+(r==s)))*factorial(t)*factorial(r-1)*factorial(s-1)
    actual=automorphisms(G,big)
    assert actual==predicted,(n,r,s,actual,predicted)
    return actual

if __name__=="__main__":
    total=0
    for n in range(6,11):
        cases=[(r,s) for r in range(3,n-2) for s in range(r,n-r+1)]
        assert len(cases)==(n-4)**2//4
        for r,s in cases:
            a=test(n,r,s); total+=1
            print(f"PASS n={n} r={r} s={s} |Aut|={a}")
    print(f"ALL PASS: {total} parameter pairs; two presentations, exact automorphisms")
