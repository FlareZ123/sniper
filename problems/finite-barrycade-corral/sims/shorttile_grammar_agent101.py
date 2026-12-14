#!/usr/bin/env python3
"""Exact atom grammar; finite checks do not prove universal cycle existence."""
import argparse
import random
from collections import Counter

ATOMS = {'a':(0,), 'b':(1,0), 'c':(1,2,0),
         'd':(2,0,1), 'e':(2,1,0), 'f':(1,3,0,2)}
TRANSITIONS = {0:(('a',1),('b',1),('d',0)), 1:(('c',1),('e',0),('f',0))}

def target(n):
    assert n >= 3
    return {-1,0,*range(2,n-1),n+1}

def expand(word):
    r=[]
    for a in word:
        k=len(r); r.extend(k+x for x in ATOMS[a])
    return r

def count_tables(n):
    c=[[0]*(n+1) for _ in range(2)]
    c[0][0]=1
    for k in range(1,n+1):
        for s in range(2):
            c[s][k]=sum(c[t][k-len(ATOMS[a])] for a,t in TRANSITIONS[s] if len(ATOMS[a])<=k)
    return c

def sample(n,rng,c):
    s=0; word=[]
    while n:
        choices=[(a,t,c[t][n-len(ATOMS[a])]) for a,t in TRANSITIONS[s] if len(ATOMS[a])<=n]
        v=rng.randrange(c[s][n])
        for a,t,w in choices:
            if v<w:
                word.append(a);n-=len(ATOMS[a]);s=t;break
            v-=w
        else: raise AssertionError('count recurrence')
    assert s==0
    return ''.join(word)

def words(n,s=0):
    if n==0:
        if s==0: yield ''
        return
    for a,t in TRANSITIONS[s]:
        k=len(ATOMS[a])
        if k<=n:
            for w in words(n-k,t): yield a+w

def independent_permutations(n):
    def dfs(i,used,ds,r):
        if i==n:
            yield tuple(r);return
        for x in range(n):
            d=2*x-i
            if not used>>x&1 and d in ds:
                yield from dfs(i+1,used|1<<x,ds-{d},r+[x])
    yield from dfs(0,0,target(n),[])

def tile(n,word):
    r=expand(word)
    assert len(r)==n and sorted(r)==list(range(n))
    assert {2*x-i for i,x in enumerate(r)}==target(n)
    return [n+2]+[2*x+3 for x in r]

def is_cycle(f):
    l=len(f);p=0;count=0
    while True:
        p=f[p]%l;count+=1
        if p==0:return count==l
        assert count<l

def verify_full(h,f):
    n=2*h-1;L=n-2;B=[0,1]+list(range(2,L,2))
    I=sorted(set(range(L))-set(B))
    assert len(f)==L and sorted(f)==sorted(I+[L+s for s in B])
    assert sorted(y-x for x,y in enumerate(f))==sorted(set(range(1,n+1))-{3,L})
    paths={};pi={}
    for s in B:
        p=s;row=[]
        while p<L:
            y=f[p];assert y>p;row.append(y-p);p=y
        assert p-L in B
        paths[s]=row;pi[s]=p-L
    assert set(pi.values())==set(B)
    W=h*n;seen=bytearray(W)
    for s in B:
        x=s;t=s;widths=[]
        for _ in range(h):
            for d in paths[t]:
                assert not seen[x%W]
                seen[x%W]=1;widths.append(d);x+=d
            t=pi[t]
        assert x==h*L+s and t==s
        for d in ([L,3] if s==1 else [3,L]):
            assert not seen[x%W]
            seen[x%W]=1;widths.append(d);x+=d
        assert x==W+s and sorted(widths)==list(range(1,n+1))
    assert all(seen)

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--exhaustive',type=int,default=14)
    ap.add_argument('--stop',type=int,default=250)
    ap.add_argument('--attempts',type=int,default=1000)
    ap.add_argument('--full-stop',type=int,default=100)
    ap.add_argument('--seed',type=int,default=101)
    ap.add_argument('--odd-only',action='store_true')
    a=ap.parse_args();c=count_tables(max(2*a.stop,a.exhaustive))
    for n in range(3,a.exhaustive+1):
        got={tuple(expand(w)) for w in words(n)}
        expected=set(independent_permutations(n))
        assert got==expected and len(got)==c[0][n]
    print('Exact grammar vs unrestricted search:',a.exhaustive,'PASS',flush=True)
    rng=random.Random(a.seed);misses=[];worst=0;hist=Counter();found=0
    for h in range(5 if a.odd_only else 4,a.stop+1,2 if a.odd_only else 1):
        n=2*(h-2)
        for attempt in range(1,a.attempts+1):
            f=tile(n,sample(n,rng,c))
            if is_cycle(f):
                found+=1;worst=max(worst,attempt);hist[attempt.bit_length()]+=1
                if h<=a.full_stop:verify_full(h,f)
                break
        else:misses.append(h)
    print('Heights with single-cycle certificate:',found,'misses:',misses,
          'max attempts:',worst,'attempt histogram log2:',sorted(hist.items()),flush=True)
if __name__=='__main__':main()
