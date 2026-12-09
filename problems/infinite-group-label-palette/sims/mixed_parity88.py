#!/usr/bin/env python3
"""Literal random regression of the mixed-parity path-expansion construction.
The theorem is analytic; this is not a completeness or novelty certificate."""
from collections import defaultdict, deque
from math import gcd
from random import Random
import argparse


def primitive(p, q):
    return gcd(gcd(abs(p[0] - q[0]), abs(p[1] - q[1])), abs(p[2] - q[2])) == 1


def unit(c):
    return tuple(int(i == c) for i in range(3))


def two(a, b):
    return tuple(int(i == a) + int(i == b) for i in range(3))


def cycle_profile(m, a, b, c):
    p = [0]*3
    p[m], p[(m+1)%3], p[(m+2)%3] = a, b, c
    return tuple(p)


def third(a, b):
    assert a != b
    return 3-a-b


def path_sequence(length, a, p, b=None, q=None):
    """Fixed first/last colors (last free for a private pendant path)."""
    if length == 1:
        assert b is None and primitive(p, unit(a))
        return [a]
    if length == 2 and b is not None:
        assert primitive(p, two(a,b)) and primitive(q,two(a,b))
        return [a,b]
    def walk(w):
        if len(w) == length:
            if b is None or primitive(q, two(w[-2], w[-1])):
                return w
            return None
        colors = (b,) if b is not None and len(w)==length-1 else range(3)
        for c in colors:
            if len(w)>=2 and c==w[-2]:
                continue
            if len(w)==1 and not primitive(p,two(w[0],c)):
                continue
            ans=walk(w+[c])
            if ans is not None:
                return ans
        return None
    ans=walk([a])
    assert ans is not None,(length,a,p,b,q)
    return ans


