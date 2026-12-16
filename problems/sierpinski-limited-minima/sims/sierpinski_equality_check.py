#!/usr/bin/env python3
"""Independent exact enumeration for the Sierpinski equality classification.
No external dependencies. For fixed B use independent bitmask matching recursion
on all the actual A blocks, not the author's four-state tensor recurrence.
"""
from functools import lru_cache
from itertools import product, combinations
from collections import Counter, deque
from math import comb


def sier(t, m):
    V = list(product(range(m), repeat=t))
    adj = [0] * len(V)
    for i, u in enumerate(V):
        for j in range(i):
            v = V[j]
            h = next((h for h in range(t) if u[h] != v[h]), t)
            if h < t and all(u[l] == v[h] and v[l] == u[h] for l in range(h+1, t)):
                adj[i] |= 1 << j
                adj[j] |= 1 << i
    return V, adj


def bits(x):
    while x:
        a = x & -x
        yield a.bit_length()-1
        x ^= a


def has_cycles_each_component(A, B):
    while B:
        b = B & -B
        C = b
        while True:
            new = C
            for u in bits(C):
                new |= A[u] & B
            if new == C:
                break
            C = new
        if sum((A[u] & C).bit_count() for u in bits(C)) < 2 * C.bit_count():
            return False
        B ^= C
    return True


def no_reciprocal_count(R, B):
    # Direct enumeration of orientations, not inclusion-exclusion.
    V = list(bits(B))
    allowed = [list(bits(R[v] & B)) for v in V]
    if any(not a for a in allowed):
        return 0
    pos = {v:i for i,v in enumerate(V)}
    count = 0
    for w in product(*allowed):
        if all(w[pos[u]] != v for v,u in zip(V,w)):
            count += 1
    return count


def count_by_empty_groups(n, m):
    _, R = sier(n-2, m)
    Qwords, Q = sier(n-1, m)
    tot = (1 << len(Q)) - 1
    groupmask = (1 << m) - 1
    count = Counter()
    valid = Counter()
    for B in range(1 << len(R)):
        f = no_reciprocal_count(R, B)
        assert bool(f) == has_cycles_each_component(R, B), (n,m,B,f)
        if not f:
            continue
        U = tot
        for b in bits(B):
            U ^= groupmask << (b*m)
        # Every available monomer is the unique external/stub port.
        monomers = sum(1 << v for v in bits(U) if (Q[v] & U).bit_count() < m)
        @lru_cache(None)
        def match(mask):
            if not mask:
                return 1
            v = (mask & -mask).bit_length()-1
            tail = mask ^ (1 << v)
            s = match(tail) if (monomers >> v) & 1 else 0
            return s + sum(match(tail ^ (1 << w)) for w in bits(Q[v] & tail))
        g = match(U)
        assert g > 0, (n,m,B)
        count[B.bit_count()] += f*g
        valid[B.bit_count()] += 1
    return dict(sorted(count.items())), dict(sorted(valid.items()))


def rfactor_boundary_counts(m, r, depth):
    # Direct enumerate all K_m intercopy links; count independently by degree.
    E = list(combinations(range(m),2))
    degs = []
    for f in range(1<<len(E)):
        d = [0]*m
        for j in bits(f):
            u,v = E[j]
            d[u]+=1; d[v]+=1
        degs.append(d)
    a = [sum(all(d[i]+(i<b)==r for i in range(m)) for d in degs) for b in range(m+1)]
    for t in range(1,depth+1):
        assert all((a[b]>0) == ((b-r*m**t)%2==0) for b in range(m+1))
        N=sum(__import__('math').comb(m,b)*a[b] for b in range(m+1))
        ratio=max(x for x in a if x)/min(x for x in a if x)
        print('factor',m,r,t,'Ndigits',len(str(N)),'ratio',ratio)
        if t==depth:
            break
        nxt=[]
        for b in range(m+1):
            s=0
            for d in degs:
                z=1
                for i in range(m):
                    z*=a[d[i]+(i<b)]
                s+=z
            nxt.append(s)
        a=nxt


