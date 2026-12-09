from fractions import Fraction as F
from itertools import combinations
from random import Random
from pathlib import Path
import runpy
ns=runpy.run_path(str(Path(__file__).with_name('check-rooted-matching-agent34.py')))
rank_poly=ns['rank_poly']; match_poly=ns['match_poly']

def parts(T,edges):
    E={frozenset(e) for e in edges}; groups=[]
    for t in T:
        group=next((g for g in groups if frozenset((g[0],t)) not in E),None)
        if group is None:groups.append([t])
        else:group.append(t)
    if len(groups)>2:return None
    if any((frozenset((u,v)) in E)!=(i!=j) for i,a in enumerate(groups) for j,b in enumerate(groups) for u in a for v in b if u!=v):return None
    return groups
def check(t,edges,lists):
    slots=[]
    for L in lists:
        q=parts(L,edges);assert q is not None;slots+=q
    H=edges+[(v,t+i) for i,L in enumerate(lists) for v in L]
    K=[(u,v,F(1)) for u,v in edges]+[(v,t+i,F(1)) for i,L in enumerate(slots) for v in L]
    for mask in range(1<<t):
        valid=lambda u:u>=t or mask>>u&1
        assert rank_poly(t+len(lists),[(u,v) for u,v in H if valid(u) and valid(v)])==match_poly(t+len(slots),[(u,v,w) for u,v,w in K if valid(u) and valid(v)])
rng=Random(341); count=0;graphs=0
for t in range(1,6):
    pairs=list(combinations(range(t),2))
    for mask in range(1<<len(pairs)):
        e=[p for i,p in enumerate(pairs) if mask>>i&1];es=set(e)
        if any(all((u,v) in es for u,v in combinations(tr,2)) for tr in combinations(range(t),3)):continue
        valid=[list(v for v in range(t) if z>>v&1) for z in range(1<<t)];valid=[L for L in valid if parts(L,e) is not None]
        lists=[rng.choice(valid) for _ in range(3)]
        check(t,e,lists);count+=1<<t;graphs+=1
print(graphs,'triangle-free labeled terminal graphs,',count,'deletion marginals PASS')
