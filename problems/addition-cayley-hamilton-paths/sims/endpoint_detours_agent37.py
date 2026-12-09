#!/usr/bin/env python3
"""Exact constructive checks for the two-loop endpoint detour theorem.
No external libraries. Every generated path is checked in the original group.
"""
from itertools import product
from random import Random
from collections import defaultdict

class Group:
    def __init__(self, moduli, carry=0):
        self.mods = tuple(moduli)
        self.z = (0,) * len(self.mods)
        self.carry = carry
        if carry:
            assert len(self.mods) == 2

    def norm(self, x):
        x = list(x)
        if self.carry:
            q, x[1] = divmod(x[1], self.mods[1])
            x[0] += q * self.carry
        return tuple(v % m for v, m in zip(x, self.mods))

    def add(self, x, y): return self.norm(a+b for a,b in zip(x,y))
    def neg(self, x): return self.norm(-a for a in x)
    def sub(self, x, y): return self.add(x,self.neg(y))
    def mul(self, k, x): return self.norm(k*a for a in x)
    def elements(self): return product(*(range(m) for m in self.mods))


def check(g, P, S, n, x, y):
    assert len(P) == n and len(set(P)) == n
    assert P[0] == x and P[-1] == y
    assert all(g.add(u,v) in S for u,v in zip(P,P[1:]))


def base(g, a, m):
    return [g.z] + [g.mul(t,a) for j in range(1,(m+1)//2) for t in (j,-j)]


def detour(g, P, b, d, cut, colors=None):
    """Replace one edge by a path covering the d-1 other cosets.
    If colors is None, use the same sum as the cut at every pair.
    Otherwise P must be the two-color cyclic base; every color used
    is one of its two complete matchings in the doubled cycle.
    """
    assert d >= 3 and d % 2 == 1 and len(P) % 2 == 1
    u,v = P[cut:cut+2]
    c = g.add(u,v)
    same = colors is None
    if same:
        colors = [c]*((d-1)//2)
    assert len(colors) == (d-1)//2
    # Sheet 0=plus, 1=minus. This is a cycle, including the two
    # endpoint loops as real edges between distinct sheets.
    C = [(x,i%2) for i,x in enumerate(P)]
    C += [(P[i],1-i%2) for i in range(len(P)-1,-1,-1)]
    assert len(set(C)) == len(C)
    arms = [[u],[v]]
    for j,k in enumerate(colors,1):
        entries = [g.sub(b,A[-1]) for A in arms]
        if same:
            t = g.sub(entries[0],u)
            if g.add(v,t) != entries[1]:
                t = g.sub(entries[0],v)
                assert g.add(u,t) == entries[1]
        else:
            t = g.mul(j,b)
        V = [g.add(x,t) if s==0 else g.sub(x,t) for x,s in C]
        assert len(set(V)) == len(V)
        adj = defaultdict(list); removed=0
        for i in range(len(C)):
            l=(i+1)%len(C); x,y=V[i],V[l]
            plus=x if C[i][1]==0 else y
            if plus in entries and g.add(x,y)==k:
                removed+=1
            else:
                adj[x].append(y);adj[y].append(x)
        assert removed==2
        seen=set()
        for A,start in zip(arms,entries):
            prev=None;cur=start
            while True:
                assert cur not in seen
                seen.add(cur);A.append(cur)
                nxt=[w for w in adj[cur] if w!=prev]
                if not nxt:break
                assert len(nxt)==1
                prev,cur=cur,nxt[0]
        assert len(seen)==2*len(P)
    assert g.add(arms[0][-1],arms[1][-1])==b
    Q=P[:cut]+arms[0]+arms[1][::-1]+P[cut+2:]
    assert len(Q)==d*len(P) and len(set(Q))==len(Q)
    return Q


def split_checks():
    cases=0
    for mods in [(3,3),(3,5),(5,3),(3,5,7),(9,3,5),(3,3,3,3),(5,5,5),(3,7,9)]:
        g=Group(mods);bs=[tuple(int(i==j) for i in range(len(mods))) for j in range(len(mods))]
        for a_index in range(len(mods)):
            a=bs[a_index];m=mods[a_index];P=base(g,a,m);S={g.z,a};y=P[-1]
            for i,b in enumerate(bs):
                if i==a_index:continue
                cut=next(j for j,(u,v) in enumerate(zip(P,P[1:])) if g.add(u,v)==g.z)
                P=detour(g,P,b,mods[i],cut);m*=mods[i];S.add(b)
                check(g,P,S,m,g.z,y)
                assert any(g.add(u,v)==g.z for u,v in zip(P,P[1:]))
                cases+=1
            assert set(P)==set(g.elements())
    return cases


def homocyclic_checks():
    rng=Random(20261203);cases=0
    for p,q,r in [(3,3,2),(3,3,3),(3,3,4),(5,5,3),(7,7,2),(3,9,2),(3,9,3),(5,25,2),(3,27,2)]:
        g=Group([q]*r)
        for _ in range(24):
            # Select independent mod-p differences, with arbitrary lifts.
            basis=[]; span={(0,)*r}
            while len(basis)<r:
                b=tuple(rng.randrange(q) for _ in range(r));bp=tuple(x%p for x in b)
                if bp in span:continue
                basis.append(b)
                span={tuple((x[i]+k*bp[i])%p for i in range(r)) for x in span for k in range(p)}
            a=basis[0];P=base(g,a,q);y=P[-1];S={g.z,a};m=q
            for b in basis[1:]:
                cut=rng.randrange(len(P)-1)
                P=detour(g,P,b,q,cut);m*=q;S.add(b)
                check(g,P,S,m,g.z,y);cases+=1
            assert set(P)==set(g.elements())
    return cases


def triple_checks():
    cases=0; nonsplit=0; strict=0
    for m in range(3,24,2):
        for d in range(3,24,2):
            for h in range(m):
                good=[k for k in range(d+1) if k%m==h]
                if not good:continue
                g=Group((m,d),h);a=(1,0);b=(0,1);P=base(g,a,m);S={g.z,a,b};y=P[-1]
                for k in good:
                    delta=k%2;ones=(k-delta)//2
                    cut=next(j for j,(u,v) in enumerate(zip(P,P[1:])) if g.add(u,v)==g.mul(delta,a))
                    cols=[a]*ones+[g.z]*((d-1)//2-ones)
                    Q=detour(g,P,b,d,cut,cols)
                    check(g,Q,S,m*d,g.z,y)
                    assert set(Q)==set(g.elements())
                    cases+=1;nonsplit+=bool(h);strict+= h not in (0,d%m)
    return cases,nonsplit,strict

if __name__=='__main__':
    print('split extension path checks:',split_checks())
    print('homocyclic extension path checks:',homocyclic_checks())
    print('triple path checks (all, nonzero carry, beyond constant-color condition):',triple_checks())
    print('PASS')
