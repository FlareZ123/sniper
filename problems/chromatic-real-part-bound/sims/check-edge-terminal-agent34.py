from fractions import Fraction as F
from itertools import combinations,product
from pathlib import Path
import runpy
ns=runpy.run_path(str(Path(__file__).with_name('check-rooted-matching-agent34.py')))
rank_poly=ns['rank_poly']; match_poly=ns['match_poly']

def parts(T,E):
    groups=[]
    for t in T:
        group=next((g for g in groups if frozenset((g[0],t)) not in E),None)
        if group is None:groups.append([t])
        else:group.append(t)
    if len(groups)>2:return None
    if any((frozenset((u,v)) in E)!=(i!=j) for i,a in enumerate(groups) for j,b in enumerate(groups) for u in a for v in b if u!=v):return None
    return groups

def realize(t,e,types):
    E={frozenset(p) for p in e}
    A=[i for i in range(t) if types[i]==1];B=[i for i in range(t) if types[i]==2];C=[i for i in range(t) if types[i]==3]
    pa=parts(A+C,E);pb=parts(B+C,E)
    if pa is None or pb is None:return None
    if A and B:
        if any(frozenset(p) in E for G in [A,B] for p in combinations(G,2)):return None
        if any((frozenset((c,a)) in E)==(frozenset((c,b)) in E) for c in C for a in A for b in B):return None
        color={a:0 for a in A}|{b:1 for b in B}|{c:int(frozenset((c,A[0])) in E) for c in C}
    else:
        color={u:i for i,G in enumerate(pa if not B else pb) for u in G}
    p=t;q=t+1
    H=e+[(p,q)]+[(u,p) for u in A+C]+[(u,q) for u in B+C]
    K=[(u,v,F(1)) for u,v in e+[(p,q)]]+[(u,t+color[u],F(1)) for u in A+B+C]+[(u,t+2+color[u],F(1)) for u in C]
    return H,K

cases=comparisons=blocked=0
for t in range(1,5):
    pairs=list(combinations(range(t),2))
    for mask in range(1<<len(pairs)):
        e=[p for i,p in enumerate(pairs) if mask>>i&1];es=set(e)
        if any(all(p in es for p in combinations(tr,2)) for tr in combinations(range(t),3)):continue
        for types in product(range(4),repeat=t):
            v=realize(t,e,types)
            if v is None:blocked+=1;continue
            H,K=v;cases+=1
            for s in range(1<<t):
                active=lambda u:u>=t or s>>u&1
                assert rank_poly(t+2,[(u,v) for u,v in H if active(u) and active(v)])==match_poly(t+4,[(u,v,w) for u,v,w in K if active(u) and active(v)]),(t,e,types,s)
                comparisons+=1
print(cases,'admissible modules;',blocked,'obstructed modules;',comparisons,'exact deletion comparisons PASS')
