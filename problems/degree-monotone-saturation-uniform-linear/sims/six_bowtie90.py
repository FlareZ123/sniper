"""Independent recursive increasing-simple-path checker for six-saturation.
The literal new bowtie seed is checked with the pure base and a second bowtie.
Run in this directory to also replay the Director's frozen residue certificates.
"""
from itertools import combinations

BOWTIE = (9, 12, [(0,1),(0,2),(0,3),(0,4),(1,2),(1,5),(2,6),
                  (3,4),(3,7),(4,8),(5,7),(6,8)])
BASE = (12, 15, [(0,1),(0,2),(0,6),(1,2),(1,8),(2,10),(3,4),
                 (3,5),(3,7),(4,5),(4,9),(5,11),(6,7),(8,9),(10,11)])

def union(a,b):
    n,e,edges = a
    m,f,other = b
    return n+m,e+f,edges+[(u+n,v+n) for u,v in other]

def has6(n, edges):
    adj = [[] for _ in range(n)]
    for u,v in edges:
        adj[u].append(v)
        adj[v].append(u)
    deg = list(map(len,adj))
    def dfs(v,mask,k):
        if k == 6:
            return True
        for w in adj[v]:
            if not (mask >> w & 1) and deg[v] <= deg[w] and dfs(w,mask | (1 << w),k+1):
                return True
        return False
    return any(dfs(v,1 << v,1) for v in range(n))

def check(g):
    n,e,edges = g
    E = set(edges)
    assert len(edges) == len(E) == e
    assert all(0 <= u < v < n for u,v in E)
    assert not has6(n,E), ('old six-path',n,e)
    checked = 0
    for u,v in combinations(range(n),2):
        if (u,v) not in E:
            checked += 1
            assert has6(n,E | {(u,v)}), ('failed insertion',n,e,u,v)
    return checked

if __name__ == '__main__':
    total = 0
    for g in (BOWTIE, union(BOWTIE,BASE), union(BOWTIE,BOWTIE), union(BASE,BASE)):
        n,e,_ = g
        c = check(g)
        total += c
        print('new seed/union',n,e,4*e-5*n,c,'PASS')
    print('new seed/union nonedge checks:',total)
    try:
        from six_residue_director import S,U
    except ImportError:
        print('Director seed file not present; skipping independent replay')
    else:
        total = 0
        for r in range(12):
            n,e,_ = S[r]
            assert n%12 == r and 4*e-5*n == U[r]
            c1,c2 = check(S[r]), check(union(S[r],S[0]))
            total += c1+c2
            print('Director',r,n,e,U[r],c1,c2,'PASS')
        assert total == 3136
        print('Director independent nonedge checks:',total)
