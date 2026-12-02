"""Exact weighted block-graph target pebbling, O(n^2) arithmetic.

Input: connected graph's clique blocks, with per-incidence costs >=2.
The bipartite block-vertex incidence graph must be a tree.
Vertices are numbered 0..n-1 and blocks are numbered n..N-1.
"""
from functools import lru_cache
import random


def solve(demand, blocks, costs):
    n = len(demand)
    N = n + len(blocks)
    assert n >= 1 and len(costs) == len(blocks)
    assert all(d >= 0 for d in demand)
    if not any(demand):
        return 0, None
    if n == 1:
        return demand[0], [demand[0]-1]
    adj = [[] for _ in range(N)]
    gain = {}
    for i, (B, Q) in enumerate(zip(blocks, costs), n):
        assert len(B) >= 2 and len(B) == len(set(B)) == len(Q)
        for v,q in zip(B,Q):
            assert 0 <= v < n and q >= 2
            adj[i].append(v); adj[v].append(i)
            gain[i,v] = q; gain[v,i] = 1
    assert sum(map(len,adj)) == 2*(N-1)
    parent = [-2]*N
    parent[0] = -1
    order = [0]
    for u in order:
        for v in adj[u]:
            if v == parent[u]: continue
            assert parent[v] == -2
            parent[v] = u
            order.append(v)
    assert len(order) == N
    children = [[v for v in adj[u] if parent[v] == u] for u in range(N)]
    inside = [[False]*N for _ in range(N)]
    for u in reversed(order):
        inside[u][u] = True
        for v in children[u]:
            for k in range(N):
                inside[u][k] |= inside[v][k]
    G = [[0]*N for _ in range(N)]
    for s in range(N):
        G[s][s] = 1
        queue = [s]
        for u in queue:
            for v in adj[u]:
                if G[s][v] == 0:
                    G[s][v] = G[s][u]*gain[u,v]
                    queue.append(v)
    # dp[u][l][a] : a is reserved flag on parent edge. None = infeasible.
    dp = [[[None]*2 for _ in range(N)] for _ in range(N)]
    choices = [[[None]*2 for _ in range(N)] for _ in range(N)]
    bestinside = [[None]*2 for _ in range(N)] # score, label
    for u in reversed(order):
        for l in range(N):
            real = l < n
            for a in range(2 if parent[u] >= 0 else 1):
                # Local automaton: vertex counts reserved edges (0 or 1);
                # real-sink block tracks whether at least one edge unreserved;
                # dummy-sink block requires exactly one unreserved edge.
                if u < n:
                    required = int(demand[u] == 0)
                    if a > required or (not real and (demand[u] != 1 or a)):
                        continue
                    initial = a
                    initialscore = ((demand[u]-1)*G[u][l] if demand[u] else 0)
                    if a: initialscore += (gain[parent[u],u]-1)*G[u][l]
                else:
                    initial = (1-a) if parent[u] >= 0 else 0
                    initialscore = ((len(adj[u])-1-a)*G[u][l] if real else 0)
                cur = {initial:(initialscore, [])}
                for v in children[u]:
                    nxt = {}
                    for f in (0,1):
                        # Candidate child label: l (same component), or inside subtree(v)
                        # if l is outside. If l is inside, same is mandatory.
                        if f and u < n and inside[v][l]: continue
                        candidate = None
                        if not(f and v < n and not inside[v][l]):
                            z = dp[v][l][f]
                            if z is not None: candidate = (z,l)
                        if not inside[v][l]:
                            z = bestinside[v][f]
                            if z is not None and (candidate is None or z[0]>candidate[0]):
                                candidate = z
                        if candidate is None: continue
                        val,m = candidate
                        for state,(sc,hist) in cur.items():
                            if u < n:
                                state2 = state+f
                                if state2 > required: continue
                                local = (gain[v,u]-1)*G[u][l] if f else 0
                            else:
                                state2 = state+(1-f)
                                if real: state2 = min(1,state2)
                                elif state2 > 1: continue
                                local = -f*G[u][l] if real else 0
                            score = sc+val+local
                            if state2 not in nxt or score > nxt[state2][0]:
                                nxt[state2] = (score,(hist,(v,m,f)))
                    cur = nxt
                    if not cur: break
                target = required if u < n else 1
                if target in cur:
                    dp[u][l][a], choices[u][l][a] = cur[target]
        for a in range(2):
            bestinside[u][a] = max(((dp[u][l][a],l) for l in range(N)
                         if inside[u][l] and dp[u][l][a] is not None),default=None)
    optimum,lroot = max((dp[0][l][0],l) for l in range(N) if dp[0][l][0] is not None)
    labels = [None]*N
    reserve = {}
    stack = [(0,lroot,0)]
    while stack:
        u,l,a = stack.pop()
        labels[u] = l
        if parent[u]>=0:
            v=parent[u]
            reserve[(min(u,v),max(u,v))]=a
        history=choices[u][l][a]
        while history:
            history,child=history
            stack.append(child)
    assert all(l is not None for l in labels)
    x = dict(reserve)
    # Route each supply independently (O(N^2)). No opposing residual directions.
    def nexthop(u,l):
        if u == l: return None
        if not inside[u][l]: return parent[u]
        for v in children[u]:
            if inside[v][l]: return v
        raise AssertionError('missing path')
    for u,l in enumerate(labels):
        if u<n:
            if demand[u]: b=demand[u]-1
            else:
                R=[v for v in adj[u] if reserve[(u,v)]]
                assert len(R)==1
                b=gain[R[0],u]-1
        else:
            b=len(adj[u])-1-sum(reserve[(v,u)] for v in adj[u])
        assert b>=0
        if l>=n: assert b==0
        v=u
        while v!=l:
            w=nexthop(v,l)
            assert labels[w]==l
            if v<n:
                assert not reserve[(v,w)]
                x[v,w]-=b
            else: x[w,v]+=b
            b*=gain[v,w]
            v=w
    C=[demand[v]-1+sum(z if z<=0 else gain[B,v]*z for B in adj[v] for z in [x[v,B]]) for v in range(n)]
    assert all(c>=0 for c in C)
    assert all(sum(x[v,B] for v in adj[B])==len(adj[B])-1 for B in range(n,N))
    assert sum(C)==optimum
    assert all(C[v]==0 for v in range(n) if len(adj[v])>1)
    return optimum+1,C


