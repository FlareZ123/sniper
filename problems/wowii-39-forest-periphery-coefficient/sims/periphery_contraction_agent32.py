#!/usr/bin/env python3
"""Exact small-family diagnostics for forest contraction and laminar Kraft bounds.
All proofs are analytic; this script uses only the Python standard library.
"""
from collections import Counter
from fractions import Fraction
from random import Random


def forest_rank(r, active):
    """Maximum number of active blocks whose full incidence graph is acyclic."""
    states = {tuple(range(r)): 0}
    for mask in active:
        idx = [i for i in range(r) if mask >> i & 1]
        if len(idx) < 2:
            continue
        nxt = states.copy()
        for p, score in states.items():
            c = {p[i] for i in idx}
            if len(c) != len(idx):
                continue
            q = tuple(min(c) if x in c else x for x in p)
            nxt[q] = max(nxt.get(q, -1), score+1)
        states = nxt
    return max(states.values())


def all_stats(r, blocks):
    for T in range(1, 1 << r):
        k = T.bit_count()
        if k < 2:
            continue
        active = [b&T for b in blocks if (b&T).bit_count() >= 2]
        rank = forest_rank(r, active)
        yield k, active, rank


def weights(r):
    x = 1
    v = [Fraction(0), Fraction(0)]
    for d in range(2, r+1):
        x = (d-1)*x+1
        v.append(1-Fraction(1,x))
    return v


def check_family(r, blocks):
    v = weights(r)
    for k, active, rank in all_stats(r, blocks):
        assert len(active)-rank >= k-1
        assert sum(v[b.bit_count()] for b in active) >= k-1
        # Verify the exact fixed-point weights and all greedy threshold bounds.
        H = Counter(b.bit_count() for b in active)
        p = list(range(r)); m = Counter()
        for j in range(2,r+1):
            for b in active:
                if b.bit_count() != j:
                    continue
                c = {p[i] for i in range(r) if b>>i&1}
                if len(c) == j:
                    p = [min(c) if z in c else z for z in p]
                    m[j] += 1
            R = sum((d-1-v[d-1])*m[d] for d in range(2,j+1))
            upper = sum((v[d-1] if d<=j else v[d])*H[d] for d in range(2,r+1))
            assert R >= k-1-upper
        assert sum(m.values()) <= rank
    return (1<<r)-r-1


def make_feasible(r, blocks):
    deficit = max((k-1+max(rank,1)-len(a) for k,a,rank in all_stats(r,blocks)),default=0)
    return blocks+[(1<<r)-1]*max(0,deficit)


def add(a,b):
    return (a[0]+b[0],a[1]+b[1])


def phi_inverse(a):
    # (a+b*phi)*(phi-1) = b-a+a*phi.
    return (a[1]-a[0],a[0])


def power_inverse(k):
    a=(1,0)
    for _ in range(k):
        a=phi_inverse(a)
    return a


def nonnegative(a):
    # sign(a+b*phi) = sign(2*a+b + b*sqrt(5)).
    u=2*a[0]+a[1]; b=a[1]
    if u>=0 and b>=0:
        return True
    if u<0 and b<=0:
        return False
    if b<0:
        return u*u>=5*b*b
    return 5*b*b>=u*u


def random_tree(r,rng):
    tree={}
    def make(leaves):
        mask=sum(1<<i for i in leaves)
        if len(leaves)==1:
            return mask
        q=rng.randint(2,min(len(leaves),4))
        rng.shuffle(leaves)
        cuts=[0]+sorted(rng.sample(range(1,len(leaves)),q-1))+[len(leaves)]
        children=[make(leaves[cuts[i]:cuts[i+1]]) for i in range(q)]
        tree[mask]=[children,rng.randint(1,4),0]
        return mask
    root=make(list(range(r)))
    return root,tree


def deficit(v,tree):
    if v not in tree:
        return 0
    children,m,t=tree[v]
    return max(0,len(children)-1-m+max(1,sum(deficit(c,tree) for c in children)))


def check_kraft(r,root,tree,rng):
    # Add the exact root multiplicity needed for universal feasibility.
    tree[root][1]+=deficit(root,tree)
    assert deficit(root,tree)==0
    for v in tree:
        tree[v][2]=rng.randrange(tree[v][1]+1)
    t=sum(z[2] for z in tree.values())
    for K in range(2,r+2):
        a=(0,0)
        for i in range(r):
            cost=sum(m-bad for v,(_,m,bad) in tree.items() if v.bit_count()>=K and v>>i&1)
            a=add(a,power_inverse(cost))
        assert nonnegative(((K-1)*(t+1)**2-a[0],-a[1]))
    # Independently validate the unexceptional Kraft bound.
    a=(0,0)
    for i in range(r):
        cost=sum(m for v,(_,m,_) in tree.items() if v>>i&1)
        a=add(a,power_inverse(cost))
    assert nonnegative((1-a[0],-a[1]))
    return r+1


def main():
    rng=Random(320039)
    tested=0; laminar=0; kraft=0
    for r in range(2,8):
        for _ in range(25):
            blocks=[rng.randrange(1,1<<r) for _ in range(rng.randint(1,2*r+2))]
            blocks=make_feasible(r,blocks)
            tested+=check_family(r,blocks)
        for _ in range(20):
            root,tree=random_tree(r,rng)
            # Exact equivalence of deficit recursion and all subset constraints.
            blocks=[v for v,(_,m,_) in tree.items() for _ in range(m)]
            valid=all(len(a)-rank>=k-1 for k,a,rank in all_stats(r,blocks))
            assert valid==(deficit(root,tree)==0)
            laminar+=1
            kraft+=check_kraft(r,root,tree,rng)
    for r in range(8,41):
        for _ in range(20):
            root,tree=random_tree(r,rng)
            kraft+=check_kraft(r,root,tree,rng)
    # Bound C by a rational tail bound.
    v=weights(20)
    partial=sum((1-v[j])/((j-1)*j) for j in range(2,21))
    tail=(1-v[20])/20
    C_lo=1-partial-tail; C_hi=1-partial
    assert Fraction(2814628,1000000)<2/C_hi<=2/C_lo<Fraction(2814630,1000000)
    print(f'{tested} general subset/threshold tests; {laminar} laminar equivalences; {kraft} exact Kraft checks: PASS')
    print(f'2/C in [{float(2/C_hi):.12f}, {float(2/C_lo):.12f}]')


if __name__=='__main__':
    main()
