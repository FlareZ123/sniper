#!/usr/bin/env python3
"""Exact local induced-claw and transfer-jet certificates, Python 3 stdlib only."""
from itertools import product, combinations

CELLS = {
    'Q': (4, ((0,2),(0,3),(1,2),(1,3)), 2),
    'E': (8, ((0,3),(1,2),(1,3),(0,4),(2,5),(4,5),(5,6),(6,7)), 4),
    'S': (7, ((0,3),(1,2),(1,3),(0,5),(2,4),(4,5),(5,6)), 4),
}
R = 6
T = 6


def chain(types, cyclic=False):
    adj = []
    offsets = []
    def add(a,b):
        adj[a].add(b); adj[b].add(a)
    for tag in types:
        n, edges, _ = CELLS[tag]
        off = len(adj)
        offsets.append(off)
        adj.extend(set() for _ in range(n))
        for a,b in edges:
            add(off+a,off+b)
        if len(offsets)>1:
            prev=offsets[-2]
            for i in range(2): add(prev+2+i,off+i)
    if cyclic:
        for i in range(2): add(offsets[-1]+2+i,i)
    assert max(map(len,adj))<=3
    return adj


def arms(adj, c, N, first, t):
    paths=[(first,)]
    for _ in range(t-1):
        nxt=[]
        for p in paths:
            forbidden=set(p)|N|{c}
            for y in adj[p[-1]]-forbidden:
                if adj[y]&forbidden == {p[-1]}:
                    nxt.append(p+(y,))
        paths=nxt
    return paths


def find_claw(adj,t):
    tested=0
    for c,N in enumerate(adj):
        if len(N)!=3 or any(v in adj[u] for u,v in combinations(N,2)):
            continue
        for paths in product(*(arms(adj,c,N,u,t) for u in sorted(N))):
            tested+=1
            if any(set(p)&set(q) or any(y in adj[x] for x in p for y in q)
                   for p,q in combinations(paths,2)):
                continue
            return (c,paths),tested
    return None,tested


def jets(tag):
    n,edges,d=CELLS[tag]
    result=[[[0]*3 for _ in range(4)] for _ in range(4)]
    full=[[{} for _ in range(4)] for _ in range(4)]
    for mask in range(1<<n):
        if any((mask>>a)&(mask>>b)&1 for a,b in edges): continue
        l=mask&3;v=(mask>>2)&3
        for u in range(4):
            if u&l:continue
            k=2*(d-mask.bit_count())+v.bit_count()-u.bit_count()
            assert k>=0
            assert k%2==(v.bit_count()-u.bit_count())%2
            full[u][v][k]=full[u][v].get(k,0)+1
            if k<=2:result[u][v][k]+=1
    return result,full


def multiply(A,B):
    return [[[sum(A[i][k][a]*B[k][j][p-a]
                  for k in range(4) for a in range(p+1))
              for p in range(3)] for j in range(4)] for i in range(4)]


def coeff(A,p):
    return [[A[i][j][p] for j in range(4)] for i in range(4)]


def main():
    for tag in ('Q','E','S'):
        g=chain('Q'*(2*T)+tag+'Q'*(2*T))
        witness,count=find_claw(g,T)
        assert witness is None,(tag,witness)
        print('local S666 exclusion',tag,len(g),'vertices;',count,'candidate triples')
    # Sharpness of the local test for E: this construction does contain S555.
    assert find_claw(chain('Q'*(2*T)+'E'+'Q'*(2*T)),5)[0] is not None
    Q,_=jets('Q'); E,_=jets('E'); S,_=jets('S')
    for _ in range(R): E=multiply(E,Q); S=multiply(S,Q)
    assert coeff(E,0)==[[1,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,2]]
    assert coeff(S,0)==[[1,0,0,0],[0,0,0,0],[0,0,0,0],[0,0,0,0]]
    assert coeff(E,1)==[[0,0,0,0],[3,0,0,2],[1,0,0,2],[0,2,2,0]]
    assert coeff(S,1)==[[0,0,0,0],[1,0,0,0],[1,0,0,0],[0,0,0,0]]
    assert coeff(S,2)==[[16,0,0,6],[0,0,0,0],[0,0,0,0],[2,0,0,3]]
    # S1 has no row or column incident to state 3, so its projected 33
    # coefficient at x^2 is exactly S2[3][3]=3.
    print('blocked E0,E1,S0,S1,S2 exact coefficient checks: PASS')
    for s in (2,3):
        g=chain((''.join(['E'+'Q'*R]*s)+'S'+'Q'*R)*s,cyclic=True)
        assert len(g)==s*(32*s+31)
        w,c=find_claw(g,T)
        assert w is None,w
        print('cyclic regression',s,len(g),'vertices;',c,'candidate triples')
    print('PASS')


if __name__=='__main__':main()
