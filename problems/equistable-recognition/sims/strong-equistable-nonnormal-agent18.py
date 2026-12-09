"""Exact certificate: a strongly equistable graph need not be normal."""
from itertools import combinations

N=21
T=((0,1,4),(0,3,20),(0,7,18),(1,5,11),(1,14,19),(2,6,11),
   (2,14,18),(3,11,15),(3,17,19),(4,6,12),(5,7,13),(5,10,16),
   (6,13,17),(7,12,15),(8,9,15),(8,16,17),(9,13,20),(10,12,14))
z=(-16,-44,-28,-48,60,21,5,40,-22,-3,13,23,-65,-61,52,25,-34,56,-24,-8,64)
V=(1<<N)-1
mask=lambda a:sum(1<<v for v in a)
C=tuple(map(mask,T)); adj=[0]*N
for t in T:
    for i,j in combinations(t,2):
        assert not adj[i]>>j&1
        adj[i]|=1<<j;adj[j]|=1<<i
assert all(adj)
assert max(a.bit_count() for a in adj)<N-1
assert {t for t in combinations(range(N),3) if all(adj[i]>>j&1 for i,j in combinations(t,2))}==set(T)
assert all((adj[i]&adj[j]).bit_count()==1 for i,j in combinations(range(N),2) if adj[i]>>j&1)
assert all(sum(z[v] for v in t)==0 for t in T)
assert all(sum(z[v] for v in u)!=0 for k in (1,2,3) for u in combinations(range(N),k) if u not in T)
assert min(300+v for v in z)>225 and max(300+v for v in z)<450
# Independent exact enumeration of all maximal stable sets via increasing combinations.
M=[]
def visit(s,p,d):
    if d==V:
        M.append(s);return
    while p:
        b=p&-p;p^=b;i=b.bit_length()-1
        visit(s|b,p&~adj[i],d|b|adj[i])
visit(0,V,0)
assert len(set(M))==len(M)==196
# Enumerate all inclusion-minimal maximal-clique covers, by checking masks.
H=tuple(sum(1<<j for j,s in enumerate(M) if c&s) for c in C)
F=tuple(sum(1<<j for j,s in enumerate(M) if s>>i&1) for i in range(N))
inc=tuple(sum(1<<i for i,c in enumerate(C) if c>>v&1) for v in range(N))
minimal=0;badcounts=[0]*N
for sel in range(1<<len(C)):
    if any(not sel&h for h in inc):continue
    # Every selected clique must have a vertex privately covered by it.
    if sum(1<<i for i in { (sel&h).bit_length()-1 for h in inc if (sel&h).bit_count()==1 })!=sel:continue
    minimal+=1
    avail=(1<<len(M))-1
    for i in range(len(C)):
        if sel>>i&1:avail&=H[i]
    missing=next((v for v in range(N) if not avail&F[v]),None)
    assert missing is not None,sel
    badcounts[missing]+=1
print('triangles',len(T),'edges',sum(x.bit_count() for x in adj)//2,'maximal_stable_sets',len(M),'minimal_clique_covers',minimal,'missing_vertex_counts',badcounts)
assert minimal==198 and sum(badcounts)==minimal
assert badcounts==[45,24,17,18,13,13,36,9,0,3,0,1,0,4,9,3,1,2,0,0,0]
print('PASS')
