from itertools import combinations
from collections import Counter

T={tuple(map(int,s)) for s in '012 013 024 035 045 125 134 145 234 235'.split()}
old=set(range(6)); E=set(combinations(old,2))
assert set(e for t in T for e in combinations(t,2))==E
assert set(Counter(e for t in T for e in combinations(t,2)).values())=={2}
for a in old:
    link=[tuple(v for v in t if v!=a) for t in T if a in t]
    assert len(link)==5 and set(Counter(v for e in link for v in e).values())=={2}
for Q in combinations(old,4): assert sum(set(t)<=set(Q) for t in T)==2
mid={e:i+6 for i,e in enumerate(sorted(E))}
F=set()
for a,b,c in T:
    x,y,z=mid[a,b],mid[a,c],mid[b,c]
    F.update(tuple(sorted(t)) for t in [(a,x,y),(b,x,z),(c,y,z),(x,y,z)])
V=set(range(21)); edges={e for t in F for e in combinations(t,2)}
assert len(F)==40 and len(edges)==60
assert F=={t for t in combinations(V,3) if all(e in edges for e in combinations(t,2))}
assert not any(all(e in edges for e in combinations(t,2)) for t in combinations(V,4))
N={v:{w for w in V if tuple(sorted((v,w))) in edges} for v in V}
counts=Counter()
for a,b in combinations(V,2):
    if (a,b) not in edges:
        C=N[a]&N[b]; counts[len(C)]+=1
        assert all(tuple(sorted(e)) in edges for e in combinations(C,2))
assert Counter(map(len,N.values()))=={5:6,6:15}
print('RP2 edgewise subdivision:',len(V),len(edges),len(F),'clique and induced-square checks PASS')
print('nonadjacent common-neighbor counts:',dict(sorted(counts.items())))
