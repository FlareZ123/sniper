#!/usr/bin/env python3
"""Deterministic regression for the mixed-page finite-cap theorem.
Core edges are not series-compressed; each page path is one parallel label.
The argument in the manuscript, not the finite replay, proves the theorem.
"""
from itertools import combinations
from random import Random
from collections import defaultdict


def mandatory(H, owner):
    n = max((max(e) for e in H), default=-1) + 1
    m = len(H)
    out = []
    for mask in range(1 << n):
        if mask.bit_count() < 3:
            continue
        S = [i for i,(u,v) in enumerate(H) if mask >> u & 1 and mask >> v & 1]
        if len(S) != mask.bit_count():
            continue
        adj = defaultdict(list)
        for i in S:
            u,v = H[i]; adj[u].append(v); adj[v].append(u)
        if len(adj) != len(S) or any(len(a) != 2 for a in adj.values()):
            continue
        seen = set(); todo = [next(iter(adj))]
        while todo:
            u=todo.pop()
            if u in seen: continue
            seen.add(u); todo.extend(adj[u])
        if len(seen)==len(S): out.append(frozenset(S))
    out += [frozenset((owner[x],x)) for x in range(m,len(owner))]
    return out


def cyclic(H, owner, S):
    """Keep the labels lying on a multigraph circuit of row S."""
    ans=set()
    for x in S:
        u,v=H[owner[x]]
        seen={u}; todo=[u]
        while todo and v not in seen:
            a=todo.pop()
            for y in S:
                if y==x: continue
                b,c=H[owner[y]]
                z=c if a==b else b if a==c else -1
                if z>=0 and z not in seen:
                    seen.add(z); todo.append(z)
        if v in seen: ans.add(x)
    return ans


def check(H,owner,R,reps=None):
    assert len(R)==len(owner)
    assert all((j in R[i])==(i in R[j]) for i in range(len(R)) for j in range(len(R)))
    assert all(cyclic(H,owner,S)==S for S in R)
    F=mandatory(H,owner)
    if reps is None: assert all(any(S==D for S in R) for D in F)
    else:
        assert set(reps)==set(F) and len(set(reps.values()))==len(F)
        assert all(R[r]==D for D,r in reps.items())


def solve(H,owner,rng):
    F=mandatory(H,owner); N=len(owner)
    degree=[sum(i in D for D in F) for i in range(N)]
    opts={D:[i for i in range(N) if degree[i]<=len(D)] for D in F}
    for v in opts.values(): rng.shuffle(v)
    fixed={}; used=set()
    def extension():
        R=[set(range(N)) for _ in range(N)]
        for D,r in fixed.items():
            R[r]=set(D)
            for j in range(N):
                if j not in D: R[j].discard(r)
                else: R[j].add(r)
        while True:
            bad=[(i,j) for i in range(N) for j in R[i]-cyclic(H,owner,R[i])]
            if not bad: return R
            for i,j in bad:
                if i in used or j in used: return None
                R[i].discard(j); R[j].discard(i)
    def dfs():
        if len(fixed)==len(F):
            R=extension()
            return (R,dict(fixed)) if R is not None else None
        cand={D:[r for r in opts[D] if r not in used and all((s in D)==(r in C) for C,s in fixed.items())] for D in F if D not in fixed}
        D=min(cand,key=lambda q:len(cand[q]))
        for r in cand[D]:
            fixed[D]=r; used.add(r)
            ret=dfs()
            if ret is not None: return ret
            used.remove(r); del fixed[D]
        return None
    return dfs()


def normalize_bridge_reps(H,owner,R,reps):
    m=len(H); core_cycles=[D for D in reps if all(x<m for x in D)]
    pages=[[] for _ in H]
    for x in range(m,len(owner)): pages[owner[x]].append(x)
    for D,r in list(reps.items()):
        if r<m and len(pages[r])==1 and not any(r in C for C in core_cycles):
            z=pages[r][0]
            assert R[r]==R[z] and z not in reps.values()
            reps[D]=z


