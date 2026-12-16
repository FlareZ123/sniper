#!/usr/bin/env python3
"""Exact diagnostics for content feasibility and retroactive preference repair."""
from itertools import product,combinations_with_replacement
from collections import Counter,deque
import random

def trace(word,n,t):
    q=deque();occ=set();out=[]
    for a in word:
        y=next((k for k in range(a,n+1) if k not in occ),None)
        if y is None:return None
        q.append(y);occ.add(y);out.append(y)
        if len(q)>t:occ.remove(q.popleft())
    return out

def windows(word,n,t):
    T=t+1
    for i in range(len(word)):
        w=sorted(word[max(0,i-T+1):i+1],reverse=True)
        if any(a>n-j for j,a in enumerate(w)):return False
    return True

def repair(word,n,t):
    assert windows(word,n,t)
    w=list(word);q=deque();occ=set();out=[];swaps=[]
    for i in range(len(w)):
        M=max(set(range(1,n+1))-occ)  # t<n
        while w[i]>M:
            c=w[i]
            j=next(j for j in range(max(0,i-t),i) if w[j]<c<=out[j])
            w[j],w[i]=w[i],w[j];swaps.append((j,i))
        y=next(k for k in range(w[i],n+1) if k not in occ)
        q.append(y);occ.add(y);out.append(y)
        if len(q)>t:occ.remove(q.popleft())
    assert Counter(w)==Counter(word)
    assert trace(w,n,t)==out
    return tuple(w),len(swaps)

def feasible(content,n,t):
    m=len(content);T=t+1;q,r=divmod(m,T)
    return all(sum(a>=n-c+1 for a in content)<=q*c+min(c,r) for c in range(1,T))

def residue_word(content,t):
    m=len(content);T=t+1
    positions=sorted(range(m),key=lambda j:(j%T,j))
    w=[0]*m
    for j,a in zip(positions,sorted(content,reverse=True)):w[j]=a
    return tuple(w)

def run():
    nc=ns=sw=0
    for n in range(1,8):
        for m in range(13):
            for content in combinations_with_replacement(range(1,n+1),m):
                for t in range(n):
                    nc+=1
                    w=residue_word(content,t)
                    assert feasible(content,n,t)==windows(w,n,t)
                    if feasible(content,n,t):
                        v,k=repair(w,n,t);ns+=1;sw+=k
    print('residue/content cases',nc,'feasible repaired',ns,'swaps',sw,flush=True)
    nw=nr=sw=0
    for n in range(1,6):
        for m in range(9):
            contents=list(combinations_with_replacement(range(1,n+1),m))
            got=[set() for _ in range(n)]
            for w in product(range(1,n+1),repeat=m):
                c=tuple(sorted(w))
                for t in range(n):
                    nw+=1
                    if trace(w,n,t) is not None:got[t].add(c)
                    # independently repair every window-feasible word for n<=4
                    if n<=4 and windows(w,n,t):
                        _,k=repair(w,n,t);nr+=1;sw+=k
            for t in range(n):assert got[t]=={c for c in contents if feasible(c,n,t)},(n,m,t)
    print('literal words/meter',nw,'all window-feasible repairs',nr,'swaps',sw,flush=True)
    rng=random.Random(46);cases=0;sw=0
    for _ in range(5000):
        n=rng.randrange(2,31);t=rng.randrange(n);m=rng.randrange(1,200)
        w=[rng.randrange(1,n+1) for _ in range(m)]
        # Enforce classically feasible windows by choosing a valid preference at each step.
        for i in range(m):
            last=w[max(0,i-t):i]
            allowed=[a for a in range(1,n+1) if all(b<=n-j for j,b in enumerate(sorted(last+[a],reverse=True)))]
            w[i]=rng.choice(allowed)
        _,k=repair(w,n,t);cases+=1;sw+=k
    print('random window-feasible words',cases,'swaps',sw,'PASS',flush=True)
if __name__=='__main__':run()
