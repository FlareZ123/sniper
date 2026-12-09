#!/usr/bin/env python3
"""Exact finite-state census for bounded signed homogeneous Gamma/L orbits.
A state is (exponent sign, weak base sign, absolute expanded tuple).
Bounds are proved in homogeneous-orbit-classification-agent33.md.
"""
from itertools import combinations_with_replacement
from collections import Counter

SIGNS = ((1,1),(1,-1),(-1,1),(-1,-1))
EMPTY = (1,1,())

def advance(state, reverse):
    s,t,a=state
    if not any(a): return EMPTY
    out=tuple(j-(s<0) for j,m in enumerate(a,1) for _ in range(m))
    return (s*t,s,out[::-1] if reverse else out)

def domain(reverse):
    for n in range(1,11 if reverse else 10):
        for a in combinations_with_replacement(range(6 if reverse else 10),n):
            if reverse:
                p=sum(x>0 for x in a)
                if p>5 or n-p>5: continue
                a=a[::-1]
            elif sum(a)>9: continue
            for s,t in SIGNS:
                yield s,t,a

def census(reverse):
    states=set(domain(reverse))
    classification={}
    cycles=set()
    longest={}
    for start in sorted(states):
        if start in classification:continue
        seen={};path=[];cur=start
        while cur not in seen and cur in states and cur not in classification:
            seen[cur]=len(path);path.append(cur);cur=advance(cur,reverse)
        if cur in classification:
            kind,distance=classification[cur]
        elif cur in seen:
            cyc=tuple(path[seen[cur]:]); k=min(range(len(cyc)),key=lambda i:cyc[i]);cyc=cyc[k:]+cyc[:k]
            cycles.add(cyc)
            kind='fixed' if cyc==((1,1,(1,)),) else 'other_cycle'
            for st in cyc:classification[st]=(kind,0)
            path=path[:seen[cur]];distance=0
        else:
            kind='empty' if not any(cur[2]) else 'escape';distance=0
        for st in reversed(path):
            distance+=1;classification[st]=(kind,distance)
    assert len(classification)==len(states)
    assert cycles=={((1,1,(1,)),)}
    counts=Counter(kind for kind,d in classification.values())
    for kind in sorted(counts):
        d=max(d for k,d in classification.values() if k==kind)
        witness=min(st for st,(k,dd) in classification.items() if k==kind and dd==d)
        longest[kind]=(d,witness)
    return len(states),counts,cycles,longest

if __name__=='__main__':
    for reverse in [False,True]:
        n,counts,cycles,longest=census(reverse)
        print('Levine' if reverse else 'Golomb', 'states',n,'outcomes',dict(sorted(counts.items())))
        print('cycles',sorted(cycles));print('maximum transitions to outcome',longest)
