"""Direct exact certificate for the 59-vertex all-fields linear/non-LQ graph.

Usage: python compact-perfect-group-agent45.py [edge-list-path].
No external packages, numerical rank tests, or search-history assumptions.
"""
from collections import deque, Counter
from itertools import combinations
from pathlib import Path
import sys
p=sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('perfect-group-H59-agent45.txt')
with open(p) as f:
    n,m=map(int,f.readline().split())
    E=[tuple(map(int,l.split())) for l in f]
V=sorted({v for e in E for v in e});N={v:set() for v in V}
assert (n,m)==(59,219) and V==list(range(n)) and len(E)==m
assert len(set(E))==m and all(a<b for a,b in E)
for a,b in E:N[a].add(b);N[b].add(a)
F=set()
for a,b in E:
    C=N[a]&N[b]
    assert all(v not in N[u] for u,v in combinations(C,2))
    F.update(tuple(sorted((a,b,c))) for c in C)
for a,b in combinations(V,2):
    if b not in N[a]:assert all(v in N[u] for u,v in combinations(N[a]&N[b],2))
assert len(F)==161 and n-len(E)+len(F)==1
# CW presentation with spanning tree collapsed.
q=deque([V[0]]);tree=set();seen={V[0]}
while q:
    a=q.popleft()
    for b in sorted(N[a]-seen):seen.add(b);q.append(b);tree.add(tuple(sorted((a,b))))
assert seen==set(V)
ids={e:i+1 for i,e in enumerate(sorted(set(E)-tree))}
rels=[]
for a,b,c in sorted(F):rels.append([x for x in (ids.get((a,b),0),ids.get((b,c),0),-ids.get((a,c),0)) if x])

def reduce(w):
    s=[]
    for x in w:
        if s and s[-1]==-x:s.pop()
        else:s.append(x)
    while len(s)>1 and s[0]==-s[-1]:s=s[1:-1]
    return s

def inv(w):return [-x for x in w[::-1]]

rels=[reduce(w) for w in rels if w];gen=set(ids.values());steps=0
while True:
    candidates=[]
    for i,w in enumerate(rels):
        c=Counter(map(abs,w))
        for j,g in enumerate(w):
            if c[abs(g)]==1:candidates.append((len(w),sum(abs(g) in list(map(abs,r)) for r in rels),abs(g),i,j))
    if not candidates:break
    _,_,g,i,j=min(candidates)
    w=rels.pop(i);rest=w[j+1:]+w[:j];val=inv(rest) if w[j]>0 else rest
    neg=inv(val)
    rels=[reduce([y for x in r for y in (val if x==g else neg if x==-g else [x])]) for r in rels]
    rels=[r for r in rels if r];gen.remove(g);steps+=1
    if max(map(len,rels),default=0)>200000:raise Exception('word growth')
assert steps==159 and gen=={13,136}
assert rels==[[-13,-136,-13,-136,13,13,13,13,-136],[136,-13,-136,-13,136,13]]
G=sorted(gen);M=[[sum((a==x)-(a==-x) for a in r) for x in G] for r in rels]
assert M==[[2,-3],[-1,1]]
assert M[0][0]*M[1][1]-M[0][1]*M[1][0]==-1
id=tuple(range(5))
def mul(p,q):return tuple(p[q[i]] for i in range(5))
def invert(p):return tuple(p.index(i) for i in range(5))
def evalword(r,images):
    p=id
    for a in r:p=mul(p,images[a])
    return p
a,b=(1,2,3,4,0),(2,0,4,1,3)
for p in (a,b):
    assert sorted(p)==list(range(5))
    assert sum(p[i]>p[j] for i,j in combinations(range(5),2))%2==0
assert a!=id
images={G[0]:a,-G[0]:invert(a),G[1]:b,-G[1]:invert(b)}
assert all(evalword(r,images)==id for r in rels)
print('PASS: V,E,F =',n,m,len(F),'Tietze eliminations',steps,'generators',G,'relators',rels)
print('Exponent matrix',M,'det -1; nontrivial A5 representation',a,b)
