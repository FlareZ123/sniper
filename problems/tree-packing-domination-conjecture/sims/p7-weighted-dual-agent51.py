#!/usr/bin/env python3
"""Deterministic regression for the radius-seven weighted hub theorem.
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
        hit = ball(g,x,2) & hubs
        if hit:
            a = ball(sub,x,7)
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
        cs=[sum(weights[h] for h in ball(g,x,2)&hubs) for x in xs]
        conflict=[]
        for x in xs:
            b=ball(g,x,7); conflict.append(sum(1<<j for j,y in enumerate(xs) if y in b))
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
        assert sum(weights[h] for h in ball(core,v,2)&hubs)<=sum(zc[u] for u in ball(sub,v,7)&corepoints)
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
    _,dep,order=root(core)
    pos={v:i for i,v in enumerate(order)}
    B1=[ball(core,v,1) for v in range(n)]
    assert all(sum(U[u] for u in B1[v])<=opt for v in range(n))
    eps=H**(-1/6); eta=H**(-1/4); theta=H**(-1/12)
    A={v for v in range(n) if U[v]>=eps*opt and a[v]<=eta*opt}
    P=set().union(*(ball(sub,v,1)&corepoints for v in A))
    Z=sum(zc[x] for x in P)
    assert Z<=opt and all(len(A&B1[v])<=1/eps+1e-8 for v in range(n))
    B3={v:ball(core,v,3)&A for v in A}
    late={v:sum(a[u] for u in B3[v] if pos[u]>pos[v]) for v in A}
    assert sum(late.values())<=4*opt/eps+1e-8
    bad={v for v in A if late[v]>theta*opt}
    deep={v for v in A if par[v] in A}
    late4={v:sum(a[u] for u in (ball(core,v,4)-ball(core,v,3))&A if dep[u]>=dep[v]) for v in deep}
    assert sum(late4.values())<=6*opt/eps**2+1e-8
    bad|={v for v in deep if late4[v]>theta*opt}
    e=(2+3/eps)*eta+2*theta
    good=A-bad
    for v in good:
        assert U[v]<=opt-Z+e*opt+1e-7
        if par[v] in good:
            assert U[v]+U[par[v]]<=opt-Z+e*opt+1e-7
    assert sum(U[v]*a[v] for v in good)<=Z*(opt-Z+e*opt)+1e-7*max(1,opt**2)
    assert S<=(sqrt(H)/2+24*H**(5/12))*opt+1e-7
    return opt


def balanced(k):
    g=[[]]; hubs=[]
    for i in range(k):
        u=add(g,0); v=add(g,u)
        for _ in range(k): hubs.append(add(g,v))
    assert len(hubs)==k*k and len(g)==1+2*k+k*k
    return g,hubs


def exact_gamma(g,d,p=7):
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
    rng=Random(51302027); count=0; brute_count=0
    for i in range(900):
        n=rng.randint(1,8) if i<150 else rng.randint(1,150)
        g=[[]]
        for v in range(1,n): add(g,rng.randrange(v))
        hubs=rng.sample(range(n),rng.randint(1,n)); w={h:rng.randrange(0,51) for h in hubs}
        lengths={h:[rng.randrange(2,5)] for h in hubs}
        exact_pack(g,w,lengths,brute=i<150); count+=1; brute_count+=i<150
    for k in range(1,31):
        g,h=balanced(k)
        assert exact_pack(g,dict.fromkeys(h,1),{x:[2] for x in h},brute=k==1)==2*k-1
    print(f'PASS: {count} random weighted primal-dual cases; {brute_count+1} brute optima; 30 exact sharp examples, H<=900.')

if __name__=='__main__': main()