def all_compositions(total,n):
    if n==1:
        yield (total,);return
    for a in range(total+1):
        for z in all_compositions(total-a,n-1): yield (a,)+z


def literal_solver(demand,blocks,costs):
    edges=[]
    for B,Q in zip(blocks,costs):
        edges.extend((v,w,q) for v,q in zip(B,Q) for w in B if v!=w)
    @lru_cache(None)
    def win(C):
        if all(c>=d for c,d in zip(C,demand)): return True
        if sum(C)<sum(demand): return False
        for v,w,q in edges:
            if C[v]>=q:
                x=list(C);x[v]-=q;x[w]+=1
                if win(tuple(x)):return True
        return False
    return win


def balance_solver(C,D,blocks,costs):
    n=len(C);N=n+len(blocks); adj=[[] for _ in range(N)];q={}
    for i,(B,Q) in enumerate(zip(blocks,costs),n):
        for v,r in zip(B,Q):adj[i].append(v);adj[v].append(i);q[i,v]=r
    @lru_cache(None)
    def msg(v,p):
        if v<n:return C[v]-D[v]+sum(msg(w,v) for w in adj[v] if w!=p)
        z=0
        for w in adj[v]:
            if w!=p:
                a=msg(w,v);z+=a if a<0 else a//q[v,w]
        return z*q[v,p] if z<0 else z
    return [msg(v,-1) for v in range(n)]


def test():
    rng=random.Random(801685)
    cases=literal=boundary=0
    shapes=[[[0,1]],[[0,1,2]],[[0,1],[1,2]],[[0,1,2],[2,3]],[[0,1],[1,2],[2,3]],[[0,1],[0,2],[0,3]],[[0,1,2,3]],[[0,1,2],[2,3,4]]]
    for B in shapes:
        n=max(max(b) for b in B)+1
        for j in range(20):
            Q=[[rng.randint(2,4) for v in b] for b in B]
            D=[rng.randrange(2) for _ in range(n)]
            if not any(D): D[0]=1
            p,C=solve(D,B,Q)
            assert balance_solver(C,D,B,Q)==[-1]*n
            # Direct exhaustive boundary only if small enough.
            if p<=22 and n<=4:
                win=literal_solver(D,B,Q)
                assert not win(tuple(C))
                for c in all_compositions(p,n):
                    assert win(c);boundary+=1
                literal+=win.cache_info().currsize
            cases+=1
    for _ in range(1000):
        B=[];N=1
        while N<rng.randint(3,18):
            k=rng.randrange(1,4);B.append([rng.randrange(N),*range(N,N+k)]);N+=k
        Q=[[rng.choice([2,3,4,10**40+rng.randrange(100)]) for v in b] for b in B]
        D=[rng.choice([0,1,rng.randrange(10**100)]) for _ in range(N)]
        if not any(D): D[0]=1
        p,C=solve(D,B,Q)
        assert balance_solver(C,D,B,Q)==[-1]*N
        cases+=1
    print(f'PASS: {cases} target instances, {boundary} exhaustive literal boundary configurations, {literal} cached literal states')

if __name__=='__main__':test()
