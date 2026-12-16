#!/usr/bin/env python3
"""Literal tests of endpoint-rank bands and simultaneous protected exchanges."""
from collections import defaultdict
from itertools import combinations, product, permutations
from random import Random
from simultaneous_renewal51 import (get_marks, exchange, parking, stirling, types_of)


def rank_bands(types,d,w):
    ranks=[{} for _ in range(d+1)];sizes=[0]*(d+1)
    for k,(l,r) in enumerate(types,1):
        for j in {l,r}:
            ranks[j][k]=sizes[j]//w;sizes[j]+=1
    return ranks,sizes


def bad_pure(word,types,ranks):
    stack=[];seen=set();bad=set();H=0
    for k in word:
        if k not in seen:
            seen.add(k);l,r=types[k-1]
            if l==r:
                j=l;anc=[]
                for a in stack:
                    assert a<k
                    x,y=types[a-1]
                    assert x<=j<=y
                    if a in ranks[j]:
                        if ranks[j][a]==ranks[j][k]:anc.append(a)
                    else:
                        # A crossing ancestor strictly spanning j is below EVERY
                        # pure label of color j, even after any such relabeling.
                        assert x<j<y
                        assert all(a<b for b,ty in enumerate(types,1) if ty==(j,j))
                if anc:
                    H+=1;bad.add(k)
                    bad.update(a for a in anc if types[a-1]==(j,j))
            stack.append(k)
        else:assert stack.pop()==k
    assert not stack and len(bad)<=2*H
    return bad,H


def groups_rank(word,types,marks,w,d):
    ranks,sizes=rank_bands(types,d,w);bad,H=bad_pure(word,types,ranks)
    G=defaultdict(list);discard=0
    for j,a,t,pat in marks:
        labels=[a+i+1 for i in pat];bs={ranks[j][k] for k in labels}
        if len(bs)>1 or any(k in bad for k in labels):discard+=1;continue
        G[j,next(iter(bs)),t-a+1,pat].append(a)
    assert discard<=sum((s-1)//w for s in sizes if s)+len(bad)
    return [(g,starts) for g,starts in G.items() if len(starts)>1],bad,ranks


def check_gaps(word,cuts,types,ranks,w):
    colors=[sum(t>=cut for cut in cuts) for t in range(len(word))]
    checks=badgaps=0
    for k,(l,r) in enumerate(types,1):
        if l!=r:continue
        j=l;small=[(a,c) for a,c in zip(word,colors) if a<k]
        start=sum(c<j for a,c in small);end=sum(c<=j for a,c in small)
        pos=defaultdict(list)
        for i,(a,c) in enumerate(small):pos[a].append(i)
        same=[a for a in ranks[j] if a<k and ranks[j][a]==ranks[j][k]]
        count=sum(any(pos[a][0]<p<=pos[a][1] for a in same)
                  for p in range(start,end+1))
        assert count<=2*w+2
        badgaps+=count;checks+=1
    return checks,badgaps


def check(word,cuts,Hs,w,rng,exhaustive=False,gaps=False):
    d=len(cuts);types=types_of(word,cuts);marks=get_marks(types,d,Hs)
    G,bad,ranks=groups_rank(word,types,marks,w,d)
    gc,bc=check_gaps(word,cuts,types,ranks,w) if gaps else (0,0)
    if not G:return len(marks),0,0,0,gc,bc
    disp=parking(word);out=set();trials=0
    if exhaustive:options=product(*(permutations(starts) for _,starts in G))
    else:options=(tuple(rng.sample(starts,len(starts)) for _,starts in G) for _ in range(5))
    for opt in options:
        v=exchange(word,G,opt)
        assert types_of(v,cuts)==types
        assert get_marks(types,d,Hs)==marks
        assert bad_pure(v,types,ranks)[0]==bad
        assert parking(v)==disp
        if exhaustive:assert v not in out
        out.add(v);trials+=1
    return len(marks),len(G),len({g[0][0] for g in G}),trials,gc,bc


def main():
    rng=Random(20261210);cases=marked=nontrivial=multicut=swaps=gapchecks=badgaps=0
    for n in range(2,6):
        for w in stirling(n):
            for d in range(1,min(n-1,3)+1):
                for cuts in combinations(range(2,2*n,2),d):
                    for width in (2,3,n):
                        m,g,k,t,gc,bc=check(w,cuts,[5]*d,width,rng,True,True)
                        cases+=1;marked+=m;nontrivial+=g>0;multicut+=k>1;swaps+=t;gapchecks+=gc;badgaps+=bc
    for i in range(5000):
        n=rng.randrange(8,81);d=rng.randrange(1,min(n,7));w=[]
        if rng.randrange(3)==0:
            labels=rng.sample(range(1,n+1),n);w=[k for j in labels for k in (j,j)]
        else:
            for k in range(1,n+1):
                p=rng.randrange(len(w)+1);w[p:p]=[k,k]
        cuts=sorted(rng.sample(range(2,2*n,2),d));width=rng.randrange(2,n+1)
        Hs=[1+2*rng.randrange(1,6) for _ in range(d)]
        m,g,k,t,gc,bc=check(tuple(w),cuts,Hs,width,rng,False,i<1500)
        marked+=m;nontrivial+=g>0;multicut+=k>1;swaps+=t;gapchecks+=gc;badgaps+=bc
    print(f'PASS exhaustive_word_cut_width={cases} random_words=5000 marks={marked} nontrivial_cases={nontrivial} multicuts={multicut} orbit_checks={swaps} insertion_gap_checks={gapchecks} bad_gaps={badgaps}')

if __name__=='__main__':main()
