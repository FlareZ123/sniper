#!/usr/bin/env python3
"""Exact local-atom and global minimum-cut localization diagnostics."""
from itertools import combinations
from collections import Counter


def cuts4(n,E):
    """All nontrivial shores with <=4 crossing edges, up to complement."""
    full=(1<<n)-1;adj=[0]*n
    for u,v in E:
        assert u!=v and not (adj[u]>>v&1)
        adj[u]|=1<<v;adj[v]|=1<<u
    out=set()
    for deleted in combinations(E,4):
        for u,v in deleted:adj[u]^=1<<v;adj[v]^=1<<u
        seen=1;todo=1
        while todo:
            b=todo&-todo;todo^=b
            add=adj[b.bit_length()-1]&~seen;seen|=add;todo|=add
        if seen!=full:
            assert sum(((seen>>u)^(seen>>v))&1 for u,v in E)<=4
            out.add(full^seen)
        for u,v in deleted:adj[u]^=1<<v;adj[v]^=1<<u
    # For 4-edge-connected inputs, every removal disconnects into exactly two
    # components. Verify all recorded cuts are tight; a cut <=3 would also
    # appear (possibly with a smaller shore) under deletion of four edges.
    return out


def all_small_cuts(n,E):
    return {s for s in range(2,1<<n,2) if sum(((s>>u)^(s>>v))&1 for u,v in E)<=4}


def atom(kind):
    if kind=='K4':return 4,list(combinations(range(4),2)),list(range(4))
    if kind=='K44':
        deleted={(0,4),(1,5)}
        return 8,[(a,b) for a in range(4) for b in range(4,8) if (a,b) not in deleted],[0,1,4,5]
    raise ValueError(kind)


def orient(n,E):
    adj=[[] for _ in range(n)];used=set();out=[]
    for j,(u,v) in enumerate(E):adj[u].append((j,v));adj[v].append((j,u))
    for v in range(n):
        stack=[v]
        while stack:
            u=stack[-1]
            while adj[u] and adj[u][-1][0] in used:adj[u].pop()
            if not adj[u]:stack.pop();continue
            j,w=adj[u].pop();used.add(j);out.append((u,w));stack.append(w)
    assert Counter(u for u,v in out)==Counter(v for u,v in out)==Counter({v:2 for v in range(n)})
    return out


def expand(n,E,kind):
    m,J,ports=atom(kind);G=[(m*v+a,m*v+b) for v in range(n) for a,b in J]
    if kind=='K4':
        avail=[ports[:] for _ in range(n)]
        for u,v in E:G.append((m*u+avail[u].pop(),m*v+avail[v].pop()))
    else:
        left=[ports[:2] for _ in range(n)];right=[ports[2:] for _ in range(n)]
        for u,v in orient(n,E):G.append((m*u+left[u].pop(),m*v+right[v].pop()))
        assert all((u%m<4)!=(v%m<4) for u,v in G)
    assert Counter(v for e in G for v in e)==Counter({v:4 for v in range(m*n)})
    assert len({tuple(sorted(e)) for e in G})==len(G)
    return m,G


def main():
    for kind in ('K4','K44'):
        m,J,ports=atom(kind);R=J+[(u,m) for u in ports]
        full=(1<<(m+1))-1
        tight=all_small_cuts(m+1,R)
        assert tight=={1<<v for v in range(1,m+1)}|{full^1}
        assert min(sum(((s>>u)^(s>>v))&1 for u,v in J) for s in range(1,(1<<m)-1))>=3
        print('atom',kind,'PASS',len(tight),'singleton cuts')
    base=[(3,[(0,1),(0,1),(1,2),(1,2),(2,0),(2,0)]),
          (4,list(combinations(range(4),2))+[(0,1),(2,3)]),
          (8,[(i,(i+1)%8) for i in range(8)]+[(u,v) for u,v in [(6,1),(4,0),(2,5),(7,3)] for _ in range(2)])]
    for n,E in base:
        bc=all_small_cuts(n,E)
        assert all(sum(((s>>u)^(s>>v))&1 for u,v in E)==4 for s in bc)
        for kind in ('K4','K44') if n<8 else ('K4',):
            m,G=expand(n,E,kind);N=m*n;full=(1<<N)-1
            expected={1<<v for v in range(1,N)}|{full^1}
            expected.update(sum(((1<<m)-1)<<(m*v) for v in range(n) if s>>v&1) for s in bc)
            actual=cuts4(N,G)
            assert actual==expected,(n,kind,len(actual),len(expected),actual^expected)
            assert all(sum(((s>>u)^(s>>v))&1 for u,v in G)==4 for s in actual)
            print('replacement',n,kind,'PASS',len(actual),'tight cuts')

if __name__=='__main__':main()
