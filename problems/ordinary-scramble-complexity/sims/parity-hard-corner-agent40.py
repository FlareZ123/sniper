#!/usr/bin/env python3
"""Exact diagnostics for the parity hard-corner lemma (standard library only)."""
from collections import Counter, defaultdict
from itertools import combinations
from random import Random

RNG = Random(4006120202)
C = Counter()


def bits(s):
    while s:
        q = s & -s
        yield q.bit_length() - 1
        s ^= q


class Graph:
    def __init__(self, n):
        self.n = n
        self.full = (1 << n) - 1
        self.a = [[0] * n for _ in range(n)]

    def add(self, i, j, w=1):
        assert i != j and w > 0
        self.a[i][j] += w
        self.a[j][i] += w

    def cut_table(self):
        deg = list(map(sum, self.a))
        f = [0] * (1 << self.n)
        for s in range(1, len(f)):
            q = s & -s
            i = q.bit_length() - 1
            rest = s ^ q
            f[s] = f[rest] + deg[i] - 2*sum(self.a[i][j] for j in bits(rest))
        return f

    def cross(self, u, v):
        return sum(self.a[i][j] for i in bits(u) for j in bits(v))

    def edge_list(self, parts):
        return tuple(sorted((min(i,j), max(i,j)) for a,b in combinations(parts,2)
                            for i in bits(a) for j in bits(b) if self.a[i][j]))


def cover(edges, memo):
    """Exact vertex cover via the elementary endpoint branching recurrence."""
    if not edges:
        return 0
    if edges in memo:
        return memo[edges]
    u,v = edges[0]
    ans = 1 + min(cover(tuple(e for e in edges if u not in e), memo),
                  cover(tuple(e for e in edges if v not in e), memo))
    memo[edges] = ans
    return ans