def construct(mark, odd, direct, paths, arms, t):
    n=len(mark)
    assert t>=1 and t & (t-1)==0
    r=[0]*n
    for u,v in direct:
        r[u]+=1; r[v]+=1
    for u,v,l in paths:
        r[u]+=1; r[v]+=1
        assert l>=2
    d=[r[v]+len(arms[v]) for v in range(n)]
    assert all(d[v]%2==odd[v] for v in range(n))
    # Odd-odd direct selection: one distinct edge per nonroot; a cyclic
    # component's root uses a non-tree edge incident to it.
    adj=defaultdict(list)
    for i,(u,v) in enumerate(direct):
        if odd[u] and odd[v]:
            adj[u].append((v,i)); adj[v].append((u,i))
    selected={}; roots=set(); seen=set()
    for s in range(n):
        if not odd[s] or s in seen: continue
        par={s:None}; queue=deque([s]); tree=set(); comp_edges=set()
        while queue:
            u=queue.popleft()
            for v,i in adj[u]:
                comp_edges.add(i)
                if v not in par:
                    par[v]=u; tree.add(i); queue.append(v)
        seen.update(par)
        extras=comp_edges-tree
        root=direct[min(extras)][0] if extras else s
        if extras: selected[min(extras)]=root
        else: roots.add(root)
        # Reroot the same spanning tree.
        queue=deque([root]); done={root}
        while queue:
            u=queue.popleft()
            for v,i in adj[u]:
                if i in tree and v not in done:
                    assert i not in selected
                    selected[i]=v; done.add(v); queue.append(v)
        assert done==set(par)
    p=[]
    for v in range(n):
        m=mark[v]
        if odd[v]:
            z = (4 if d[v]%4==1 else -2) if v not in roots else (-2 if d[v]%4==1 else 4)
            p.append(cycle_profile(m,1,(d[v]-1+z)//2,(d[v]-1-z)//2))
            assert d[v]>=2*r[v]+5
        else:
            p.append(cycle_profile(m,d[v]-3*t-2,t+1,2*t+1))
        assert min(p[-1])>=0 and sum(p[-1])==d[v]
    # Actual edge list and incidence usage.
    edges=[]; used=[[0]*3 for _ in range(n)]; nv=n
    def add_edge(u,v,c):
        edges.append((u,v,c))
        if u<n: used[u][c]+=1
        if v<n: used[v][c]+=1
    def add_path(u,v,seq):
        nonlocal nv
        for i,c in enumerate(seq):
            w=v if i==len(seq)-1 and v is not None else nv
            if w==nv: nv+=1
            add_edge(u,w,c); u=w
    for i,(u,v) in enumerate(direct):
        a,b=mark[u],mark[v]; assert a!=b
        if odd[u] and odd[v]:
            c=mark[selected[i]] if i in selected else third(a,b)
        elif odd[u]: c=b
        elif odd[v]: c=a
        else: c=b  # tail u -> head v
        add_edge(u,v,c)
    for u,v,l in paths:
        a,b=mark[u],mark[v]; assert a!=b
        if odd[u] and odd[v]:
            c,e=(third(a,b),third(a,b)) if l!=3 else (b,a)
        elif odd[u]:
            c,e=(third(a,b) if l==3 else b),b
        elif odd[v]:
            c,e=a,(third(a,b) if l==3 else a)
        else:
            if l==2 and t==1:
                c=e=a if (a+1)%3==b else b
            else: c,e=a,b
        add_path(u,v,path_sequence(l,c,p[u],e,p[v]))
    for v in range(n):
        rem=[]
        for c in range(3):
            k=p[v][c]-used[v][c]
            assert k>=0,(v,p[v],used[v])
            rem.extend([c]*k)
        assert len(rem)==len(arms[v])
        for c,l in zip(rem,arms[v]): add_path(v,None,path_sequence(l,c,p[v]))
    counts=[[0]*3 for _ in range(nv)]
    for u,v,c in edges:
        counts[u][c]+=1; counts[v][c]+=1
    assert all(tuple(counts[v])==p[v] for v in range(n))
    assert len({tuple(sorted((u,v))) for u,v,c in edges})==len(edges)
    for u,v,c in edges:
        assert primitive(counts[u],counts[v]),(u,v,c,counts[u],counts[v])
    return len(edges)


def regression(seed, trials):
    rng=Random(seed); checked=0; by_t=defaultdict(int); all_lengths=set()
    for j in range(trials):
        n=rng.randrange(1,19); mark=[rng.randrange(3) for _ in range(n)]; odd=[rng.randrange(2) for _ in range(n)]
        direct=[]; paths=[]
        for u in range(n):
            for v in range(u+1,n):
                if mark[u]==mark[v] or rng.random()>=rng.random()*0.7:continue
                if rng.random()<0.45:direct.append((u,v))
                for _ in range(rng.randrange(4)):
                    paths.append((u,v,rng.randrange(2,11)))
        r=[0]*n; load=[[0,0] for _ in range(n)]
        for u,v in direct:
            r[u]+=1;r[v]+=1
            if not odd[u] and not odd[v]:load[u][(mark[v]-mark[u])%3-1]+=1
        for u,v,l in paths:
            r[u]+=1;r[v]+=1
        # For t=1, length-two even-even paths consume one small-3 port
        # at the cyclic successor.  Try this lower-reserve regime as well.
        loads1=[x[:] for x in load]
        for u,v,l in paths:
            if l==2 and not odd[u] and not odd[v]:
                w=v if (mark[u]+1)%3==mark[v] else u
                loads1[w][1]+=1
        if j%2==0 and all(a<=2 and b<=3 for a,b in loads1):
            t=1; load=loads1
        else:
            t=2
            while any(a>t+1 or b>2*t+1 for a,b in load): t*=2
        arms=[]
        for v in range(n):
            lower=2*r[v]+5 if odd[v] else r[v]-sum(load[v])+3*t+2
            d=max(r[v],lower)+rng.randrange(4)
            if d%2!=odd[v]:d+=1
            arms.append([rng.randrange(1,10) for _ in range(d-r[v])])
        checked+=construct(mark,odd,direct,paths,arms,t)
        by_t[t]+=1;all_lengths.update(l for _,_,l in paths)
    print(f'PASS seed={seed} trials={trials} literal edge checks={checked} t_hist={dict(sorted(by_t.items()))} shared_lengths={sorted(all_lengths)}')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=8809);ap.add_argument('--trials',type=int,default=2000)
    args=ap.parse_args();regression(args.seed,args.trials)
