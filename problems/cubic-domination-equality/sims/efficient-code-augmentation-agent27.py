#!/usr/bin/env python3
"""Diagnostic for bounded local augmentations of a triangle-free efficient code."""
import collections
import itertools
import math
import random

def model(words):
    w=[]; cyc=[]; prev=[]; nxt=[]
    for i,c in enumerate(words):
        base=len(w); m=len(c)
        w+=list(c); cyc += [i]*m
        prev += [base+(j-1)%m for j in range(m)]
        nxt += [base+(j+1)%m for j in range(m)]
    k=max(w)+1
    occ=[[] for _ in range(k)]
    for v,a in enumerate(w): occ[a].append(v)
    assert all(len(o)==3 for o in occ)
    def forward(v,t):
        for _ in range(t): v=nxt[v]
        return v
    def support(S):
        S=set(S); R=set(); cnt=collections.Counter(w[i] for i in S)
        for v in range(len(w)):
            q=(prev[v] in S)+(nxt[v] in S)
            if q>1+(v in S): return None
            if q==1+(v in S): R.add(w[v])
        if any(c>2-(a in R) for a,c in cnt.items()): return None
        return len(S)-len(R),set(cnt)|R
    def short(v,d):
        a=w[v]
        if d==3: return {forward(v,1),forward(v,2)}
        if len(words[cyc[v]])>=5: return {forward(v,t) for t in (1,2,3)}
        other=next(j for j in occ[a] if cyc[j]!=cyc[v])
        pair={forward(other,1),forward(other,2)}
        for j in (forward(v,1),forward(v,3)):
            S=pair|{j}; s=support(S)
            if s and s[0]>=1: return S
        raise AssertionError(("square",v,w,words))
    def move(a):
        for v in occ[a]:
            for d in (2,3):
                if forward(v,d)!=v and w[forward(v,d)]==a: return short(v,d)
        U=[]
        for v in occ[a][:2]:
            win=[forward(v,t) for t in range(4)]
            for i,j in itertools.combinations(range(4),2):
                if w[win[i]]==w[win[j]]:
                    assert j-i in (2,3)
                    return short(win[i],j-i)
            U+=win[1:3]
        assert len(set(U))==4
        return set(U)
    return w,occ,support,move

def random_words(k,rng):
    seq=[a for a in range(k) for _ in range(3)]
    for _ in range(200):
        rng.shuffle(seq)
        if all(seq[i]!=seq[(i+1)%len(seq)] for i in range(len(seq))):
            lengths=[]; m=len(seq)
            while m>=8 and rng.random()<0.8:
                a=rng.randint(4,min(m-4,10)); lengths.append(a); m-=a
            lengths.append(m)
            words=[]; z=0
            for m in lengths: words.append(seq[z:z+m]); z+=m
            if all(w[0]!=w[-1] for w in words): return words
    return None

def main():
    rng=random.Random(2703)
    trials=0; worst=0
    for k in range(2,81):
        for _ in range(30):
            words=random_words(k,rng)
            if words is None: continue
            w,occ,support,move=model(words)
            chosen=[]; gainS=set(); used=set(); count=collections.Counter()
            for a in range(k):
                S=move(a); s=support(S)
                assert s and s[0]>=1 and len(S)<=4 and len(s[1])<=7
                count.update(s[1])
                if not used.intersection(s[1]):
                    used.update(s[1]); gainS.update(S); chosen.append(a)
            assert max(count.values())<=63
            assert support(gainS)[0]>=len(chosen)>=math.ceil(k/435)
            trials+=1; worst=max(worst,max(count.values()))
    print("trials",trials,"largest observed support incidence",worst)
if __name__=="__main__": main()
