#!/usr/bin/env python3
"""Deterministic regression for the radius-five weighted hub theorem.
No dependencies beyond Python 3; exact integer primal/dual and brute optimum.
"""
from functools import lru_cache
from math import sqrt
from random import Random


def add(g, p):
    v = len(g); g.append([p]); g[p].append(v); return v


def root(g):
    parent = [-1]*len(g); depth = [0]*len(g); order = [0]
    for v in order:
        for u in g[v]:
            if u != parent[v]:
                parent[u] = v; depth[u] = depth[v]+1; order.append(u)
    return parent, depth, order


def ball(g, v, r):
    out = {v}; todo = [(v, -1, 0)]
    for x, p, d in todo:
        if d == r: continue
        for y in g[x]:
            if y != p: out.add(y); todo.append((y, x, d+1))
    return out


def decorate(core, hubs, lengths):
    g = [a[:] for a in core]; first = {}; owner = list(range(len(g)))
    for h in hubs:
        for n in lengths[h]:
            x = h
            for j in range(n):
                x = add(g,x); owner.append(h)
                if j == 0: first.setdefault(h,x)
    return g, owner, first


def subdivide(g, owner):
    s = [[] for _ in g]; midpoint = {}; own = owner[:]
    for x in range(len(g)):
        for y in g[x]:
            if x < y:
                m = len(s); s.append([x,y]); s[x].append(m); s[y].append(m)
                midpoint[x,y] = m
                own.append(owner[x] if owner[x] == owner[y] else -1)
    return s, midpoint, own


def exact_pack(core, weights, lengths, brute=False):
    hubs = set(weights); n = len(core)
    g, owner, first = decorate(core, hubs, lengths)
    sub, mids, own = subdivide(g, owner)
    _, depth, _ = root(sub)
    candidates = []
    for x in range(len(g)):
        hit = ball(g,x,1) & hubs
        if hit:
            a = ball(sub,x,5)
            c = sum(weights[h] for h in hit)
            t = min(a, key=depth.__getitem__)
            candidates.append((t,c,a,x))
    candidates.sort(key=lambda c:-depth[c[0]])
    z = [0]*len(sub); increments=[]
    for t,c,a,x in candidates:
        r = max(0,c-sum(z[u] for u in a)); z[t]+=r; increments.append(r)
    used=set(); opt=0; selected=[]
    for (t,c,a,x),r in zip(reversed(candidates),reversed(increments)):
        if r and not used & a:
            assert sum(z[u] for u in a)==c
            used |= a; opt+=c; selected.append(x)
    assert opt==sum(z)
    assert all(sum(z[u] for u in a)>=c for t,c,a,x in candidates)
    if brute:
        xs=[x for _,c,a,x in candidates if c]
        cs=[sum(weights[h] for h in ball(g,x,1)&hubs) for x in xs]
        conflict=[]
        for x in xs:
            b=ball(g,x,5); conflict.append(sum(1<<j for j,y in enumerate(xs) if y in b))
        @lru_cache(None)
        def mwis(mask):
            if not mask: return 0
            bit=mask&-mask; j=bit.bit_length()-1
            return max(mwis(mask^bit),cs[j]+mwis(mask&~conflict[j]))
        assert mwis((1<<len(xs))-1)==opt
    zc=[0]*len(sub); corepoints=set(range(n))
    corepoints.update(m for (x,y),m in mids.items() if y<n)
    for v,m in enumerate(z):
        if v in corepoints: zc[v]+=m
        else:
            assert own[v] in hubs; zc[own[v]]+=m
    assert sum(zc)==opt
    for h in hubs:
        assert weights[h]<=sum(zc[v] for v in ball(sub,h,3)&corepoints)
    for v in range(n):
        assert sum(weights[h] for h in ball(core,v,1)&hubs)<=sum(zc[u] for u in ball(sub,v,5)&corepoints)
    S=sum(weights.values()); H=len(hubs)
    if opt==0:
        assert S==0; return opt
    a=[sum(zc[x] for x in ball(sub,v,1)&corepoints) for v in range(n)]
    assert sum(a)<=2*opt
    par,_,_=root(core)
    U=[0]*n; ks=[0]*n
    for h in hubs:
        if h!=0:
            v=par[h]; U[v]+=min(weights[h],a[v]); ks[v]+=1
    assert sum(U)>=S-3*opt
    assert all(U[v]<=ks[v]*a[v] and U[v]<=opt for v in range(n))
    eps=H**(-.2); eta=H**(-.4); D=H**.3; theta=H**(-.1)
    A0={v for v in range(n) if U[v]>=eps*opt and a[v]<=eta*opt}
    A={v for v in A0 if sum(par[u]==v for u in core[v] if u in A0)<=D}
    doubles={m for (v,u),m in mids.items() if v in A and u in A}
    Z=sum(zc[m] for m in doubles)
    assert sum(a[v] for v in A)<=opt+Z
    deep={v for v in A if par[v] in A}; bad=set()
    elltotal=0
    for v in deep:
        children=set(u for u in core[v] if par[u]==v)
        upper=children | {u for c in children for u in core[c] if par[u]==c}
        ell=sum(zc[m] for (x,y),m in mids.items() if m in doubles and (x if par[y]==x else y) in upper)
        elltotal+=ell
        if ell>theta*opt: bad.add(v)
        else:
            assert sum(zc[m] for m in ball(sub,v,5)&doubles)<=(D+4)*eta*opt+theta*opt+1e-8
            assert U[v]<=opt-Z+((D+4)*eta+theta)*opt+1e-8
    assert elltotal<=2*Z
    A-=bad
    rhs=(1.25+2*eta/theta+2*((D+4)*eta+theta))*opt**2
    assert sum(U[v]*a[v] for v in A)<=rhs+1e-7*max(1,rhs)
    assert S<=(sqrt(5*H)/2+17*H**.4)*opt+1e-7
    return opt


