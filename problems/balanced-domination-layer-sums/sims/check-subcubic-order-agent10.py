#!/usr/bin/env python3
"""Independent exact census for the sharp 18- and 20-vertex witnesses."""
from pathlib import Path
from runpy import run_path
helper = Path(__file__).with_name('review-layer-pair-agent10.py')
if not helper.exists():  # local replay filename
    helper = Path(__file__).with_name('review_layer_pair_agent10.py')
ns=run_path(str(helper)); lift_rows=ns['lift_rows']; census=ns['census']; connected=ns['connected']

def bipartite(rows):
    colors={0:0}; todo=[0]
    while todo:
        v=todo.pop()
        for w in rows[v]-{v}:
            if w in colors:
                if colors[w]==colors[v]: return False
            else:
                colors[w]=1-colors[v]; todo.append(w)
    return len(colors)==len(rows)

def check(n,E,N,expected,bip):
    rows=lift_rows(n,E,N)
    assert connected(rows) and max(len(r)-1 for r in rows)==3
    assert bipartite(rows)==bip
    for u in range(n):
        for i in (0,1):
            for v in range(n):
                assert len(rows[2*u+i]&{2*v,2*v+1})==int(u==v or tuple(sorted((u,v))) in E)
    counts=census(rows)
    assert counts==expected
    print(n*2,sorted(N),dict(sorted(counts.items())), 'bipartite=',bip)

E9=[(0,8),(1,7),(2,6),(2,8),(3,4),(3,7),(4,5),(5,6),(5,8),(6,7)]
E10=[(0,4),(0,5),(0,6),(1,4),(1,5),(1,6),(2,4),(2,5),(2,7),(3,6),(3,8),(3,9)]
check(9,E9,{(5,6)},{-2:2,0:3,2:2},False)
check(9,E9,{(4,5),(5,6)},{0:1},False)
check(10,E10,{(1,6)},{-2:2,0:3,2:2},True)
check(10,E10,{(1,5)},{0:1},True)
