#!/usr/bin/env python3
"""Bare-run contractions in mixed Wormald lifts; exact local regression checks."""
from collections import Counter
from fractions import Fraction
from random import Random
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path

p = Path(__file__).with_name('k23-lift-agent7.py')
if not p.exists():
    p = Path(__file__).with_name('k23_lift_agent7.py')
spec = spec_from_file_location('k23', p)
base = module_from_spec(spec)
spec.loader.exec_module(base)


def components(n, edges, colors):
    end, adj = base.incidences(n, edges)
    comps, ep = [[], []], {}
    for c in (0, 1):
        adjc = [[h for h in a if colors[h//2] == c] for a in adj]
        assert all(len(a) in (1, 2) for a in adjc)
        used = set()
        for start in sorted(range(n), key=lambda v: len(adjc[v])):
            v, hs, vs = start, [], [start]
            while True:
                h = next((h for h in adjc[v] if h//2 not in used), None)
                if h is None:
                    break
                used.add(h//2); hs.append(h)
                v = end[h^1]; vs.append(v)
            if not hs:
                continue
            cyc = (vs[0] == vs[-1])
            idx = len(comps[c]); comps[c].append((cyc, hs, vs))
            if not cyc:
                assert start not in ep and v not in ep
                ep[start] = ((c, idx), 0); ep[v] = ((c, idx), 1)
    assert len(ep) == n
    return comps, ep


def oriented(comps, bits):
    for c in (0, 1):
        for idx,(cyc,hs,vs) in enumerate(comps[c]):
            if not cyc and bits[c,idx]:
                hs = [h^1 for h in reversed(hs)]; vs = vs[::-1]
            yield c,cyc,hs,vs


def candidates(comps, bits):
    orient = list(oriented(comps, bits))
    T = {vs[0] for c,cyc,hs,vs in orient if not cyc}
    high = {}; A = [[], []]; B = []
    for c,cyc,hs,vs in orient:
        seq = vs[:-1] if cyc else vs[1:-1]
        for i,v in enumerate(seq):
            high[v] = hs[i if cyc else i+1]
        if not cyc and seq and seq[0] not in T:
            B.append(seq[0])
        for i,v in enumerate(seq):
            if v in T or (not cyc and i == 0) or seq[i-1] not in T:
                continue
            run = [v]
            if (cyc or i+1 < len(seq)) and seq[(i+1)%len(seq)] not in T:
                run.append(seq[(i+1)%len(seq)])
            A[c].append(run)
    a = min(map(len,A)); D = [sum(len(x)==2 for x in arr) for arr in A]
    chosen = set(B)
    for arr in A:
        for run in sorted(arr, key=len, reverse=True)[:a]:
            assert not (chosen & set(run)); chosen.update(run)
    k = len(B)+2*a+sum(min(d,a) for d in D)
    assert len(chosen)==k and not chosen&T
    return k, T, high, chosen, tuple(map(len,A)), tuple(D), len(B), a


def lift(n, edges, colors, choice):
    k,T,high,bare,_,_,_,_ = choice
    end,adj = base.incidences(n,edges)
    offsets=[]; N=0
    for v in range(n):
        offsets.append(N); N += 1 if v in bare else 3 if v in T else 5
    assert N==4*n-4*k
    port = {h:offsets[v]+(0 if v in bare else i) for v,a in enumerate(adj) for i,h in enumerate(a)}
    out = [(port[2*e],port[2*e+1],c) for e,c in enumerate(colors)]
    for v,a in enumerate(adj):
        if v in bare:
            continue
        h=high[v]; c=colors[h//2]
        l=next(j for j in a if j!=h and colors[j//2]==c)
        m=next(j for j in a if colors[j//2]!=c)
        p,q,r=port[h],port[l],port[m]
        if v in T:
            out += [(p,r,c),(p,q,1-c),(q,r,1-c)]
        else:
            x,y=offsets[v]+3,offsets[v]+4
            out += [(p,x,c),(x,r,c),(r,y,c),(x,q,1-c),(q,y,1-c),(y,p,1-c)]
    return N,out


def verify(n, edges, colors, choice):
    N,out=lift(n,edges,colors,choice)
    assert N%4==0 and len(out)==3*N//2
    assert all(u!=v for u,v,c in out)
    assert len({tuple(sorted((u,v))) for u,v,c in out})==len(out)
    assert Counter(v for u,v,c in out for v in (u,v))=={v:3 for v in range(N)}
    hists=[]
    for c in (0,1):
        adj=[[] for _ in range(N)]
        for u,v,col in out:
            if col==c:
                adj[u].append(v); adj[v].append(u)
        assert all(len(a) in (1,2) for a in adj)
        seen=set(); hist=Counter()
        for v in range(N):
            if v in seen: continue
            comp=[v]; seen.add(v)
            for u in comp:
                for w in adj[u]:
                    if w not in seen:
                        seen.add(w); comp.append(w)
            e=sum(len(adj[u]) for u in comp)//2
            assert e==len(comp)-1 and 1<=e<=4
            hist[e]+=1
        hists.append(hist)
    assert hists[0]==hists[1], hists
    return hists[0]


def simple_cubic(n,rng):
    while True:
        hs=[v for v in range(n) for _ in range(3)]
        rng.shuffle(hs); edges=list(zip(hs[::2],hs[1::2]))
        if all(u!=v for u,v in edges) and len({tuple(sorted(e)) for e in edges})==len(edges):
            return edges


def exact_small(comps):
    from itertools import product
    vars=[(c,i) for c in (0,1) for i,(cyc,_,_) in enumerate(comps[c]) if not cyc]
    for vals in product((0,1), repeat=len(vars)):
        yield dict(zip(vars,vals))


def main():
    rng=Random(20261130); count=0; best_ratio=[]
    for n in (4,8,12,16,20,40,80,160,320,640):
        ks=[]; ds=0; bs=0
        for i in range(20):
            edges=simple_cubic(n,rng); colors=base.balanced(n,edges)
            comps,ep=components(n,edges,colors)
            vars=[(c,i) for c in (0,1) for i,(cyc,_,_) in enumerate(comps[c]) if not cyc]
            choices=exact_small(comps) if n<=12 else ({v:rng.randrange(2) for v in vars} for _ in range(50))
            best=0
            for bits in choices:
                ch=candidates(comps,bits); verify(n,edges,colors,ch); count+=1
                best=max(best,ch[0]); ds+=sum(ch[5]); bs+=ch[6]
            ks.append(best)
        best_ratio.append((n,min(ks),round(sum(ks)/20,2),max(ks)))
        print(n, 'bare vertices best-of-orientations min/mean/max',best_ratio[-1][1:], 'double runs',ds,'neutral runs',bs)
    print('PASS:',count,'exact contracted lifts')

if __name__=='__main__':
    main()
