#!/usr/bin/env python3
"""Exact structural diagnostic for endpoint-anchored recursive path decompositions."""
from dataclasses import dataclass
from itertools import combinations

@dataclass
class Node:
    cells: frozenset
    children: tuple = ()

def rect(rows, cols):
    return frozenset((r,c) for r in rows for c in cols)

def adj(a,b):
    return a[0]==b[0] or a[1]==b[1]

def clique(cells):
    return len({r for r,c in cells})<=1 or len({c for r,c in cells})<=1

def bound(c):
    return 0 if c<=1 else 1+(c-1).bit_length()

def rook(rows, cols, pivot, at_first=True):
    rows=tuple(rows); cols=tuple(cols)
    cells=rect(rows,cols)
    if clique(cells):
        return Node(cells)
    ordered=(pivot,)+tuple(r for r in rows if r!=pivot)
    if not at_first:
        ordered=ordered[::-1]
    a,b=cols[:len(cols)//2],cols[len(cols)//2:]
    parts=[]
    for i,r in enumerate(ordered):
        left=rook(ordered[i:],a,r,False)
        right=rook(ordered[:i+1],b,r,True)
        bridge=Node(rect((r,),cols))
        bag=left.cells|right.cells
        if clique(bag):
            parts.append(Node(bag))
        else:
            lc=left.children or (left,)
            rc=right.children or (right,)
            assert rect((r,),a)<=lc[-1].cells
            assert rect((r,),b)<=rc[0].cells
            parts.append(Node(bag,lc+(bridge,)+rc))
    answer=Node(cells,tuple(parts))
    endpoint=answer.children[0 if at_first else -1]
    assert rect((pivot,),cols)<=endpoint.cells
    return answer

nodes=0

def verify(node):
    global nodes
    nodes+=1
    if not node.children:
        assert clique(node.cells)
        return 0
    bags=[x.cells for x in node.children]
    assert frozenset().union(*bags)==node.cells
    for a in node.cells:
        ids=[i for i,b in enumerate(bags) if a in b]
        assert ids==list(range(ids[0],ids[-1]+1))
    for a,b in combinations(node.cells,2):
        if adj(a,b):
            assert any(a in bag and b in bag for bag in bags)
    assert all(b<node.cells for b in bags)
    return 1+max(map(verify,node.children))

if __name__=='__main__':
    cases=0
    for r in range(1,13):
        for c in range(1,13):
            for pivot in {0,r-1,r//2}:
                for at_first in (True,False):
                    node=rook(range(r),range(c),pivot,at_first)
                    assert verify(node)<=bound(c)
                    cases+=1
    print(f'PASS: {cases} endpoint-anchored rooks, {nodes} recursive nodes')
