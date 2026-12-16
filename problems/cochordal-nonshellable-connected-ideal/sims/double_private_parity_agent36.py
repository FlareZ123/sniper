"""Independent finite diagnostic for the two-root lemma and four-mark masks.
No finite-order assertion is used in the analytic proof.
Run: python3 double_private_parity_agent36.py
"""
from itertools import combinations, product
from random import Random


def connected(adj, live):
    if not live:
        return False
    seen = live & -live
    todo = seen
    while todo:
        bit = todo & -todo
        todo ^= bit
        new = adj[bit.bit_length()-1] & live & ~seen
        seen |= new
        todo |= new
    return seen == live


def branch(n, edges, z, w):
    # Interior vertices 0..n-1, terminal vertices n and n+1.
    a = [0] * (n+2)
    def add(i,j):
        a[i] |= 1 << j
        a[j] |= 1 << i
    for i,j in edges:
        add(i,j)
    for i in range(n):
        if z >> i & 1:
            add(i,n)
        if w >> i & 1:
            add(i,n+1)
    return a


def pure_path(a):
    n = len(a)-2
    return (a[n].bit_count() == a[n+1].bit_count() == 1
            and all(a[i].bit_count() == 2 for i in range(n))
            and connected(a,(1 << (n+2))-1))


def strong(a):
    n = len(a)-2
    return any(connected(a,((1 << (n+2))-1) ^ (1 << i)) for i in range(n))


def all_branches(n):
    es = list(combinations(range(n),2))
    for mask in range(1 << len(es)):
        edges = [e for j,e in enumerate(es) if mask >> j & 1]
        if not connected(branch(n,edges,0,0),(1 << n)-1):
            continue
        for z,w in product(range(1 << n), repeat=2):
            if z or w:
                yield branch(n,edges,z,w)


def join(a,b):
    # Identify terminals z,w but retain distinct interiors.
    m,n=len(a)-2,len(b)-2
    g=[0]*(m+n+2)
    for h,idx in ((a,list(range(m))+[m+n,m+n+1]),
                  (b,list(range(m,m+n))+[m+n,m+n+1])):
        for i,j in combinations(range(len(h)),2):
            if h[i] >> j & 1:
                u,v=idx[i],idx[j]
                g[u]|=1 << v; g[v]|=1 << u
    return g


def check_pair(a,b):
    g=join(a,b); n=len(g)-2; full=(1 << len(g))-1
    if not connected(g,full):
        return False
    U=[i for i in range(n) if connected(g,full ^ (1 << i))]
    if len(U)<2:
        return False
    q=[0]*n
    for i,j in combinations(U,2):
        if connected(g,full ^ (1 << i) ^ (1 << j)):
            q[i]|=1<<j; q[j]|=1<<i
    u=sum(1<<i for i in U)
    assert connected(q,u) == (not (pure_path(a) and pure_path(b))), (a,b,U,q)
    return True


def mask_diagnostic():
    tested=0
    for J in product(range(4),repeat=4):
        I={i for i,m in enumerate(J) if m==3}
        E=set()
        for p,q in combinations(range(4),2):
            s,t=sorted(set(range(4))-{p,q})
            if J[s]|J[t] != 3:
                continue
            if t-s>1 and not (J[s]&J[t]):
                continue
            E.add((p,q))
        if not I:
            assert E <= {(0,1),(0,3),(2,3)}
        elif len(I)==1:
            i=next(iter(I));extra={e for e in E if i in e}
            assert len(extra)<=2
            if len(extra)==2:
                assert i in (0,3) and (0,3) in extra
        elif len(I)==2:
            e=tuple(sorted(I))
            if e in E:
                assert e in {(0,1),(0,3),(2,3)}
        # If b has no H-neighbor, 3 is mandatory. A cyclic unfilled
        # graph on 0,1,2 with J_3 != 3 requires 0,1 meet both branches.
        if J[3]!=3 and {(0,1),(0,2),(1,2)} <= E:
            assert J[0]==J[1]==3 and J[3] in (1,2)
        tested+=1
    return tested


def main():
    branches=[a for n in range(1,5) for a in all_branches(n)]
    both=[a for a in branches if a[-2] and a[-1]]
    for a in both:
        assert strong(a) == (not pure_path(a)),a
    small=[a for a in branches if len(a)<=5]
    exhaustive=sum(check_pair(a,b) for a,b in product(small,repeat=2))
    rng=Random(3603869)
    sampled=sum(check_pair(rng.choice(branches),rng.choice(branches)) for _ in range(20000))
    print('two-terminal branches checked:',len(both))
    print('eligible exhaustive branch pairs (each order <=3):',exhaustive)
    print('eligible seeded branch pairs (each order <=4):',sampled)
    print('component-mask patterns:',mask_diagnostic())
    print('PASS')

if __name__=='__main__':
    main()
