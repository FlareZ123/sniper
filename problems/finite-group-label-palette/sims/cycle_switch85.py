#!/usr/bin/env python3
"""Exact local diagnostics for cycle-switch affine cubes (Agent85). Stdlib only."""
from itertools import product
import random


def comps(n, es):
    g=[[] for _ in range(n)]
    for i,(u,v) in enumerate(es):
        g[u].append((v,i)); g[v].append((u,i))
    c=[-1]*n; parent=[None]*n; order=[]; roots=[]
    for r in range(n):
        if c[r]>=0: continue
        j=len(roots); roots.append(r); c[r]=j; queue=[r]
        for u in queue:
            order.append(u)
            for v,i in g[u]:
                if c[v]<0:
                    c[v]=j; parent[v]=(u,i); queue.append(v)
    return c,parent,order,roots


def parity_fill(n, es, p):
    _,parent,order,roots=comps(n,es); p=list(p); red=0
    for u in reversed(order):
        if parent[u] is None: continue
        v,i=parent[u]
        if p[u]: red ^= 1<<i; p[v]^=1
    if any(p[r] for r in roots): return None
    return red


def degrees(n, es, mask=None):
    d=[0]*n
    for i,(u,v) in enumerate(es):
        if mask is None or mask>>i&1: d[u]+=1; d[v]+=1
    return d


def rank(xs):
    piv={}
    for x in xs:
        while x:
            j=x.bit_length()-1
            if j in piv: x^=piv[j]
            else: piv[j]=x; break
    return len(piv)


def pack(n, es, cycles):
    ed={tuple(sorted(e)):i for i,e in enumerate(es)}
    ci=[[ed[tuple(sorted((v,vs[(j+1)%len(vs)])))] for j,v in enumerate(vs)] for vs in cycles]
    used=[i for a in ci for i in a]; assert len(used)==len(set(used))
    ri=[i for i in range(len(es)) if i not in set(used)]
    rc=comps(n,[es[i] for i in ri])[0]
    return ci,ri,rc


def slopes(x, ci):
    return tuple(tuple(1^((x>>a[j-1])&1)^((x>>a[j])&1) for j in range(len(a))) for a in ci)


