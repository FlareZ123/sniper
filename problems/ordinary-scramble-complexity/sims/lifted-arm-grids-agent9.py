#!/usr/bin/env python3
"""Exact structural regression of lifted near-mincut arm-grid decomposition.
No claim to implement the final MSO decision automaton.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
import random


def k4(t):
    edges=[]
    for (a,b),m in [((0,1),t-1),((2,3),t-1),((0,2),t-1),((1,3),t-1),((0,3),1),((1,2),1)]:
        edges += [(a,b)]*m
    return edges


def prism(l):
    return [(2*i,2*i+1) for i in range(l)] + [(2*i+j,2*((i+1)%l)+j) for i in range(l) for j in range(2)]


def substitute(E, groups, v, t, rng):
    # Replace degree-lambda v by the three nonvirtual vertices of weighted K4.
    a,b,c=max(groups)+1,max(groups)+2,max(groups)+3
    grp=groups.pop(v); groups.update({a:grp,b:grp,c:grp})
    inc=[i for i,(x,y) in enumerate(E) if v in (x,y)]
    ports=[a]*(t-1)+[b]*(t-1)+[c]
    assert len(inc)==len(ports); rng.shuffle(ports)
    for j,w in zip(inc,ports):
        x,y=E[j]; E[j]=(w if x==v else x,w if y==v else y)
    E.extend([(a,b)]+[(a,c)]*(t-1)+[(b,c)]*(t-1))


def boundary(E,s):
    return {i for i,(u,v) in enumerate(E) if ((s>>u)^(s>>v))&1}


def subsets(vs):
    for mask in range(1,1<<len(vs)):
        yield sum(1<<v for i,v in enumerate(vs) if mask>>i&1)


def check_instance(t, P, nP, steps, rng):
    lam=2*t-1
    E=list(P); groups={i:i for i in range(nP)}
    for _ in range(steps):
        deg=Counter(v for e in E for v in e)
        opts=[v for v in groups if deg[v]==lam]
        if opts: substitute(E,groups,rng.choice(opts),t,rng)
    names={v:i for i,v in enumerate(sorted(groups))}
    E=[(names[u],names[v]) for u,v in E]
    groups={names[v]:g for v,g in groups.items()}
    n=len(groups); full=(1<<n)-1
    blocks=[sum(1<<v for v,g in groups.items() if g==i) for i in range(nP)]
    pe=Counter(tuple(sorted((groups[u],groups[v]))) for u,v in E if groups[u]!=groups[v])
    assert pe==Counter(tuple(sorted(e)) for e in P)
    deg=Counter(v for e in P for v in e)
    # Enumerate core cuts to confirm the stated hypotheses and classification.
    cheap=[]
    for S in range(1,1<<(n-1)):
        d=len(boundary(E,S)); assert d>=lam
        if d<=2*t: cheap.append((S,d))
    assert any(d==lam for S,d in cheap)
    pairs=[(u,v) for (u,v),m in pe.items() if deg[u]==deg[v]==lam and m==t-1]
    chains={}; arms=defaultdict(list); totals=Counter()
    for u,v in pairs:
        bundle={i for i,(x,y) in enumerate(E) if {groups[x],groups[y]}=={u,v}}
        assert len(bundle)==t-1
        for a,b in [(u,v),(v,u)]:
            verts=[x for x,g in groups.items() if g==a]
            B=blocks[a]; ext=boundary(E,B)
            C=[]
            for S in subsets(verts):
                d=boundary(E,S)
                if S!=B and len(d)==lam and d&ext==bundle: C.append(S)
            C.sort(key=int.bit_count); C.append(B)
            cuts=[boundary(E,S)-bundle for S in C]
            assert all(len(D)==t for D in cuts)
            for i,j in combinations(range(len(C)),2):
                assert C[i]&C[j]==C[i] and C[i]!=C[j]
                assert boundary(E,C[i])&boundary(E,C[j])==bundle
                assert len(boundary(E,C[j]^C[i]))==2*t
                totals['disjoint-event-pairs']+=1
            if len(C)>1: arms[a].append(C[-2]); totals['proper-events']+=len(C)-1
            chains[a,b]=(C,cuts,bundle)
    for a,As in arms.items():
        assert len(As)<=3 and all(not(X&Y) for X,Y in combinations(As,2))
    # Decorate occurrences by either direct edge, one-vertex path, or triangle.
    actual=[]; limbs={}; nextv=n
    for i,(u,v) in enumerate(E):
        mode=rng.randrange(3)
        if mode==0: actual.append((u,v)); continue
        z=list(range(nextv,nextv+(1 if mode==1 else 3))); nextv+=len(z)
        actual.extend([(u,z[0]),(v,z[-1])])
        if len(z)==3: actual.extend([(z[0],z[1]),(z[1],z[2]),(z[2],z[0])])
        limbs[i]=sum(1<<w for w in z)
    def options(D):
        ids=sorted(D&limbs.keys())
        return [dict(zip(ids,bits)) for bits in product(range(2),repeat=len(ids))]
    def extend(S,bit):
        R=S
        for i,z in limbs.items():
            u,v=E[i]; a,b=(S>>u)&1,(S>>v)&1
            if a==b:
                if a: R|=z
            elif bit[i]: R|=z
        return R
    grid=set(); event_conflicts=Counter()
    for u,v in pairs:
        C,D,bundle=chains[u,v]; F,H,_=chains[v,u]
        for A in D+H:
            for i in A&limbs.keys(): event_conflicts[i]+=1
        cv=[options(A) for A in D]; fv=[options(A) for A in H]
        V={}
        for i,X in enumerate(C):
            for j,Y in enumerate(F):
                S=X|Y
                assert not D[i]&H[j] and boundary(E,S)==D[i]|H[j]
                assert len(boundary(E,S))==2*t
                grid.add(min(S,full^S))
                for a,p in enumerate(cv[i]):
                    for b,q in enumerate(fv[j]):
                        R=extend(S,p|q); V[i,a,j,b]=R
                        assert len(boundary(actual,R))==2*t
                        totals['lifted-grid-cuts']+=1
        for i in range(len(C)-1):
            for j in range(len(F)):
                for a,b,c in product(range(len(cv[i])),range(len(cv[i+1])),range(len(fv[j]))):
                    x,y=V[i,a,j,c],V[i+1,b,j,c]; assert x&y==x
                    totals['variant-nesting']+=1
        for j in range(len(F)-1):
            for i in range(len(C)):
                for a,b,c in product(range(len(fv[j])),range(len(fv[j+1])),range(len(cv[i]))):
                    x,y=V[i,c,j,a],V[i,c,j+1,b]; assert x&y==x
                    totals['variant-nesting']+=1
        # Any monotone choice, here a nonnegative weighted threshold on actual
        # shores, must have SCCs meeting at most one block on each list.
        A=[(0,i,a) for i in range(len(C)) for a in range(len(cv[i]))]
        B=[(1,j,b) for j in range(len(F)-1,-1,-1) for b in range(len(fv[j]))]
        W=A+B; idx={x:i for i,x in enumerate(W)}
        for _ in range(3):
            weights=[rng.randrange(4) for _ in range(nextv)]; threshold=rng.randrange(sum(weights)+1)
            adj=[[] for _ in W]
            for side,L in [(0,A),(1,B)]:
                for x,y in combinations(L,2):
                    if x[1]!=y[1]: adj[idx[x]].append(idx[y])
            for x in A:
                for y in B:
                    S=V[x[1],x[2],y[1],y[2]]
                    chosen=sum(w for i,w in enumerate(weights) if S>>i&1)>=threshold
                    a,b=(idx[y],idx[x]) if chosen else (idx[x],idx[y]);adj[a].append(b)
            # Exact reachability suffices for these bounded samples.
            reach=[]
            for a in range(len(W)):
                q=[a]; seen={a}
                for x in q:
                    for y in adj[x]:
                        if y not in seen: seen.add(y);q.append(y)
                reach.append(seen)
            for a in range(len(W)):
                Cmp=[W[b] for b in reach[a] if a in reach[b]]
                assert all(len({x[1] for x in Cmp if x[0]==s})<=1 for s in (0,1))
            totals['shuffle-scc-tests']+=1
    assert max(event_conflicts.values(),default=0)<=6
    for S,d in cheap:
        other=full^S
        if any(S&X==S or other&X==other for X in blocks): continue
        if all(not(S&X) or S&X==X for X in blocks): continue
        assert min(S,other) in grid
        totals['genuine-split-grids']+=1
    totals['cheap-core-cuts']+=len(cheap)
    totals['graphs']+=1
    totals['high-degree-quotient']+=any(d>lam for d in deg.values())
    return totals


def main():
    rng=random.Random(921207)
    total=Counter()
    for t in range(2,7):
        for j in range(10):
            P=k4(t); n=4
            if t==2 and j%4==0: P=prism(5);n=10
            if j%5==1: P += [(0,1)]*2
            steps=1+(j%4)
            if n==10: steps=min(steps,2)
            total.update(check_instance(t,P,n,steps,rng))
    print(dict(total))
    assert total['proper-events']>0 and total['genuine-split-grids']>0

if __name__=='__main__': main()