def thin(H,owner,R,reps):
    """Keep exceptions and at most one regular page orbit per owner pair.
    Add owner-owner adjacency (including loops) for each kept orbit.
    For a self orbit of length 2 use one page and change it to a fixed point.
    """
    m=len(H); N=len(owner); reps=dict(reps)
    normalize_bridge_reps(H,owner,R,reps)
    pair_rep={x:reps[frozenset((owner[x],x))] for x in range(m,N)}
    pair_rows={r:x for x,r in pair_rep.items()}
    regular={x for x in range(m,N) if x in pair_rows and pair_rows[x] in pair_rows}
    assert all(pair_rows[x]>=m and pair_rows[pair_rows[x]]==x for x in regular)
    exceptions=set(range(m,N))-regular
    groups=defaultdict(list)
    for x in regular:
        y=pair_rows[x]
        if x<=y: groups[tuple(sorted((owner[x],owner[y])))].append((x,y))
    keep=set(range(m))|exceptions
    free=set(range(m))-set(reps.values())
    selected=[]
    for (e,f),orbits in groups.items():
        assert e in free and f in free
        x,y=min(orbits)
        if e==f: y=x
        keep.update((x,y)); selected.append((e,f,x,y))
    R2={i:R[i]&keep for i in keep}
    for e,f,x,y in selected:
        R2[e].add(f); R2[f].add(e)
        if e==f:
            R2[x]={e,x}; R2[e].add(x)
    idx={x:i for i,x in enumerate(sorted(keep))}
    O2=[owner[i] for i in sorted(keep)]
    M2=[{idx[j] for j in R2[i]} for i in sorted(keep)]
    reps2={frozenset(idx[j] for j in D):idx[r] for D,r in reps.items() if D<=keep and r in keep and not any(x in D for x in regular)}
    for e,f,x,y in selected:
        reps2[frozenset((owner[x],idx[x]))]=idx[y]
        reps2[frozenset((owner[y],idx[y]))]=idx[x]
    check(H,O2,M2,reps2)
    T=[owner.count(e)-1 for e in range(m)]
    S=[O2.count(e)-1 for e in range(m)]
    assert all(s<=min(t,max(2,m)) for s,t in zip(S,T))
    assert all(s==t or e in free for e,(s,t) in enumerate(zip(S,T)))
    return O2,M2,reps2,len(exceptions),len(groups)


def add_orbit(H,owner,R,reps,e,f,self_loop=False):
    """Increase page counts at free core labels, preserving witnesses."""
    m=len(H)
    assert e not in reps.values() and f not in reps.values()
    x=len(owner); owner.append(e)
    if e==f and self_loop:
        R.append({e,x}); R[e]|={e,x}; reps[frozenset((e,x))]=x
    else:
        y=x+1; owner.append(f); R.append({f,y}); R.append({e,x})
        R[e]|={f,y}; R[f]|={e,x}
        reps[frozenset((e,x))]=y; reps[frozenset((f,y))]=x


def restore(H,owner,R,reps,target):
    for e,t in enumerate(target):
        while owner.count(e)-1<t: add_orbit(H,owner,R,reps,e,e,True)
    check(H,owner,R,reps)


def main():
    rng=Random(34411202)
    seeds=positive=inflated=exceptions=large=bridge_normalizations=0
    max_pre=max_post=0
    for n in range(2,5):
        all_edges=list(combinations(range(n),2))
        for mask in range(1,1<<len(all_edges)):
            H=[e for i,e in enumerate(all_edges) if mask>>i&1]; m=len(H)
            for j in range(6):
                ts=[rng.randrange(3) for _ in H]
                while sum(ts)+m>10: ts[rng.randrange(m)]=0
                owner=list(range(m))+[e for e,t in enumerate(ts) for _ in range(t)]
                seeds+=1
                sol=solve(H,owner,rng)
                if sol is None: continue
                R,reps=sol; check(H,owner,R,reps); positive+=1
                # Also exercise a randomly chosen representative of duplicate rows.
                free=[e for e in range(m) if e not in reps.values()]
                if free:
                    for k in range(4*m+11):
                        e,f=rng.choice(free),rng.choice(free)
                        add_orbit(H,owner,R,reps,e,f,rng.choice((False,True)))
                    inflated+=1
                check(H,owner,R,reps)
                original=[owner.count(e)-1 for e in range(m)]
                if max(original)>max(2,m): large+=1
                max_pre=max(max_pre,max(original))
                O2,M2,reps2,ex,g=thin(H,owner,R,reps); exceptions+=ex>0
                max_post=max(max_post,max(O2.count(e)-1 for e in range(m)))
                restore(H,O2,M2,reps2,[min(t,max(2,m)) for t in original])
                restore(H,O2,M2,reps2,original)
    print('PASS seeds=%d positive=%d inflated=%d above-cap=%d exceptional=%d max-before=%d max-after-thin=%d' % (seeds,positive,inflated,large,exceptions,max_pre,max_post))

if __name__=='__main__': main()