def mixed(k):
    g=[[]]; hubs=[]
    for i in range(2*k):
        u=add(g,0)
        for _ in range(2*k): hubs.append(add(g,u))
        if i<k:
            v=add(g,u)
            for _ in range(k): hubs.append(add(g,v))
    assert len(hubs)==5*k*k and len(g)==1+3*k+5*k*k
    return g,hubs


def exact_gamma(g,d,p=5):
    """Independent rooted nearest-center / deepest-uncovered profile DP."""
    par,_,order=root(g); prof={}
    for v in reversed(order):
        f={(0,-1):1,(d+1,0):0}
        for u in g[v]:
            if par[u]!=v: continue
            out={}
            for (a,b),c in f.items():
                for (i,j),q in prof[u].items():
                    e=min(d+1,i+1); r=-1 if j<0 else j+1
                    if a+e<=p: continue
                    b1=-1 if b>=0 and b+e<=d else b
                    r1=-1 if r>=0 and r+a<=d else r
                    state=(min(a,e),max(b1,r1))
                    if state[1]>=d: continue
                    out[state]=min(out.get(state,10**18),c+q)
            f=out; del prof[u]
        prof[v]=f
    return min(c for (a,b),c in prof[0].items() if b==-1)


def main():
    rng=Random(51302026); random_count=0; brute_count=0
    for i in range(700):
        n=rng.randint(1,8) if i<120 else rng.randint(1,120)
        g=[[]]
        for v in range(1,n): add(g,rng.randrange(v))
        hubs=rng.sample(range(n),rng.randint(1,n)); w={h:rng.randrange(0,51) for h in hubs}
        lengths={h:[rng.randrange(1,4)] for h in hubs}
        exact_pack(g,w,lengths,brute=i<120); random_count+=1; brute_count+=i<120
    for k in range(1,16):
        g,h=mixed(k)
        assert exact_pack(g,dict.fromkeys(h,1),{x:[1] for x in h},brute=k==1)==2*k
    dp_count=0
    for k in range(1,5):
        core,h=mixed(k)
        for d in range(5,10):
            Q=d-1
            for s in range(1,5):
                g,_,_=decorate(core,h,{x:[Q]*s for x in h})
                for r in (0,Q-1):
                    gg=[a[:] for a in g]; x=0
                    for _ in range(r): x=add(gg,x)
                    gamma=exact_gamma(gg,d)
                    assert gamma==len(h)*s-2*k*s+1,(k,d,s,r,gamma)
                    dp_count+=1
    print(f'PASS: {random_count} random weighted primal-dual cases; {brute_count+1} brute optima; 15 exact mixed examples; {dp_count} exact domination profiles.')

if __name__=='__main__': main()