# Construct a local safe patch on the actual S(2,m) graph.  A selected
# extreme may be forced to any of four boundary labels; all other boundary
# ports BF.  Or force one nonextreme A with all boundary ports BF.
def safe_patch(m, target, label):
    V,A=sier(2,m)
    N=len(V)
    U=(1<<N)-1
    extreme={v for v,w in enumerate(V) if w[0]==w[1]}
    isA=label in ('A0','A1')
    isBE=label=='BE'
    B=U^(1<<target) if isA else U
    choices={}
    if isBE:
        assert target in extreme
        choices[target]=-1
        queue=deque([target])
    else:
        # Any triangle in remaining graph is a valid directed cycle.
        tri=next((x for x in combinations(bits(B),3)
                  if all(A[u]>>v&1 for u,v in combinations(x,2))),None)
        assert tri is not None
        for i,v in enumerate(tri): choices[v]=tri[(i+1)%3]
        queue=deque(tri)
    while queue:
        v=queue.popleft()
        for u in bits(A[v]&B):
            if u not in choices:
                choices[u]=v
                queue.append(u)
    assert len(choices)==B.bit_count()
    ports={v:{u:'BE' if w==u else 'BF' for u in bits(A[v])} for v,w in choices.items()}
    for v,w in choices.items():
        if v in extreme:ports[v][-1]='BE' if w==-1 else 'BF'
        assert sum(x=='BE' for x in ports[v].values())==1
    if isA:
        p={u:'A0' for u in bits(A[target])}
        if target in extreme: p[-1]=label
        j=sum(x=='A1' for x in p.values())
        if (j-m)%2: p[next(iter(bits(A[target]))) ]='A1'
        assert (sum(x=='A0' for x in p.values()))%2==0
        ports[target]=p
    allowed={('A0','A0'),('A1','A1'),('BF','BF'),('A0','BF'),('A1','BF'),('BE','BF')}
    allowed|={(y,x) for x,y in allowed}
    for u in range(N):
        for v in bits(A[u]): assert (ports[u][v],ports[v][u]) in allowed
    for v in extreme:
        assert ports[v][-1]==(label if v==target else 'BF')
    return True


def balanced_four_r2():
    m=4;r=2
    E=list(combinations(range(m),2))
    a,b=3,2
    for t in range(1,6):
        A=a**4+4*a*b**3+3*b**4
        B=2*b*b*(a+b)**2
        for j,ans in ((0,A),(2,B),(4,A)):
            total=0
            for f in range(1<<len(E)):
                d=[int(i<j) for i in range(m)]
                for e in bits(f):
                    u,v=E[e];d[u]+=1;d[v]+=1
                if any(x%2 for x in d):continue
                z=1
                for x in d:z*=b if x==2 else a
                total+=z
            assert ans==total
        assert 4**(2**(t-1))*(a-b)==2*b
        a,b=A,B
    print('PASS m=4 r=2 closed ratio through depth 6')


if __name__=='__main__':
    for n,m,expected in [(3,2,2),(4,2,2),(3,3,10),(4,3,6656),(3,4,None),(3,5,None)]:
        C,V = count_by_empty_groups(n,m)
        assert set(C) == ({0} if m==2 else ({0}|set(range(3,m**(n-2)+1))))
        if expected is not None: assert sum(C.values())==expected,(n,m,C)
        print('empty spectrum',n,m,C,'B subsets',V,'total',sum(C.values()))
    for m in range(3,6):
        for r in range(1,m-1):
            rfactor_boundary_counts(m,r,4)
    for m in range(3,9):
        V,_=sier(2,m)
        for c in range(m):
            for label in ('A0','A1','BF','BE'):
                safe_patch(m,V.index((c,c)),label)
        safe_patch(m,V.index((0,1)),'A0')
    balanced_four_r2()
    print('PASS safe patches m=3..8, all corner labels, interior A')
    print('PASS independent empty spectra and parity boundary counts')