def check_counts():
    # O can be empty, so no positive connectivity lower bound is imposed.
    for a in range(1, 17):
        for z in range(a+1):
            for w in range(a-z+1):
                for x in range(a-z-w+1):
                    for y in range(x,a-z-w+1):
                        u,v = a-y-z-w,a-x-z-w
                        if x+y+z > a:
                            continue
                        b,c = y+z,w+u
                        ds = (x+b,x+c,b+c)
                        assert b>=x and c>=x
                        assert all(2*x<=d<=a for d in ds)
                        even = [d for d in ds if d%2==0]
                        assert even
                        assert all(a+x-d//2<=a for d in even)
                        C['corner count patterns'] += 1


def check_graph(g):
    f=g.cut_table()
    if min(f[1:-1])<1:
        return
    memo={}
    # Use one orientation per bipartition to compute bad boundary endpoints,
    # but all oriented shores for the hard-corner tests.
    groups=defaultdict(list)
    cv={}
    for x in range(1,g.full):
        if f[x]<8:
            groups[f[x]].append(x)
            if f[x]%2==0:
                cv[x]=cover(g.edge_list([x,g.full^x]),memo)
    badends={}
    for r in range(3,9):
        for s in range(3):
            h=r+s
            zset=0
            for u,v in cv.items():
                if f[u]<r and v>f[u]//2+s:
                    for i,j in g.edge_list([u,g.full^u]):
                        zset |= (1<<i)|(1<<j)
            badends[r,s]=zset
            C['graph threshold/slack cases']+=1
            if not zset:
                C['even-cover promise cases']+=1
    for a,ss in groups.items():
        for s,t in combinations(ss,2):
            i=s&t; p=s&~t; q=t&~s; o=g.full^(s|t)
            if f[i]>a:
                continue
            # No hard corner is possible if x=0 after swapping.
            if g.cross(i,p)>g.cross(i,q):
                p,q=q,p
            x=g.cross(i,p)
            if not x:
                continue
            b=g.cross(i,q|o); c=g.cross(p,q|o)
            ds=(f[i],f[p],f[q|o])
            assert (b+c,x+b,x+c)==(a,ds[0],ds[1])
            assert all(2*x<=d<=a for d in ds)
            es=[j for j in (i,p,q|o) if f[j]%2==0]
            assert es
            charge=min(cover(g.edge_list([i,p,q|o]),memo),
                       cover(g.edge_list([i,q,p|o]),memo))
            C['exact corner pairs']+=1
            for r in range(max(a+1,3),9):
                for slack in range(3):
                    h=r+slack
                    if charge<h:
                        continue
                    C['hard corner threshold cases']+=1
                    assert all(cv[e]>f[e]//2+slack for e in es)
                    assert badends[r,slack]&(p|q)
    C['weighted graphs']+=1


def heavy_bags(r, sizes):
    g=Graph(sum(sizes)); bags=[]; pos=0
    for n in sizes:
        ids=list(range(pos,pos+n)); pos+=n; bags.append(ids)
        for i,j in combinations(ids,2):
            g.add(i,j,r)
    return g,bags


def mask(vs):
    return sum(1<<v for v in vs)


def quotient_cuts(g,bags,r):
    # Heavy bag cliques ensure that every cheap cut respects all bags.
    masks=list(map(mask,bags)); out=[]
    for m in range(1,(1<<len(bags))-1):
        s=sum(masks[i] for i in bits(m)); d=g.cross(s,g.full^s)
        if d<r:
            out.append((s,d))
    return out


def check_eggs(g, eggs, cheap, h, exact_cover=None):
    assert all(egg for egg in eggs)
    for egg in eggs:
        reached=egg&-egg
        while True:
            nr=reached
            for i in bits(reached):
                for j in bits(egg^reached):
                    if g.a[i][j]:nr|=1<<j
            if nr==reached:break
            reached=nr
        assert reached==egg
    if exact_cover is None:
        assert len(eggs)==h and sum(eggs)==mask(set(j for e in eggs for j in bits(e)))
    else:
        assert all(e.bit_count()==2 for e in eggs)
        assert cover(tuple(tuple(bits(e)) for e in eggs),{})==h
    for s,d in cheap:
        left=any(e&s==e for e in eggs)
        right=any(e&(g.full^s)==e for e in eggs)
        assert not (left and right)
        assert left or right


def sharp_even(t,s):
    r=2*t+2; h=r+s; a=r-1; nI=t+s+1
    g,bs=heavy_bags(r,[nI,a,a,t+1]); I,A,B,O=bs
    # First t I ports face A; last t face B. They overlap in t-s-1.
    for j in range(t):
        g.add(I[j],A[j]);g.add(I[nI-t+j],B[j])
    for j in range(t+1):
        g.add(A[t+j],O[j]);g.add(B[t+j],O[j])
    eggs=[]
    for j,v in enumerate(I):
        u=A[j] if j<t else B[j-(nI-t)]
        eggs.append(mask([u,v]))
    for j in range(t+1):eggs.append(mask([A[t+j],O[j],B[t+j]]))
    im,am,bm,om=map(mask,bs); cheap=quotient_cuts(g,bs,r)
    assert len(cheap)==10
    for u,d in cheap:
        if d%2==0:
            assert d==2*t and cover(g.edge_list([u,g.full^u]),{})==d//2+s+1
    check_eggs(g,eggs,cheap,h)
    assert any(e&(im|am)==e for e in eggs) and any(e&(im|bm)==e for e in eggs)
    assert not any(e&im==e for e in eggs)
    q=min(cover(g.edge_list([im,am,bm|om]),{}),cover(g.edge_list([im,bm,am|om]),{}))
    assert q==h
    C['sharp even families']+=1


def sharp_odd(t,s):
    r=2*t+1; h=r+s; n=t+s+1; m=t-s-1
    g,bs=heavy_bags(r,[n]*3); eggs=[]
    for j in range(m):
        for a,b in combinations(range(3),2):
            u,v=bs[a][j],bs[b][j];g.add(u,v);eggs.append(mask([u,v]))
    ptr=[m]*3
    for a,b in combinations(range(3),2):
        for _ in range(s+1):
            u,v=bs[a][ptr[a]],bs[b][ptr[b]];ptr[a]+=1;ptr[b]+=1
            g.add(u,v);eggs.append(mask([u,v]))
    im,am,bm=map(mask,bs);cheap=quotient_cuts(g,bs,r)
    assert len(cheap)==6
    for u,d in cheap:
        assert d==2*t and cover(g.edge_list([u,g.full^u]),{})==d//2+s+1
    check_eggs(g,eggs,cheap,h,exact_cover=True)
    assert cover(g.edge_list([im,am,bm]),{})==h
    C['sharp odd families']+=1


def dodecahedron():
    # Generalized Petersen G(10,2) is the dodecahedral graph. Outer cycle,
    # spokes, inner step-two cycles. All 2^20 shores are checked exactly.
    g=Graph(20)
    for i in range(10):
        g.add(i,(i+1)%10);g.add(i,10+i);g.add(10+i,10+(i+2)%10)
    f=g.cut_table();assert min(f[1:-1])==3
    for s in range(1,g.full):
        if f[s]==3:assert min(s.bit_count(),20-s.bit_count())==1
        if f[s]==4:
            assert min(s.bit_count(),20-s.bit_count())<=2
            C['dodecahedral four shores']+=1
    pentagon=mask([10,12,14,16,18]);assert f[pentagon]==5
    assert cover(g.edge_list([pentagon,g.full^pentagon]),{})==5
    C['dodecahedral pentagonal matching cuts']+=1


def main():
    check_counts()
    for n in range(4,9):
        for it in range(70):
            g=Graph(n)
            # Connected cycle backbone plus variable extra weighted edges.
            for i in range(n):g.add(i,(i+1)%n,RNG.randrange(1,3))
            for i,j in combinations(range(n),2):
                if RNG.random()<0.22:g.add(i,j,RNG.randrange(1,4))
            check_graph(g)
    # Random sparse trees/bridged graphs test below global connectivity two.
    for n in range(4,9):
        for it in range(40):
            g=Graph(n)
            for i in range(1,n):g.add(i,RNG.randrange(i),RNG.randrange(1,4))
            for i,j in combinations(range(n),2):
                if RNG.random()<0.10:g.add(i,j,1)
            check_graph(g)
    # Some exact hard pairs occur even in tiny graphs; include a four-cycle.
    g=Graph(4)
    for i in range(4):g.add(i,(i+1)%4)
    check_graph(g)
    for t in range(1,6):
        for s in range(t):
            sharp_even(t,s);sharp_odd(t,s)
    dodecahedron()
    assert C['hard corner threshold cases']>0
    for k in sorted(C):print(f'{k}: {C[k]}')
    print('PASS: all exact parity and sharpness diagnostics')


if __name__=='__main__':main()
