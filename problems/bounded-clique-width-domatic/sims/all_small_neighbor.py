#!/usr/bin/env python3
"""Exact replay of top-down highest-incomplete-join coloring for cw<=3."""
from random import Random
from collections import defaultdict
import sys


class Expr:
    def __init__(self):
        self.nodes = []
        self.parents = []
        self.n = 0

    def add(self, classes, children=(), op=None):
        i = len(self.nodes)
        self.nodes.append((tuple(map(frozenset, classes)), children, op))
        self.parents.append(None)
        for c in children:
            assert self.parents[c] is None
            self.parents[c] = i
        return i

    def leaf(self, label):
        c = [set(), set(), set()]
        c[label].add(self.n)
        self.n += 1
        return self.add(c)

    def union(self, a, b):
        A, B = self.nodes[a][0], self.nodes[b][0]
        assert not set.union(set(), *A) & set.union(set(), *B)
        return self.add([A[i] | B[i] for i in range(3)], (a, b))

    def relabel(self, a, i, j):
        A = list(self.nodes[a][0]); A[j] |= A[i]; A[i] = frozenset()
        return self.add(A, (a,))

    def join(self, a, i, j):
        return self.add(self.nodes[a][0], (a,), (i, j))

    def sentinel(self, a):
        return self.add(self.nodes[a][0], (a,))


def random_expr(rng, n, comb=False, full=False):
    E = Expr()
    def build(n):
        if n == 1:
            a = E.leaf(rng.randrange(3))
        else:
            k = 1 if comb else rng.randrange(1, n)
            a = E.union(build(k), build(n-k))
        for _ in range(rng.randrange(1, 6 if full else 4)):
            i, j = rng.sample(range(3), 2)
            if rng.randrange(4 if full else 2):
                a = E.join(a, i, j)
            else:
                a = E.relabel(a, i, j)
        return a
    return E, E.sentinel(build(n))


def adversary(d):
    # Modified PTT, with all child packs actually joined to the old inert class.
    E = Expr()
    def many(k, label):
        a = E.leaf(label)
        for _ in range(k-1): a = E.union(a, E.leaf(label))
        return a
    def build(h):
        if h == 1:
            return E.join(E.union(E.leaf(0), many(d, 2)), 0, 2)
        a = build(h-1)
        for _ in range(d-1): a = E.union(a, build(h-1))
        a = E.join(E.union(a, many(d, 1)), 0, 1)
        a = E.relabel(a, 0, 1)
        return E.join(E.union(a, E.leaf(0)), 0, 2)
    return E, E.sentinel(build(d))


def layered_hub(rng, n):
    # A long sequence of two-large-class interactions and merge/split histories.
    E = Expr()
    a = E.leaf(0)
    for _ in range(n):
        b = E.leaf(1)
        for _ in range(rng.randrange(2, 8)): b = E.union(b, E.leaf(1))
        a = E.union(a, b)
        a = E.union(a, E.leaf(2))
        a = E.join(a, 0, 2)
        a = E.join(a, 1, 2)
        a = E.relabel(a, 2, rng.randrange(2))
        if rng.randrange(3):
            a = E.join(a, 0, 1)
            a = E.relabel(a, 1, 0)
    return E, E.sentinel(a)