def q(n, es, F, x):
    d=degrees(n,es); r=degrees(n,es,x)
    h=[((a+2*b)//4)&1 for a,b in zip(d,r)]
    return sum((h[u]^h[v])<<i for i,(u,v) in enumerate(F))


def signature(F, cycles, ts):
    vs={}
    for i,(a,b) in enumerate(F):
        vs[a]=vs.get(a,0)^(1<<i); vs[b]=vs.get(b,0)^(1<<i)
    out=[]
    for cyc,t in zip(cycles,ts):
        s=0
        for v,b in zip(cyc,t):
            if b: s^=vs.get(v,0)
        out.append(s)
    return out


def compatible(p, cycles, ts, rc):
    if any((sum(t)^len(t))&1 for t in ts): return False
    sums=[0]*(max(rc)+1)
    for v,b in enumerate(p): sums[rc[v]]^=b
    for cyc,t in zip(cycles,ts):
        for v,b in zip(cyc,t): sums[rc[v]]^=1^b
    return not any(sums)


def realize(n,es,cycles,ci,ri,p,ts):
    x=0
    for a,t in zip(ci,ts):
        b=0
        for i,s in zip(a,t):
            b^=1^s
            if b: x^=1<<i
        assert b==0
    dp=degrees(n,es,x)
    y=parity_fill(n,[es[i] for i in ri],[a^(b&1) for a,b in zip(p,dp)])
    if y is None: return None
    for j,i in enumerate(ri):
        if y>>j&1: x^=1<<i
    return x


def all_transversal_rank(rows):
    return max(rank(xs) for xs in product(*[list(a)+[0] for a in rows]))


def check_small(rng):
    states=assignments=cubes=bundles=0
    for _ in range(120):
        n=rng.randrange(5,8); all_es=[(u,v) for u in range(n) for v in range(u+1,n)]
        cycles=[]; used=set()
        for j in range(rng.randrange(1,4)):
            for trial in range(50):
                vs=rng.sample(range(n),rng.choice([3,3,4])); ee={tuple(sorted((v,vs[(i+1)%len(vs)]))) for i,v in enumerate(vs)}
                if not used&ee and len(used)+len(ee)<=9:
                    cycles.append(vs); used|=ee; break
        extra=[e for e in all_es if e not in used]; rng.shuffle(extra)
        es=sorted(used|set(extra[:rng.randrange(0,min(4,len(extra))+1)])); ci,ri,rc=pack(n,es,cycles)
        p=[a&1 for a in degrees(n,es,rng.randrange(1<<len(es)))]; F=rng.sample(es,min(4,len(es)))
        actual=set()
        for x in range(1<<len(es)):
            if [a&1 for a in degrees(n,es,x)]==p:
                actual.add(slopes(x,ci)); assignments+=1
        valid=set(); grouped={}
        for flat in product(range(2),repeat=sum(map(len,cycles))):
            off=0; ts=[]
            for a in ci: ts.append(tuple(flat[off:off+len(a)])); off+=len(a)
            ts=tuple(ts); states+=1
            if not compatible(p,cycles,ts,rc): continue
            valid.add(ts); x=realize(n,es,cycles,ci,ri,p,ts)
            assert x is not None and slopes(x,ci)==ts and [a&1 for a in degrees(n,es,x)]==p
            sig=signature(F,cycles,ts); q0=q(n,es,F,x)
            for mask in range(1<<len(ci)):
                y=x; expected=q0
                for i,a in enumerate(ci):
                    if mask>>i&1:
                        y^=sum(1<<e for e in a); expected^=sig[i]
                assert q(n,es,F,y)==expected; cubes+=1
            # Aggregate the incidence bundles of each cycle and residual component.
            key=tuple(tuple(sum(b for v,b in zip(c,t) if rc[v]==j)&1 for j in sorted({rc[v] for v in c})) for c,t in zip(cycles,ts))
            grouped.setdefault(key,[]).append((ts,sig))
        assert valid==actual
        for _,xs in grouped.items():
            # Check independence of local signature options conditional on bundle parities.
            opts=[{s[i] for _,s in xs} for i in range(len(ci))]
            assert {tuple(s) for _,s in xs}==set(product(*opts))
            ts0,s0=xs[0]; reduced=[]
            for i,c in enumerate(cycles):
                a={s0[i]}
                for j,v in enumerate(c):
                    for l,w in enumerate(c):
                        if j>=l or rc[v]!=rc[w]: continue
                        tt=list(ts0); t=list(tt[i]); t[j]^=1; t[l]^=1; tt[i]=tuple(t)
                        a.add(signature(F,cycles,tt)[i])
                assert a<=opts[i]; reduced.append(a)
            assert all_transversal_rank(opts)==all_transversal_rank(reduced); bundles+=1
    return states,assignments,cubes,bundles


def strict_family(k,t):
    assert k>=7 and k%4==3 and 4<=t<=k-3 and t%2==0
    v=0; u=list(range(1,k+1)); w=list(range(k+1,2*k+1)); z,x,y,r,s=range(2*k+1,2*k+6); n=2*k+6
    cycles=[[v,a,b] for a,b in zip(u,w)]; es=[]
    for a,b in zip(u,w): es += [(v,a),(a,b),(b,v)]
    es += [(z,x),(x,w[0]),(z,y),(y,w[1])] + [(z,b) for b in w[2:]] + [(v,x),(v,y)]
    es += [(a,b) for a in u[:t] for b in [r,s]]
    es += [(a,b) for a in w[:2] for b in w[2:6]]
    assert len({tuple(sorted(e)) for e in es})==len(es)==4*k+4+2*t+8
    d=degrees(n,es); c=[0]*n
    for a in u+[x,y]+w[2:]: c[a]=1
    assert sum(c)%2==0 and sum(a//2 for a in d)%2==1
    H=[(a,b) for a,b in es if (d[a]^d[b])&1==0]; hc=comps(n,H)[0]
    assert len(set(hc))==2 and all(c[a]!=c[b] for a,b in H)
    assert all(hc.count(i)%2==0 for i in set(hc))
    assert d[v]==2*k+2 and all(d[a]==2 for a in u[t:])
    # Both H-components contain K_{3,4}.
    hed={tuple(sorted(e)) for e in H}
    assert all(tuple(sorted((a,b))) in hed for a in [v,r,s] for b in u[:4])
    assert all(tuple(sorted((a,b))) in hed for a in [z]+w[:2] for b in w[2:6])
    p=[(b-a//2)&1 for a,b in zip(d,c)]; p[v]^=1
    assert sum(p)%2==0
    ci,ri,rc=pack(n,es,cycles); ts=tuple((0,1,0) for _ in cycles)
    assert compatible(p,cycles,ts,rc)
    base=realize(n,es,cycles,ci,ri,p,ts); assert base is not None
    F=[(v,a) for a in u]; assert signature(F,cycles,ts)==[1<<i for i in range(k)]
    # Every target can be met by an affine independent toggle; check target all one literally.
    err=q(n,es,F,base)^((1<<k)-1); red=base
    for i,a in enumerate(ci):
        if err>>i&1: red^=sum(1<<e for e in a)
    rd=degrees(n,es,red); assert [a&1 for a in rd]==p
    weight=[(a+2*b)%8 for a,b in zip(d,rd)]
    assert all(weight[a]!=weight[b] for a,b in es)
    return n,len(es),red.bit_count(),k-t


if __name__=='__main__':
    rng=random.Random(851208); small=check_small(rng)
    families=[strict_family(k,t) for k in [7,11,15,23,39,71,127] for t in sorted({4,k-3})]
    print('PASS small(states,assignments,cubes,bundles)=',small,'families=',families,'literal_edges=',sum(a[1] for a in families))
