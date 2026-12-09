"""Exact rational coefficient replay; Python standard library only."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb, factorial, prod
from collections import defaultdict
from pathlib import Path

def comps(n,d):
    if n==1:
        yield (d,)
    else:
        for i in range(d+1):
            for e in comps(n-1,d-i):
                yield (i,)+e

def rootpoly(n,edges,k):
    out=defaultdict(int)
    for i,j in edges:
        for t in range(k+1):
            e=[0]*n;e[i]=k-t;e[j]=t
            out[tuple(e)]+=comb(k,t)*(-1)**t
    return out

def mul(a,b):
    out=defaultdict(int)
    for e,x in a.items():
        for f,y in b.items():
            out[tuple(i+j for i,j in zip(e,f))]+=x*y
    return out

def orbit(v,G):
    return set(tuple(v[i] for i in g) for g in G)

def verify(n,edges,alpha,atoms,G,canon):
    T=mul(rootpoly(n,edges,4),rootpoly(n,edges,2))
    S=rootpoly(n,edges,6)
    assert all(w>0 and sum(v)==0 and any(v) for v,w in atoms)
    assert alpha>=0
    O=[(orbit(v,G),w) for v,w in atoms]
    es=[e for e in comps(n,6) if e==canon(e)]
    for e in es:
        target=(T[e]-alpha*S[e])*F(prod(factorial(k) for k in e),720)
        val=sum(w*F(sum(prod(x**k for x,k in zip(v,e) if k) for v in A),len(A)) for A,w in O)
        assert val==target,(n,e,val,target)
    return len(es)

cliques={
4:(F(4,3),[((-3,1,1,1),F(1,40)),((-1,-1,1,1),F(17,40))]),
5:(F(179,110),[((-3,-3,2,2,2),F(1,297)),((-3,0,1,1,1),F(17,297))]),
6:(F(71,35),[((-3,0,0,1,1,1),F(13,126)),((-2,-2,1,1,1,1),F(11,126)),((-1,-1,-1,1,1,1),F(22,63))]),
7:(F(2309123,929790),[((-3,-3,-2,2,2,2,2),F(287,61986)),((-3,-2,1,1,1,1,1),F(2296,51655)),((-3,0,0,0,1,1,1),F(4403,30993))]),
8:(F(2048,645),[((-3,-3,1,1,1,1,1,1),F(343,10320)),((-3,0,0,0,0,1,1,1),F(28,129)),((-1,-1,-1,-1,1,1,1,1),F(1715,2064))])}
for n,(a,vs) in cliques.items():
    E=list(combinations(range(n),2))
    k=verify(n,E,a,vs,list(permutations(range(n))),lambda e:tuple(sorted(e)))
    cost=16*len(E)/(len(E)+15*a)
    bound={4:4,5:5,6:6,7:6,8:6}[n]
    assert cost<=bound
    print("clique",n,"coefficient classes",k,"cost",cost,"bound",bound)

def can1(v):return tuple(sorted(v[:3])+sorted(v[3:5])+sorted(v[5:]))
def can2(v):return tuple(a for p in sorted(tuple(sorted(v[2*i:2*i+2])) for i in range(3)) for a in p)+tuple(sorted(v[6:]))
G1=[a+b+c for a,b,c in product(permutations(range(3)),permutations(range(3,5)),permutations(range(5,8)))]
G2=[tuple(2*i+((j^s[k])&1) for k,i in enumerate(p) for j in range(2))+tuple(6+(j^s[3]) for j in range(2)) for p in permutations(range(3)) for s in product(range(2),repeat=4)]
assert len(G1)==72 and len(G2)==96
lines=iter(Path(__file__).with_name("graphic_root82_data.txt").read_text().splitlines())
for typ,G,can,missing,N in [
    (1,G1,can1,{(0,1),(0,2),(1,2),(3,4)},61),
    (2,G2,can2,{(0,1),(2,3),(4,5)},40)]:
    t,D,n=map(int,next(lines).split());assert t==typ and n==N and D>0
    atoms=[]
    for _ in range(n):
        s,w=next(lines).split();assert len(s)==8 and all(x in "01234" for x in s)
        atoms.append((tuple(int(x)-2 for x in s),F(int(w),D)))
    E=[e for e in combinations(range(8),2) if e not in missing]
    assert all({tuple(sorted((g[i],g[j]))) for i,j in E}==set(E) for g in G)
    assert all(can(e)==min(tuple(e[i] for i in g) for g in G) for e in comps(8,6))
    k=verify(8,E,F(0),atoms,G,can)
    print("residual",typ,"coefficient classes",k,"atoms",n)
assert next(lines,None) is None
print("PASS: all clique reserves and both residual identities")
