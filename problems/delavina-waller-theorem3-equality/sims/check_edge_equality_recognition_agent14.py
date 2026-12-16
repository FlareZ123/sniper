"""Exact small-formula diagnostic for the edge-only SAT construction."""
from itertools import product

def gadget(n, clauses):
    groups = [(0,1)]
    def pair():
        g = (2*len(groups),2*len(groups)+1)
        groups.append(g)
        return g
    X = [(pair(),pair()) for _ in range(n)]
    edges = []
    for R,B in X:
        edges.extend((0,x) for x in R)
        edges.extend((1,x) for x in B)
        edges.extend([(R[0],B[1]),(R[1],B[0])])
    for clause in clauses:
        path = [0]
        for lit in clause:
            o,b = pair()
            R,B = X[abs(lit)-1]; f = int(lit<0)
            edges.extend([(b,R[f]),(b,B[f]),(o,R[1-f]),(o,B[1-f])])
            path.append(o)
        path.append(1)
        edges.extend(zip(path,path[1:]))
    return groups,edges

def test(n,clauses):
    groups,edges = gadget(n,clauses)
    adj = [[] for _ in range(2*len(groups))]
    for u,v in edges:
        assert u//2 != v//2
        adj[u].append(v); adj[v].append(u)
    z = [0]*len(adj); z[0]=1; z[1]=2
    # Every nonempty proper two-color state of a B edge, including doubles.
    states = [(1,0),(2,0),(0,1),(0,2),(1,2),(2,1)]
    def dfs(i):
        if i==len(groups): return True
        u,v = groups[i]
        for a,b in states:
            z[u],z[v] = a,b
            if all(not z[w] or not z[t] or z[w]==z[t]
                   for w in (u,v) for t in adj[w]):
                if dfs(i+1): return True
            z[u]=z[v]=0
        return False
    ans = dfs(1)
    sat = any(all(any(bool(x[abs(l)-1])==(l>0) for l in c)
                  for c in clauses) for x in product((0,1),repeat=n))
    assert ans==sat,(n,clauses,ans,sat)
    assert 2*len(groups)+len(groups)-1+len(edges)==2+12*n+25*len(clauses)
    return ans

if __name__=="__main__":
    import random
    fixed=[(1,[(1,1,1)]),(1,[(1,1,1),(-1,-1,-1)]),
           (2,[(1,-1,2),(-2,-2,-2)]),
           (2,[(1,2,2),(-1,2,2),(1,-2,-2),(-1,-2,-2)])]
    for n,cs in fixed: print(n,len(cs),test(n,cs))
    r=random.Random(1416); sat=0
    for _ in range(200):
        n=r.randrange(1,4); q=r.randrange(1,7)
        lits=[j for j in range(-n,n+1) if j]
        cs=[tuple(r.choice(lits) for _ in range(3)) for _ in range(q)]
        sat+=test(n,cs)
    print("200 seeded cases PASS",sat,"SAT",200-sat,"UNSAT")
