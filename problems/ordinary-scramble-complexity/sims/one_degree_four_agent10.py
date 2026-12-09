"""Finite certificates for the one-degree-four obstruction.
No external dependency. Cut/egg calculations refer to vertex sets.
"""
from itertools import combinations

V = set(range(11))
EDGES = [(1,6),(1,0),(1,3),(2,4),(2,0),(2,8),(3,9),(3,10),
         (4,7),(4,9),(0,9),(0,5),(5,7),(5,6),(6,8),(7,10),(8,10)]
BAGS = [{0,1,3,4},{0,3,4,6},{0,4,6,10},{2,4,6,10},
        {2,6,8,10},{4,5,6,10},{4,5,7,10},{0,3,4,9}]
TREE = [(0,1),(1,2),(2,3),(3,4),(2,5),(5,6),(0,7)]


def components(V, E):
    seen=set(); out=[]
    for u in V:
        if u in seen:continue
        C={u}; stack=[u]
        while stack:
            x=stack.pop()
            for a,b in E:
                y=b if a==x else a if b==x else None
                if y in V and y not in C:C.add(y);stack.append(y)
        seen.update(C);out.append(C)
    return out


def boundary(S,E):
    return sum((u in S)!=(v in S) for u,v in E)


def loose(V,E,bags,tree):
    N=set(range(len(bags)))
    assert len(tree)==len(bags)-1 and len(components(N,tree))==1
    assert set.union(*bags)==V and max(map(len,bags))<=4
    for v in V:
        assert len(components({i for i in N if v in bags[i]},tree))==1
    for u,v in E:
        assert any({u,v}<=B for B in bags) or any({u,v}<=bags[i]|bags[j] for i,j in tree)
    for i,j in tree:
        A,B=bags[i]-bags[j],bags[j]-bags[i]
        assert sum((u in A and v in B) or (v in A and u in B) for u,v in E)<=1


def main():
    assert len(EDGES)==len(set(frozenset(e) for e in EDGES))
    degrees={u:sum(u in e for e in EDGES) for u in V}
    assert degrees=={u:3+(u==0) for u in V}
    # Vertex 3-connectedness, exact cut characterization for the proof.
    for H in combinations(V,2):assert len(components(V-set(H),EDGES))==1
    cuts=0
    for j in range(3,6):
        for S in combinations(V,j):assert boundary(set(S),EDGES)>=5;cuts+=1
    # Every 4-set misses a connected triple.
    for H in combinations(V,4):assert max(map(len,components(V-set(H),EDGES)))>=3
    H={0,1,4,6,10}
    assert max(map(len,components(V-H,EDGES)))<=2
    for j in (1,2):
        for S in combinations(V,j):
            if len(components(set(S),EDGES))==1:assert boundary(set(S),EDGES)<=5
    loose(V,EDGES,BAGS,TREE)
    print('PASS',cuts,'middle-shore cuts; 330 four-deletions; width-four loose tree; exact sn=5')


if __name__=='__main__':main()
