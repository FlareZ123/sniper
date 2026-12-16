"""Exact virtual-support solver and independent exhaustive checks.
Run: python3 virtual_support80.py
No probabilistic claim depends on the seeded additional checks.
"""
from itertools import combinations, permutations
from random import Random


def gaps(order, W):
    n = len(order)
    a = [(i, v) for i, v in enumerate(order) if v in W]
    if not a:
        return [], []
    return [v for i, v in a], [
        ((a[(j+1) % len(a)][0] - a[j][0]) % n) or n
        for j in range(len(a))]


def good(order, S):
    """Literal odd-gap test, independent of signed matching solver."""
    return bool(S) and all(d % 2 for d in gaps(order, S)[1])


def signed_edges(order, W):
    a, d = gaps(order, W)
    m = len(a)
    assert m > 0 and m % 2 == 0
    phases = [p for p in (0, 1) if all(d[j] % 2 for j in range(p,m,2))]
    if not phases:
        return None
    assert len(phases) == 1
    return [(a[j], a[(j+1)%m], 1-d[j]%2) for j in range(1-phases[0],m,2)]


def analyze(R, B, W):
    """Return component IDs and parity potentials or None if infeasible."""
    if not W or len(W)%2:
        return None
    red, blue = signed_edges(R,W), signed_edges(B,W)
    if red is None or blue is None:
        return None
    adj = {v: [] for v in W}
    for u,v,p in red + blue:
        adj[u].append((v,p))
        adj[v].append((u,p))
    component, potential, roots = {}, {}, []
    for u in W:
        if u in potential:
            continue
        roots.append(u)
        component[u], potential[u] = u, 0
        q = [u]
        for v in q:
            for w,p in adj[v]:
                x = potential[v]^p
                if w not in potential:
                    component[w], potential[w] = u,x
                    q.append(w)
                elif potential[w] != x:
                    return None
    return component,potential,roots


def solve(R,B,W,forced=None):
    """Return (ordered partitions count, one partition) with fixed class bits."""
    data = analyze(R,B,W)
    if data is None:
        return 0,None
    comp,pot,roots = data
    fix = {}
    for v,b in (forced or {}).items():
        r,x = comp[v],pot[v]^b
        if r in fix and fix[r] != x:
            return 0,None
        fix[r] = x
    A = {v for v in W if pot[v]^fix.get(comp[v],0)}
    T = W-A
    return 2**(len(roots)-len(fix)), (A,T)


def brute(R,B,W,forced=None):
    """Independent enumeration of ordered nonempty common odd-gap partitions."""
    a = sorted(W)
    count=0
    for k in range(1,len(a),2):
        for t in combinations(a,k):
            S=set(t)
            if any((v in S)!=b for v,b in (forced or {}).items()):
                continue
            if all(good(o,z) for o in (R,B) for z in (S,W-S)):
                count+=1
    return count


def physical(order,W):
    """Literal support matching along actual edges (not virtual gaps)."""
    if not W or len(W)%2:
        return False
    a,d=gaps(order,W)
    return any(all(d[j]==1 for j in range(p,len(a),2)) for p in (0,1))


def odd_arcs(order,W,u,v):
    """Interior W-labels of each odd ambient arc joining u,v."""
    n=len(order); pos={x:i for i,x in enumerate(order)}
    out=[]
    for x,y in ((u,v),(v,u)):
        d=(pos[y]-pos[x])%n
        if d%2:
            out.append({z for z in W if 0<(pos[z]-pos[x])%n<d})
    # Odd circumference implies exactly one odd arc for any distinct pair.
    assert len(out)==1
    return out[0]


def refine(R,B,W):
    """Exact test for splitting one of a two-class partition into 3 classes
    by extracting a pair consecutive in that class in both cyclic orders.
    This is not a test for all possible four-class partitions.
    """
    if len(W)<4:
        return None
    for u,v in combinations(sorted(W),2):
        inter=odd_arcs(R,W,u,v)|odd_arcs(B,W,u,v)
        count,p=solve(R,B,W,{**{w:0 for w in inter},u:1,v:1})
        if count:
            A,T=p
            # A is nonempty odd and contains 2 distinct labels, so |A| >= 3.
            return ({u},{v},A-{u,v},T)
    return None


def family(k):
    """2k anchors, n=4k-1, common virtual refinement, connected physical support."""
    W=set(range(2*k)); rest=list(range(2*k,4*k-1))
    def make(anchor,even_index):
        r=[]; it=iter(rest)
        for i,v in enumerate(anchor):
            r.append(v)
            if i%2:
                r.extend(next(it) for _ in range(1 if i==even_index else 2))
        assert len(r)==4*k-1
        return r
    R=make(list(range(2*k)),2*k-1)
    B=make(list(range(1,2*k))+[0],2*k-1)
    return R,B,W


def check(R,B,W,forced=None):
    count,sol=solve(R,B,W,forced)
    assert count==brute(R,B,W,forced),(R,B,W,count,sol,forced)
    if count:
        assert all(good(o,s) for o in (R,B) for s in sol)
        assert all((v in sol[0])==b for v,b in (forced or {}).items())


def brute_refine(R,B,W):
    a=sorted(W)
    for k in range(3,len(a),2):
        for t in combinations(a,k):
            A=set(t); T=W-A
            if not all(good(o,s) for o in (R,B) for s in (A,T)):
                continue
            for u,v in combinations(t,2):
                if all(good(o,A-{u,v}) for o in (R,B)):
                    # Only the stated consecutive-pair refinement is tested.
                    if all(not odd_arcs(o,A,u,v) for o in (R,B)):
                        return True
    return False


if __name__=='__main__':
    for n in (3,5,7):
        R=list(range(n)); count=0; rcount=0
        for t in permutations(range(1,n)):
            # Fix blue rotation, then reflection.
            if t[0]>t[-1]: continue
            B=[0,*t]
            for m in range(2,n,2):
                for W0 in combinations(R,m):
                    W=set(W0)
                    check(R,B,W); count+=1
                    if m>=4:
                        p=refine(R,B,W)
                        assert bool(p)==brute_refine(R,B,W),(R,B,W,p)
                        if p: assert all(good(o,s) for o in (R,B) for s in p)
                        rcount+=1
        print(f'n={n}: exhaustive ordered-count checks {count}, refinement checks {rcount}')
    rng=Random(80)
    for n in (9,11,13,15):
        R=list(range(n))
        for _ in range(1000):
            B=rng.sample(R,n); W=set(rng.sample(R,2*rng.randrange(1,(n+1)//2)))
            check(R,B,W)
            fixed={v:rng.randrange(2) for v in rng.sample(sorted(W),min(3,len(W)))}
            check(R,B,W,fixed)
        print(f'n={n}: 1000 seeded count/forced-count checks')
    for k in range(2,31):
        R,B,W=family(k)
        assert all(physical(o,W) and good(o,set(o)-W) for o in (R,B))
        assert solve(R,B,W)[0]==2
        p=refine(R,B,W)
        assert p and all(good(o,s) for o in (R,B) for s in p)
        # For k <= 6 independently check no proper nonempty common physical support in W.
        if k<=6:
            for m in range(2,len(W),2):
                assert not any(all(physical(o,set(t)) for o in (R,B)) for t in combinations(W,m))
    print('family k=2..30: PASS; direct proper-physical-support checks k=2..6')
