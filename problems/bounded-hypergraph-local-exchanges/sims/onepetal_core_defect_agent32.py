#!/usr/bin/env python3
"""Finite diagnostics for core-coverage exchange and neutral-stability theorem."""
import itertools
import random

def system(rng):
    n = rng.randint(2, 7)
    sizes = [rng.randint(1, 3) for _ in range(n)]
    cores, off = [], 0
    for k in sizes:
        cores.append(sum(1 << (off+j) for j in range(k)))
        off += k
    external = rng.randint(0, 3)
    all_vertices = list(range(off + external))
    opts = {}
    for i, core in enumerate(cores):
        if rng.random() < .25:
            opts.setdefault(core, i)
        candidates = [p for p in all_vertices if not (core & 1 << p)]
        for p in rng.sample(candidates, rng.randint(0, min(4,len(candidates)))):
            opts.setdefault(core | 1 << p, i)
    edges = list(opts)
    return cores, edges, [opts[e] for e in edges]

def all_matchings(edges):
    def walk(i, occ, chosen):
        if i == len(edges):
            yield occ, chosen
            return
        yield from walk(i+1, occ, chosen)
        if not occ & edges[i]:
            yield from walk(i+1, occ|edges[i], chosen+(i,))
    return walk(0,0,())

def hitset(cores, occ):
    return sum(1<<i for i,c in enumerate(cores) if c&occ)

def swaps(cores, edges, roots, occ, chosen):
    chosen_set = set(chosen)
    oldhit = hitset(cores,occ)
    for i in chosen:
        rem = occ ^ edges[i]
        cand = [j for j,e in enumerate(edges) if j not in chosen_set and not rem&e]
        for j,k in itertools.combinations(cand,2):
            if edges[j]&edges[k]: continue
            newocc = rem|edges[j]|edges[k]
            newhit = hitset(cores,newocc)
            delta = newhit.bit_count()-oldhit.bit_count()
            assert delta >= 0
            if delta == 0:
                assert newhit == oldhit
                assert occ & ~newocc == 0
                r = roots[i]
                petal = edges[i]&~cores[r]
                targets = [t for t,c in enumerate(cores) if c&petal]
                assert len(targets)==1
                t=targets[0]
                assert not rem&cores[t]
                assert {roots[j],roots[k]} == {r,t}
            yield delta, newocc, tuple(sorted((chosen_set-{i})|{j,k}))

def run(seed=321212, trials=10000):
    rng=random.Random(seed)
    counters=dict(systems=0,maximal=0,positive=0,neutral=0,neutral_preserves=0,
                  core_optimal_starts=0,neutral_steps=0)
    for _ in range(trials):
        cores,edges,roots=system(rng)
        counters['systems']+=1
        data={}
        maxhit=-1
        best=None
        for occ,chosen in all_matchings(edges):
            if any(not occ&e for e in edges): continue
            counters['maximal']+=1
            h=hitset(cores,occ).bit_count()
            if h>maxhit: maxhit,best=h,chosen
            ss=list(swaps(cores,edges,roots,occ,chosen))
            data[chosen]=(occ,ss)
            counters['positive']+=sum(d>0 for d,_,_ in ss)
            counters['neutral']+=sum(d==0 for d,_,_ in ss)
        for chosen,(occ,ss) in data.items():
            if any(d>0 for d,_,_ in ss): continue
            for d,oo,cc in ss:
                assert d==0 and cc in data and data[cc][0]==oo
                assert all(x==0 for x,_,_ in data[cc][1])
                counters['neutral_preserves']+=1
        counters['core_optimal_starts']+=1
        while data[best][1]:
            d,_,best=data[best][1][0]
            assert d==0
            counters['neutral_steps']+=1
        assert not data[best][1]
    print('PASS',seed,counters)

if __name__=='__main__': run()
