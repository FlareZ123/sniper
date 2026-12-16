#!/usr/bin/env python3
"""Exact finite checks for the saturation-preserving two-block shuffle.
Run alongside exposed_growth_agent51.py.
"""
from collections import Counter
from itertools import combinations, permutations
import random
from exposed_growth_agent51 import avoids, spans, insert, gaps

def skeleton(w):
    return tuple(x for i,x in enumerate(w) if not i or x!=w[i-1])

def free_counts(w):
    v=skeleton(w)
    S=spans(v)
    cnt=Counter()
    for i,x in enumerate(v):
        if not any(y<x and f<i<l for y,(f,l) in S.items()):
            cnt[x]+=1
    return cnt

def equal_gaps(w):
    return [i for i in range(1,len(w)) if w[i-1]==w[i]]

def insert_distinct(w, pos, labels):
    d=dict(zip(pos,labels))
    assert len(d)==len(pos)==len(labels)
    return tuple(x for i,y in enumerate(w) for x in
                 ((d[i],y) if i in d else (y,)))

def check(w,m):
    counts=Counter(w); k=len(counts)
    assert all(v==m for v in counts.values())
    assert avoids(w)
    f=free_counts(w)
    assert len(f)==k and sum(f.values())==3*k-2
    assert len(equal_gaps(w))>=m*k-(6*k-3)

def unary(w,m,b,slot,p):
    assert slot in equal_gaps(w) and 1<=p<=m-2
    return (b,)*p+insert(w,b,(slot,))+(b,)*(m-1-p)

def binary(X,Y,m,top,px,py,order,p,q):
    # top sorted increasing, smallest c, largest a.
    c,a=top[0],top[-1]
    assert len(top)>=2 and 1<=p<=m-3 and 1<=q<=m-3
    assert set(px)<=set(equal_gaps(X)) and set(py)<=set(equal_gaps(Y))
    assert tuple(sorted(order))==tuple(top)
    pre=[]
    for b in reversed(top):
        pre.extend([b]*(p if b==a else q if b==c else m-2))
    w=(tuple(pre)+insert_distinct(X,px,order)+(c,)*(m-2-q)+
       insert_distinct(Y,py,top)+(a,)*(m-2-p))
    # Decode original children and every inserted-token position.
    top_set=set(top)
    old=tuple(x for x in w if x not in top_set)
    assert old==X+Y
    # Positions of all original X/Y tokens in w, exact insertion locations.
    lower=[i for i,x in enumerate(w) if x not in top_set]
    left=lower[:len(X)]; right=lower[len(X):]
    actualX={i:w[left[i-1]+1:left[i]] for i in range(1,len(X))
             if left[i]>left[i-1]+1}
    actualY={i:w[right[i-1]+1:right[i]] for i in range(1,len(Y))
             if right[i]>right[i-1]+1}
    assert actualX=={i:(b,) for i,b in zip(px,order)}
    assert actualY=={i:(b,) for i,b in zip(py,top)}
    assert w[:left[0]]==tuple(pre)
    assert w[left[-1]+1:right[0]]==(c,)*(m-2-q)
    assert w[right[-1]+1:]==(a,)*(m-2-p)
    check(w,m)
    return w

def random_word(labels,m,rng):
    k=len(labels)
    if k==1:return (labels[0],)*m
    if k<6 or rng.randrange(3)==0:
        X=random_word(labels[:-1],m,rng)
        w=unary(X,m,labels[-1],rng.choice(equal_gaps(X)),rng.randrange(1,m-1))
        check(w,m)
        return w
    r=rng.randint(2,k//2)
    remain=list(labels[:-r]); rng.shuffle(remain)
    l=len(remain)//2
    X=random_word(sorted(remain[:l]),m,rng)
    Y=random_word(sorted(remain[l:]),m,rng)
    top=labels[-r:]; order=list(top);rng.shuffle(order)
    px=sorted(rng.sample(equal_gaps(X),r))
    py=sorted(rng.sample(equal_gaps(Y),r))
    return binary(X,Y,m,top,px,py,order,rng.randrange(1,m-2),rng.randrange(1,m-2))

def flag_skeleton(w):
    S=spans(w); keep=set(); c=Counter()
    for b,(f,l) in S.items():
        keep.update((f,l))
        inner=[i for i in range(f+1,l) if w[i]==b]
        bad=[i for i in inner if any(a<b and x<i<y for a,(x,y) in S.items())]
        keep.update(bad or inner[:1])
    V=tuple(w[i] for i in sorted(keep))
    G=gaps(V); flags=[False]*(len(V)+1); j=0
    for i,x in enumerate(w):
        if i in keep:j+=1
        else:
            assert G[j] and x==min(G[j])
            flags[j]=True
    W=[]
    for j,f in enumerate(flags):
        if f:W.append(min(G[j]))
        if j<len(V):W.append(V[j])
    assert skeleton(W)==skeleton(w)

def main():
    n=0
    for m in range(4,9):
        X=(1,)*m;Y=(2,)*m;top=(3,4);seen=set()
        for px in combinations(equal_gaps(X),2):
            for py in combinations(equal_gaps(Y),2):
                for order in permutations(top):
                    for p in range(1,m-2):
                        for q in range(1,m-2):
                            w=binary(X,Y,m,top,px,py,order,p,q)
                            assert w not in seen;seen.add(w)
        from math import comb
        assert len(seen)==2*comb(m-1,2)**2*(m-3)**2
        n+=len(seen)
        print("m, literal saturated binary outputs:",m,len(seen))
    rng=random.Random(5100627)
    samples=0
    for m in (12,13,16,24,40):
        for k in (3,8,16,32,64):
            for _ in range(20):
                w=random_word(list(range(1,k+1)),m,rng)
                check(w,m)
                flag_skeleton(w)
                samples+=1
    print("PASS",n,"exhaustive distinct shuffles,",samples,"seeded recursive saturated words")

if __name__=="__main__":
    main()
