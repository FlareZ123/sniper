#!/usr/bin/env python3
"""Exact finite witness for all-fields-linear-not-lq-agent45.md."""
from collections import Counter
from itertools import combinations

def edges(F):
    return {tuple(sorted(e)) for f in F for e in combinations(f, 2)}

def adjacency(V,E):
    N={v:set() for v in V}
    for u,v in E:
        assert u!=v
        N[u].add(v); N[v].add(u)
    return N

def connected(N):
    if not N: return True
    todo=[next(iter(N))]; seen=set(todo)
    while todo:
        u=todo.pop()
        for v in N[u]-seen: seen.add(v); todo.append(v)
    return len(seen)==len(N)

loops={'s':[0,1,2,0],'t':[0,3,4,0]}
words=['tstSS','sssTTTTT']
n=5; F=set()
for word in words:
    path=[0]
    for g in word:
        loop=loops[g.lower()]
        if g.isupper(): loop=loop[::-1]
        assert path[-1]==loop[0]==0
        path.extend(loop[1:])
    assert path[0]==path[-1]
    L=len(path)-1; top=list(range(n,n+L)); n+=L
    c=n; n+=1
    for i,u in enumerate(top):
        v=top[(i+1)%L]; a,b=path[i:i+2]
        for f in [(u,v,b),(u,a,b),(c,u,v)]:
            f=tuple(sorted(f))
            assert len(set(f))==3 and f not in F
            F.add(f)
E=edges(F)
assert (n,len(E),len(F))==(46,162,117)
assert connected(adjacency(range(n),E))
print('base vertices, edges, triangles:', n,len(E),len(F))

patch=[(0,1,5),(0,1,8),(0,5,11),(0,7,8),(0,7,11),
       (1,2,6),(1,2,8),(1,5,6),(4,5,6),(4,5,11)]
P={v for f in patch for v in f}; PE=edges(patch)
PN=adjacency(P,PE)
mult=Counter(tuple(sorted(e)) for f in patch for e in combinations(f,2))
assert set(mult.values())=={1,2}
boundary={e for e,c in mult.items() if c==1}
assert boundary=={(7,8),(2,8),(2,6),(4,6),(4,11),(7,11)}
assert connected(PN) and len(P)-len(PE)+len(patch)==1
bv={v for e in boundary for v in e}
for v in P:
    L=adjacency(PN[v],{tuple(sorted(set(f)-{v})) for f in patch if v in f})
    assert connected(L)
    ds=sorted(map(len,L.values()))
    assert ds==([1,1]+[2]*(len(L)-2) if v in bv else [2]*len(L))

mid={}
for e in sorted(E): mid[e]=n; n+=1
faces=set()
for a,b,c in sorted(F):
    m={7:a,2:b,4:c,8:mid[(a,b)],6:mid[(b,c)],11:mid[(a,c)],
       0:n,1:n+1,5:n+2}
    n+=3
    for f in patch:
        g=tuple(sorted(m[v] for v in f))
        assert g not in faces
        faces.add(g)
V=set(range(n)); E=edges(faces); N=adjacency(V,E)
assert (n,len(E),len(faces))==(559,1728,1170)
assert connected(N)
triangles=set()
for u,v in E:
    C=N[u]&N[v]
    for w in C: triangles.add(tuple(sorted((u,v,w))))
    assert all(y not in N[x] for x,y in combinations(C,2))
assert triangles==faces
hist=Counter()
for u,v in combinations(sorted(V),2):
    if v in N[u]: continue
    C=N[u]&N[v]
    assert all(y in N[x] for x,y in combinations(C,2))
    hist[len(C)]+=1
assert hist=={0:145204,1:7097,2:1932}
assert (-1)*(-5)-2*3==-1
def compose(p,q): return tuple(p[q[i]] for i in range(len(p)))
def power(p,e):
    out=tuple(range(len(p)))
    for _ in range(e): out=compose(p,out)
    return out
id5=tuple(range(5)); s=(2,1,4,3,0); x=(1,0,3,2,4)
t=compose(power(s,2),x)
assert s!=id5 and t!=id5
assert power(s,3)==power(t,5)==power(compose(s,t),2)==id5
assert compose(compose(t,s),t)==power(s,2)
print('subdivision vertices, edges, triangles:',n,len(E),len(faces))
print('flag, no induced C4, connected: PASS')
print('nonedge common-neighbor histogram:',dict(sorted(hist.items())))
print('dominating edges in G:',hist[0])
print('unimodular exponent matrix and permutation representation: PASS')
