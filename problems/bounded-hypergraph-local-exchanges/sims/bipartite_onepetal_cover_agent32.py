"""Finite diagnostics for the two-pass bipartite one-petal edge-cover theorem."""
from random import Random
from itertools import combinations


def construct(n, ports, ext, options, targets):
    # Vertices of W: sources 0..n-1 and external petals; source-only
    # options use private dummy right vertices not in W or targets.
    W=set(range(n)) | ext
    E=set(options)
    adj={i: sorted(p for j,p in E if j==i and p in ext) for i in range(n)}
    partner={}
    def augment(i,seen):
        for p in adj[i]:
            if p in seen: continue
            seen.add(p)
            if p not in partner or augment(partner[p],seen):
                partner[p]=i
                return True
        return False
    for i in range(n): augment(i,set())
    A={(i,p) for p,i in partner.items()}
    initial_matching_size=len(A)
    covered=set().union(*(set(e) for e in A))
    for v in sorted(W-covered):
        A.add(min(e for e in E if v in e))
    assert len(A)==len(W)-initial_matching_size
    assert W <= set().union(*(set(e) for e in A))
    initial=set(A)
    def used(): return {p for _,p in A}
    def full():
        U=used()
        return {k for k,T in enumerate(targets) if T<=U}
    def moves():
        for i,p in sorted(A):
            if sum(j==i for j,_ in A)!=1: continue
            for k,T in enumerate(targets):
                missing=T-used()
                if len(missing)!=1: continue
                q=next(iter(missing))
                if (i,q) in E: yield ((i,p),(i,q),k)
    def apply(m):
        e,f,k=m
        if e not in A or f in A or sum(j==e[0] for j,_ in A)!=1: return False
        if targets[k]-used()!={f[1]}: return False
        B=A-{e}|{f}
        U={p for _,p in B}
        if not ext<=U or not targets[k]<=U or not all(targets[j]<=U for j in full()): return False
        A.remove(e); A.add(f)
        return True
    candidates=list(moves())
    # Stress-test the reserve mechanism even at finite multiplicities.
    reserves={min(e for e in A if e[1]==p) for p in used() if sum(q==p for _,q in A)>=2}
    relocations=0
    for reserve_pass in (False,True):
        for m in candidates:
            if (m[0] in reserves)==reserve_pass and apply(m): relocations+=1
    assert len(A)==len(initial)
    # All remaining allowed relocations must be absent.
    for m in list(moves()): assert not apply(m)
    C={frozenset(e) for e in A}|{frozenset(T) for k,T in enumerate(targets) if k not in full()}
    H={frozenset(e) for e in E}|{frozenset(T) for T in targets}
    # A dummy port represents a core-only edge, not a required vertex.
    universe=W|ports
    assert universe<=set().union(*C)
    assert all(not universe<=set().union(*(C-{e})) for e in C)
    comparisons=0
    for e,f in combinations(C,2):
        remainder=set().union(*(C-{e,f})); missing=universe-remainder
        for g in H-C:
            comparisons+=1
            assert not missing<=g, (C,e,f,g)
    return relocations,comparisons


def main():
    rng=Random(320126)
    trials=12000
    moves=checks=0
    for _ in range(trials):
        n=rng.randrange(1,9); k=rng.randrange(1,6); size=rng.randrange(0,5)
        start=n; targets=[]
        for _ in range(k):
            s=rng.randrange(1,5); targets.append(set(range(start,start+s))); start+=s
        ports=set().union(*targets); ext=set(range(start,start+size)); start+=size
        E={(i,p) for i in range(n) for p in ports|ext if rng.random()<.30}
        for i in range(n):
            if rng.random()<.45 or not any(j==i for j,_ in E): E.add((i,start+i))
        for p in ext:
            if not any(q==p for _,q in E): E.add((rng.randrange(n),p))
        a,b=construct(n,ports,ext,E,targets); moves+=a; checks+=b
    print(f'PASS {trials} systems; {moves} relocations; {checks} swap comparisons')

if __name__=='__main__': main()