def check(E, root, K, q, Z):
    N = E.n; ns = len(E.nodes)
    depth = [0]*ns; order=[]; labs=[]
    for A, _, _ in E.nodes:
        labs.append({v:i for i,L in enumerate(A) for v in L})
    stack=[root]
    while stack:
        a=stack.pop();order.append(a)
        for c in E.nodes[a][1]: depth[c]=depth[a]+1;stack.append(c)
    entry=[root]*N
    for a in reversed(order):
        for A in E.nodes[a][0]:
            if len(A)>=K:
                for v in A:
                    if entry[v]==root:entry[v]=a
    # root is a dummy sentinel, never a genuine first-large entry.
    batches=defaultdict(list)
    for x,n in enumerate(entry): batches[n].append(x)
    B=[defaultdict(list) for _ in range(N)]
    S=[defaultdict(list) for _ in range(N)]
    candidates=[[] for _ in range(N)]
    for j in order:
        A,_,op=E.nodes[j]
        if op is None:continue
        for i,k in (op,op[::-1]):
            if not A[i] or not A[k] or len(A[i])>=K:continue
            for x in A[i]:
                n=entry[x]; assert depth[n]<depth[j]
                if len(A[k])>=K:
                    v=next(iter(A[k]));
                    candidates[x].append((depth[j],j,0,v))
                    for t in A[k]: B[t][x].append(j)
                else:
                    for t in A[k]:
                        S[t][x].append(j)
                        if depth[entry[t]]<depth[n]: candidates[x].append((depth[j],j,1,t))
    for c in candidates:c.sort()
    colors=dict(Z);C={};P={};chosen={};before={};Q=(1<<q)-1
    def mask(xs):
        ans=0
        for x in xs:
            if x not in Z: ans|=1<<colors[x]
        return ans
    for n in order:
        A,_,_=E.nodes[n];pa=E.parents[n]
        p=[0]*3
        if pa is not None:
            PA,_,op=E.nodes[pa]
            for i,L in enumerate(A):
                if not L:continue
                pi=labs[pa][next(iter(L))]
                assert L<=PA[pi]
                p[i]=P[pa][pi]
                if op is not None and pi in op and len(PA[pi])>=K:
                    k=op[0] if pi==op[1] else op[1]
                    if len(PA[k])<K:p[i]|=mask(PA[k])
        P[n]=p
        for t in batches[n]: C[t]=p[labs[n][t]]
        for x in batches[n]:
            if x in Z:continue
            info=None;d=0
            for _,j,kind,t in candidates[x]:
                pal=p[labs[n][t]] if kind==0 else C[t]
                if pal!=Q:
                    d=next(i for i in range(q) if not(pal>>i&1));info=(j,kind,t,pal);break
            colors[x]=d;chosen[x]=info
            for t in S[x]:
                if depth[entry[t]]<depth[n]:
                    C[t]|=1<<d
    # Exact palette invariants, and every component of the proof bound.
    count=0;worst=0;cases=[0]*6
    for t in range(N):
        b=set(B[t])-Z.keys();s=set(S[t])-Z.keys();L=b|s
        expected=b|{x for x in s if depth[entry[x]]>depth[entry[t]]}
        assert C[t]==mask(expected)
        r=mask(L).bit_count()
        if r==q:continue
        count+=1
        if not L:continue
        worst=max(worst,len(L))
        assert len(b)<=7*r*(K-1),(t,K,q,len(b),r)
        assert len(s)<=(3*r+6)*(K-1),(t,K,q,len(s),r)
        assert len(L)<=(10*r+6)*(K-1)
        good=defaultdict(list);badl=defaultdict(list);bads=defaultdict(list)
        for x in b:
            n=entry[x];d=colors[x];J,kind,u,pal=chosen[x]
            assert all(depth[J]<=depth[j] for j in B[t][x])
            assert t in labs[J] and len(E.nodes[J][0][labs[J][t]])>=K
            if not(P[n][labs[n][t]]>>d&1):good[d].append(x)
            elif kind==0:badl[d].append(x)
            else:bads[d].append(x)
        assert all(len(v)<=2*(K-1) for v in good.values())
        assert all(len(v)<=K-1 for v in badl.values())
        assert all(len(v)<=4*(K-1) for v in bads.values())
        for i,c in enumerate((good,badl,bads)):cases[i]+=sum(map(len,c.values()))
        outside=set();early=set();smallchoice=set();largechoice=set()
        for x in s:
            if any(max(map(len,E.nodes[j][0]))<K for j in S[t][x]):outside.add(x)
            elif depth[entry[x]]<=depth[entry[t]]:early.add(x)
            else:
                J,kind,u,pal=chosen[x]
                assert all(depth[J]<=depth[j] for j in S[t][x])
                (largechoice if kind==0 else smallchoice).add(x)
        assert len(outside)<=3*(K-1) and len(early)<=3*(K-1)
        assert len(smallchoice)<=r*(K-1) and len(largechoice)<=2*r*(K-1)
        cases[3]+=len(outside|early);cases[4]+=len(smallchoice);cases[5]+=len(largechoice)
    return count,worst,cases


if __name__=='__main__':
    rng=Random(3112644);runs=0;targets=0;missing=0;worst=0;types=[0]*6
    def test(E,root):
        global runs,targets,missing,worst,types
        for K in (2,3,4,5,7):
            q=rng.randrange(2,K+1)
            for p in (0,0.2,0.65):
                Z={x:rng.randrange(q) for x in range(E.n) if rng.random()<p}
                c,w,t=check(E,root,K,q,Z);runs+=1;targets+=E.n;missing+=c;worst=max(worst,w)
                types=[a+b for a,b in zip(types,t)]
    for i in range(int(sys.argv[1]) if len(sys.argv)>1 else 120):
        test(*random_expr(rng,rng.randrange(8,70),bool(i%2),bool(i%3)))
    for _ in range(12):test(*layered_hub(rng,20))
    for d in (2,3,4):test(*adversary(d))
    print('PASS runs',runs,'targets',targets,'missing',missing,'max_missing_trace',worst,'charge_types',types)
