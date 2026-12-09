#!/usr/bin/env python3
"""Integer-exact diagnostic for the height lemma and weighted contraction."""
from functools import lru_cache
from itertools import product
import random

@lru_cache(None)
def trees(n):
    if n==1:return ((),)
    opts=[(size,t) for size in range(1,n) for t in trees(size)]
    out=[]
    def go(rem,first,children):
        if rem==0:
            out.append(tuple(children));return
        for i in range(first,len(opts)):
            s,t=opts[i]
            if s>rem:break
            go(rem-s,i,children+[t])
    go(n-1,0,[])
    return tuple(out)

@lru_cache(None)
def stats(T):
    n,h,f=1,1,1
    for C in T:
        nc,hc,gc=stats(C)
        n+=nc;h=max(h,1+hc);f*=gc
    return n,h,f+1

# Parent of a non-top label is its first later strictly larger label,
# or the final root. The root has effective label j.
def check_word(j,word):
    labels=list(word)+[j]
    N=len(labels)
    parent=[next((z for z in range(y+1,N-1) if labels[z]>labels[y]),N-1) for y in range(N-1)]
    f=[1]*N
    for y,p in enumerate(parent):f[p]*=1+f[y]
    F=f[-1]+1
    # Contract edges of multiplicative ratio less than a/b, for exact rational thresholds.
    checked=0
    for a,b in [(1,1),(4,3),(3,2),(2,1),(3,1),(5,1)]:
        heavy=[b*(j-labels[y]+1)>=a*(j-labels[p]+1) for y,p in enumerate(parent)]
        comp=list(range(N))
        for y in range(N-2,-1,-1):
            if not heavy[y]:comp[y]=comp[parent[y]]
        reps=sorted(set(comp))
        counts={r:1 for r in reps}
        depth={N-1:0}
        for y in reversed(reps[:-1]):
            assert heavy[y]
            p=comp[parent[y]]
            depth[y]=depth[p]+1
        for y in reps[:-1]:counts[comp[parent[y]]]*=1+counts[y]
        G=counts[N-1]+1
        h=1+max(depth.values())
        assert len(reps)==1+sum(heavy)
        assert G<=F
        assert G**(4*h)>=(h+1)**len(reps)
        # Every path telescopes. At least ratio a/b per heavy edge.
        assert a**(h-1)<=j*b**(h-1)
        checked+=1
    return checked


def main():
    total=0
    for n in range(1,11):
        for T in trees(n):
            N,h,g=stats(T)
            assert N==n
            assert g**(4*h)>=(h+1)**N
            total+=1
    print('PASS height inequality:',total,'unlabelled rooted trees through size 10')
    words=checks=0
    for j in range(1,5):
        for L in range(0,7):
            for w in product(range(1,j+1),repeat=L):
                checks+=check_word(j,w);words+=1
    rng=random.Random(93)
    for _ in range(500):
        j=rng.randrange(1,300)
        L=rng.randrange(0,300)
        w=[rng.randrange(1,j+1) for _ in range(L)]
        checks+=check_word(j,w);words+=1
    print('PASS',words,'label words;',checks,'rational-threshold weighted contractions')

if __name__=='__main__':main()
