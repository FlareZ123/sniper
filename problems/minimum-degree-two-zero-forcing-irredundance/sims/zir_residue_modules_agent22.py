"""Exact disabled-root profiles of the finitely many residue modules."""
def cycle_tail(c,n):
    assert 3 <= c <= n
    edges = [(i,(i+1)%c) for i in range(c)]
    edges.extend((i-1,i) for i in range(c,n))
    return edges,n-1

def profiles(n, edges, h):
    adj = [0]*n
    for u,v in edges:
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    assert all(adj[v].bit_count() >= 2 for v in range(n) if v != h)
    root = 1<<h
    def close(s):
        while True:
            t=s
            for u,neighbors in enumerate(adj):
                if u != h and (s>>u)&1:
                    w=neighbors & ~s
                    if w and not w&(w-1): t |= w
            if t==s: return s
            s=t
    closed=[close(s) for s in range(1<<n)]
    def irr(s,extra):
        return all(not(closed[(s^(1<<v))|extra]&(1<<v))
                   for v in range(n) if s&(1<<v))
    m0=max(s.bit_count() for s in range(1<<n) if irr(s,0))
    m1=max(s.bit_count() for s in range(1<<n) if not s&root and irr(s,root))
    return m0,m1

cases=[(1,0,1,0),(3,3,2,1),(4,4,2,1),(5,3,3,2),
       (6,3,3,2),(7,5,3,2),(8,3,4,3),(10,3,5,4)]
if __name__=='__main__':
    for n,c,a,b in cases:
        edges,h=([],0) if n==1 else cycle_tail(c,n)
        got=profiles(n,edges,h)
        assert got==(a,b),(n,c,got)
        print(n,c,a,b,'PASS')
