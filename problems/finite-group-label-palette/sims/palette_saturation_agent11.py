#!/usr/bin/env python3
"""Finite diagnostics for the modular triangle-list hardness construction."""
from itertools import product, permutations, combinations
from random import Random
from functools import lru_cache

@lru_cache(maxsize=256)
def triangle_states(s, palette):
    out = {}
    for x,y,z in product(palette, repeat=3):
        u,v=(x+z)%s,(y+z)%s
        if u==v: continue
        for w in range(s):
            if w!=u and w!=v:
                out.setdefault(w,[]).append(((x+y)%s,(x,y,z)))
    return out

def proper(s, edges, labels):
    w = {}
    for (u,v),x in zip(edges,labels):
        w[u]=(w.get(u,0)+x)%s
        w[v]=(w.get(v,0)+x)%s
    return all(w[u]!=w[v] for u,v in edges)

def realize(s,core,weights,restricted,unrestricted=False):
    edges=list(core); labels=[1]*len(edges); sums=[0]*len(weights)
    for u,v in core: sums[u]+=1; sums[v]+=1
    n=len(weights)
    states=triangle_states(s, range(s) if unrestricted else (1,2))
    for v in range(len(weights)):
        w=weights[v]
        if v in restricted:
            c,(x,y,z)=states[w][0]
            edges += [(v,n),(v,n+1),(n,n+1)]; labels += [x,y,z]
            sums[v]+=c; n+=2
        count=(w-sums[v]-(s-1))%s
        for i in range(s-1):
            x=2 if i<count else 1
            y=next(y for y in (1,2) if (x+y)%s!=w)
            edges += [(v,n),(n,n+1)]; labels += [x,y];n+=2
    assert proper(s,edges,labels)
    if not unrestricted: assert all(x in (1,2) for x in labels)
    return len(edges)

def equality_graph(r, H):
    n=max((max(e) for e in H),default=-1)+1; edges=[]; colors=[0]*n
    for u,v in H:
        a,b=len(colors),len(colors)+1;colors.extend([0,1]);edges.append((a,b))
        for x,y in [(u,a),(v,b)]:
            C=list(range(len(colors),len(colors)+r-1))
            colors.extend(c for c in range(r+1) if c not in {colors[x],colors[y]})
            del colors[len(C)+C[0]:]
            edges.extend(combinations(C,2));edges.extend((z,j) for z in [x,y] for j in C)
    return edges,colors

def equality_witness(r,H,col):
    edges=[];colors=list(col)
    for u,v in H:
        a,b=len(colors),len(colors)+1;colors.extend([col[u],col[v]]);edges.append((a,b))
        for x,y in [(u,a),(v,b)]:
            C=list(range(len(colors),len(colors)+r-1))
            colors.extend(c for c in range(r) if c!=colors[x]);assert colors[x]==colors[y]
            edges.extend(combinations(C,2));edges.extend((z,j) for z in [x,y] for j in C)
    return edges,colors

def nae_graph(clauses, assignment=None):
    occurrences={};weights=[];edges=[];restrict=set()
    for clause in clauses:
        C=[]
        for j,(x,neg) in enumerate(clause):
            v=len(weights);C.append(v);restrict.add(v)
            weights.append(j if assignment is None else int(bool(assignment[x])^neg))
            occurrences.setdefault(x,[]).append((v,neg))
        U=list(range(len(weights),len(weights)+3))
        w=next(P for P in permutations(range(3)) if all(P[i]!=weights[C[i]] for i in range(3)))
        weights.extend(w);edges.extend(combinations(U,2));edges.extend(zip(U,C))
    for O in occurrences.values():
        for (u,a),(v,b) in zip(O,O[1:]):
            k=2 if a==b else 3
            I=list(range(len(weights),len(weights)+k-1));restrict.update(I)
            palette=range(3) if assignment is None else range(2)
            pathcol=next(T for T in product(palette,repeat=k-1) if all(x!=y for x,y in zip((weights[u],)+T,T+(weights[v],))))
            weights.extend(pathcol);path=[u]+I+[v];edges.extend(zip(path,path[1:]))
    return edges,weights,restrict

def main():
    cases=0;ec=0
    for s in range(3,51):
        for a,b in combinations(range(s),2):
            S=triangle_states(s,(a,b));expected=set(range(s))-{(a+b)%s}
            assert set(S)<=expected
            if (2*a)%s!=(2*b)%s: assert set(S)==expected
            cases+=1
        if s<=20: assert set(triangle_states(s,range(s)))==set(range(s))
    for T in product(range(3),repeat=3):
        can=any(all(P[i]!=T[i] for i in range(3)) for P in permutations(range(3)))
        assert can==(len(set(T))>=2)
    rng=Random(5516);tests=0
    for s in range(4,21):
        r=s-1
        for _ in range(12):
            n=8; col=[rng.randrange(r) for _ in range(n)]
            H=[(u,v) for u,v in combinations(range(n),2) if col[u]!=col[v] and rng.random()<0.4]
            if not H:continue
            col=col[:max(max(e) for e in H)+1]
            E,C=equality_graph(r,H);E2,C2=equality_witness(r,H,col);assert E==E2
            R=set(range(len(C)));assert all(C[u]!=C[v] for u,v in E)
            allowed=[w for w in range(s) if w!=3%s]
            ec+=realize(s,E,C,R,True);ec+=realize(s,E,[allowed[w] for w in C2],R)
            tests+=2
    for _ in range(300):
        n=6;A=[rng.randrange(2) for _ in range(n)];clauses=[]
        for j in range(5):
            while True:
                L=[(rng.randrange(n),bool(rng.randrange(2))) for _ in range(3)]
                if len({bool(A[x])^neg for x,neg in L})==2:break
            clauses.append(L)
        E,C,R=nae_graph(clauses);E2,C2,R2=nae_graph(clauses,A);assert E==E2 and R==R2
        ec+=realize(3,E,C,R,True)
        ec+=realize(3,E,[(w+1)%3 for w in C2],R);tests+=2
    print('triangle palette states',cases,'constructions',tests,'verified labeled edges',ec)
if __name__=='__main__': main()
