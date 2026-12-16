#!/usr/bin/env python3
"""Replay modular midpoint cycle templates for full VD central matching cores."""
BASE={
3: ((2,5,4),(8,3,0),9),
4: ((2,5,6,3),(8,7,0,1),9),
5: ((2,6,9,5,4),(10,12,1,3,0),13),
6: ((2,6,7,9,5,4),(10,8,11,1,3,0),12),
7: ((2,5,9,12,11,7,4),(8,13,15,10,3,1,0),16),
8: ((2,5,10,12,9,11,7,4),(8,15,14,6,13,3,1,0),17),
}
def cycles(n,m):
    assert n%2==1 and 3<=m<=(n-1)//2
    if n==2*m+1 and m%2:
        j=(m-1)//2
        a=[0,1,3]
        for i in range(1,j):a.extend((4*i+2,4*i+3))
        b=[(2*a[(i+1)%m]-a[i])%n for i in range(m)]
        return [(a,b)]
    r=3+(m-3)%6
    a,b,w=BASE[r]
    out=[(list(a),list(b))]
    for _ in range((m-r)//6):
        a,b,v=BASE[6]
        out.append(([x+w for x in a],[x+w for x in b]))
        w+=v
    assert w<=n
    return out
def verify(n,m,full=False):
    cyc=cycles(n,m)
    used=set(); edges=[]; pairs=[]; missing=[2*u%n for u in range(n)]
    for a,b in cyc:
        assert len(a)==len(b)>=3
        for i,(u,v) in enumerate(zip(a,b)):
            z=a[(i+1)%len(a)]
            assert 0<=u<n and 0<=v<n and u!=v
            assert u not in used and v not in used
            used.update((u,v));edges.append((u,v))
            assert (u+v)%n==2*z%n
            missing[u]=(u+v)%n
            pair=tuple(sorted((2*u%n,(u+v)%n)))
            assert pair[0]!=pair[1];pairs.append(pair)
    assert len(edges)==m and len(set(pairs))==m and len(set(missing))==n
    if full:
        G={tuple(sorted(e)):e for e in edges}
        rows=[set() for _ in range(n)]
        for u in range(n):
            for v in range(u+1,n):
                c=(u+v)%n
                if (u,v) in G:
                    a,b=G[u,v];ca,cb=2*a%n,c
                    assert ca!=cb
                    assert ca not in rows[a] and cb not in rows[b]
                    rows[a].add(ca);rows[b].add(cb)
                else:
                    assert c not in rows[u] and c not in rows[v]
                    rows[u].add(c);rows[v].add(c)
        assert all(row==set(range(n))-{missing[u]} for u,row in enumerate(rows))
if __name__=='__main__':
    cases=fulls=0
    for n in range(7,502,2):
        for m in range(3,(n-1)//2+1):
            full=n<=39
            verify(n,m,full);cases+=1;fulls+=full
    print('PASS midpoint templates',cases,'full row checks',fulls)
