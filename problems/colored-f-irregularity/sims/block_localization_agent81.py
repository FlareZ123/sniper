#!/usr/bin/env python3
"""Finite diagnostics for the analytic block-localization theorem (not proof premises)."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import comb, factorial, prod
import random


def pattern(k, edges, vertex_colors=None, oriented=False):
    return (tuple(vertex_colors or [0]*k), dict(edges), oriented)


def edge_label(P, a, b):
    _, E, directed = P
    return E.get((a,b) if directed else tuple(sorted((a,b))))


def embeddings(P, Q):
    """Injective color/edge preserving maps; extra host edges allowed."""
    C,E,D=P; K,L,M=Q; assert D==M
    n=len(C); adj=[set() for _ in C]
    for u,v in E: adj[u].add(v); adj[v].add(u)
    order=[]
    while len(order)<n:
        order.append(max(set(range(n))-set(order), key=lambda x:(len(adj[x]&set(order)),len(adj[x]),-x)))
    # Index host edges by direction and label to make search small.
    out=defaultdict(set); inc=defaultdict(set)
    for (a,b),c in L.items():
        out[a,c].add(b); inc[b,c].add(a)
        if not D: out[b,c].add(a); inc[a,c].add(b)
    allowed=[{j for j,c in enumerate(K) if c==C[i]} for i in range(n)]
    f={}; used=set()
    def visit(s):
        if s==n:
            yield tuple(f[i] for i in range(n)); return
        x=order[s]; cand=allowed[x]-used
        for y in adj[x]&f.keys():
            c=edge_label(P,y,x)
            if c is not None: cand &= out[f[y],c]
            c=edge_label(P,x,y)
            if c is not None: cand &= inc[f[y],c]
        for z in cand:
            f[x]=z; used.add(z); yield from visit(s+1); used.remove(z); del f[x]
    yield from visit(0)


def literal(P,Q):
    _,E,D=P
    def image(f):
        return (tuple(sorted(f)),tuple(sorted((f[a],f[b]) if D else tuple(sorted((f[a],f[b]))) for a,b in E)))
    return {image(f) for f in embeddings(P,Q)}


def homs(P):
    C,E,D=P; k=len(C)
    for f in product(*[[j for j in range(k) if C[i]==C[j]] for i in range(k)]):
        if all(edge_label(P,f[a],f[b])==c for (a,b),c in E.items()): yield f


def profiles(P):
    fs=list(homs(P)); k=len(P[0]); aut=sum(len(set(f))==k for f in fs); assert aut
    counts=Counter(tuple(f.count(i) for i in range(k)) for f in fs)
    ans={}
    for m,h in counts.items():
        c=Fraction(h*prod(factorial(x) for x in m),aut); assert c.denominator==1
        ans[m]=int(c)
    return ans


def W(prof,p,i):
    return sum(c*prod(comb(p[j]-(i==j),m[j]-(i==j)) for j in range(len(p))) for m,c in prof.items() if m[i] and p[i])


def leading(prof,i):
    ans={}
    for m,c in prof.items():
        if m[i]:
            a=tuple(v-(j==i) for j,v in enumerate(m))
            ans[a]=Fraction(c,prod(factorial(v) for v in a))
    return ans


def blowup(P,p):
    C,E,D=P; roles=[i for i,n in enumerate(p) for _ in range(n)]; L={}
    for a,b in product(range(len(roles)),repeat=2):
        if a==b or (not D and a>b):continue
        c=edge_label(P,roles[a],roles[b])
        if c is not None:L[a,b]=c
    return (tuple(C[i] for i in roles),L,D),roles


def aux_host(P,es):
    C,E,D=P; L={}; common={}
    for a,b in product(range(len(es)),repeat=2):
        if a==b or (not D and a>b):continue
        z=set(es[a][:2])&set(es[b][:2]); assert len(z)<=1
        c=edge_label(P,es[a][2],es[b][2])
        if z and c is not None:L[a,b]=c;common[a,b]=next(iter(z))
    return (tuple(C[e[2]] for e in es),L,D),common


def check_local(P,es):
    Q,common=aux_host(P,es); ls=literal(P,Q); deg=Counter(v for vs,_ in ls for v in vs)
    prof=profiles(P); k=len(P[0]); p=defaultdict(lambda:[0]*k)
    for a,b,i in es:p[a][i]+=1;p[b][i]+=1
    for vs,edges in ls:
        assert len({common[e] for e in edges})==1,(P,vs,edges)
    for z,(a,b,i) in enumerate(es):assert deg[z]==W(prof,p[a],i)+W(prof,p[b],i)
    return len(ls),len(es)


def random_tree_blowup(k,rng):
    # Properly typed base tree, central B with k A neighbors, each with k-1 leaves.
    es=[]
    for i in range(k):
        for a,b in product(range(2),repeat=2):
            if a==b==0 or rng.random()<.30:es.append(((0,b),(i+1,a),i))
        for j in range(k):
            if j==i:continue
            for a,b in product(range(2),range(1)):
                if a==b==0 or rng.random()<.20:es.append(((i+1,a),(k+1+i*k+j,b),j))
    return es


def main():
    rng=random.Random(81)
    p6=pattern(6, [((i,j),tuple(sorted((i%3,j%3)))) for i,j in combinations(range(6),2) if j-i<=2])
    c5=pattern(5,[((min(i,(i+1)%5),max(i,(i+1)%5)),0) for i in range(5)])
    k23=pattern(5,[((i,j),0) for i in range(2) for j in range(2,5)])
    # Directed triangle chain: arbitrary arc directions and colors, still short-cycle linked.
    dp=pattern(5,[((i,j) if (i+j)%2 else (j,i),(i+j)%3) for i,j in combinations(range(5),2) if j-i<=2],oriented=True)
    # 2-connected graph with no independent separator: K4 with an attached triangle along an edge.
    stab=pattern(5,[((i,j),0) for i,j in combinations(range(4),2)]+[((0,4),0),((1,4),0)])
    patterns=[p6,c5,k23,dp,stab]; literals=vertices=grid_checks=0
    for P in patterns:
        k=len(P[0]); prof=profiles(P)
        assert tuple([1]*k) in prof
        assert all(max(m)<=k-2 for m in prof)
        for _ in range(6):
            p=[1+rng.randrange(2) for _ in range(k)]
            Q,roles=blowup(P,p); ls=literal(P,Q); deg=Counter(v for vs,_ in ls for v in vs)
            for z,i in enumerate(roles):assert deg[z]==W(prof,p,i)
            for i,j in combinations(range(k),2):
                if leading(prof,i)==leading(prof,j):assert W(prof,p,i)==W(prof,p,j)
            grid_checks+=1
        for _ in range(8):
            a,b=check_local(P,random_tree_blowup(k,rng));literals+=a;vertices+=b
    # Sharp negative control: a literal C6 spans four blocks even over a base tree.
    c6=pattern(6,[((min(i,(i+1)%6),max(i,(i+1)%6)),0) for i in range(6)])
    es=[('L','B0',0),('B0','R',1),('R','Rleaf',2),('R','B1',1),('B1','L',0),('L','Lleaf',5)]
    Q,common=aux_host(c6,es); bad=[(vs,eds) for vs,eds in literal(c6,Q) if len({common[e] for e in eds})>1]
    assert bad
    # Exact ramp capacity tests at moderate scales; independent of asymptotic grid size.
    ramps=0
    for t in (40,80,150):
        for m in (t*t//2,t*t):
            for frac in (Fraction(1,10),Fraction(1,5),Fraction(1,4)):
                lo=(t*frac).__ceil__();hi=(t*frac*Fraction(11,10)).__floor__()
                if lo>hi:continue
                rr=[rng.randint(lo,hi) for _ in range(m)]; E=sum(rr);g=max(1,int(frac*m/(100*t)))
                h,r=divmod(E-g*t*(t-1)//2,t);ss=[h+g*i+(i>=t-r) for i in range(t)]
                assert sum(ss)==E and 0<ss[0]<=ss[-1]<=m
                for q in range(1,t+1): assert sum(ss[-q:])<=sum(min(x,q) for x in rr)
                ramps+=1
    print(f'PASS {len(patterns)} patterns, {grid_checks} full blowups, 40 auxiliary hosts, {vertices} host vertices, {literals} literal selections, {len(bad)} nonlocalized C6 control, {ramps} exact ramp systems')

if __name__=='__main__':main()
