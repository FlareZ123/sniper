#!/usr/bin/env python3
"""Exact arithmetic diagnostics for sparse-spectral.md (not an infinite proof)."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import comb
import random

def clean(a):
    return {i: c for i, c in a.items() if c}

def add(a,b,scale=1):
    out=Counter(a)
    for i,c in b.items(): out[i]+=scale*c
    return clean(out)

def mul(a,b):
    out=Counter()
    for i,x in a.items():
        for j,y in b.items(): out[i+j]+=x*y
    return clean(out)

def power(a,k):
    out={0:1}
    for _ in range(k): out=mul(out,a)
    return out

def shift(a,j): return {i+j:c for i,c in a.items()}

def poly(w):
    a,b={}, {0:1}
    for c in w: a,b=b,add(mul({1:1,0:-c},b),a,-1)
    return tuple(sorted(b.items()))

def gaps(w):
    p=[0]+[i+1 for i,c in enumerate(w) if c]+[len(w)+1]
    return tuple(j-i for i,j in zip(p,p[1:]))

def word(g): return tuple(int(c) for c in '1'.join('0'*(i-1) for i in g))

def compositions(L,m):
    for cuts in combinations(range(1,L),m-1):
        p=(0,)+cuts+(L,)
        yield tuple(b-a for a,b in zip(p,p[1:]))

def folded_A(g):
    a,b,c,d=g; L=sum(g); out=Counter()
    for e,w in [(a,2),(d,2),(b,1),(c,1),(b+c,1)]:
        if 2*e<L: out[e]+=w
        if 2*e>L: out[L-e]-=w
    return tuple(sorted(clean(out).items()))

def signature(g):
    a,b,c,d=g
    return tuple(sorted((a,d))),tuple(sorted((b,c)))

def exceptional(L):
    E=set()
    if L%2: return E
    H=L//2
    for t in range(1,H//2+1):
        u=H-2*t
        if u>0:
            E.add(frozenset((signature((u,t,t,H)),signature((u,2*t,u+t,t)))))
    return E

def check_A(limit=85):
    vectors=ambiguities=0
    for L in range(4,limit+1):
        seen=defaultdict(set)
        for g in compositions(L,4):
            a,b,c,d=g
            if a>d or b>c: continue
            seen[folded_A(g)].add(signature(g)); vectors+=1
        got={frozenset(s) for s in seen.values() if len(s)>1}
        assert got==exceptional(L),(L,got,exceptional(L))
        ambiguities+=len(got)
    return vectors,ambiguities

def laurent_direct(w):
    a,b={}, {0:1}
    for c in w: a,b=b,add(mul({1:1,-1:1,0:-c},b),a,-1)
    return b

def laurent_formula(g):
    k=len(g)-1; out={}
    plus=[power({1:1,-1:-1,0:1},i) for i in range(k+1)]
    minus=[power({1:1,-1:-1,0:-1},i) for i in range(k+1)]
    for I in product((0,1),repeat=k+1):
        a=sum(x==y==1 for x,y in zip(I,I[1:]))
        b=sum(x==y==0 for x,y in zip(I,I[1:]))
        c=k-a-b
        r=I[0]+sum(x==0 and y==1 for x,y in zip(I,I[1:]))
        s=sum(x*y for x,y in zip(g,I))
        out=add(out,shift(mul(plus[a],minus[b]),-2*s),(-1)**(c+r))
    return out

def check_formula():
    num=0
    for n in range(1,10):
        for w in product((0,1),repeat=n):
            g=gaps(w); k=sum(w)
            target=shift(mul(laurent_direct(w),power({1:1,-1:-1},k+1)),-sum(g))
            assert laurent_formula(g)==target,(w,g)
            num+=1
    rng=random.Random(942819)
    for _ in range(180):
        k=rng.randrange(1,7); g=tuple(rng.randrange(1,30) for _ in range(k+1)); w=word(g)
        target=shift(mul(laurent_direct(w),power({1:1,-1:-1},k+1)),-sum(g))
        assert laurent_formula(g)==target
        num+=1
    return num

def check_exact_sparse(limit=30):
    total=0
    for n in range(1,limit+1):
        for k in range(min(n,3)+1):
            seen={}; fixed=0
            for positions in combinations(range(n),k):
                b=set(positions); w=tuple(int(i in b) for i in range(n)); r=w[::-1]
                key=poly(w); canon=min(w,r)
                assert key not in seen or seen[key]==canon,(w,seen[key],key)
                seen[key]=canon; fixed+=(w==r); total+=1
            assert 2*len(seen)==comb(n,k)+fixed
    return total

def bipoly(w):
    a,b={}, {(0,0):1}
    for bit in w:
        out=Counter({(i+(not bit),j+bit):c for (i,j),c in b.items()})
        for ij,c in a.items():out[ij]-=c
        a,b=b,clean(out)
    return b

def comp(w):
    return Counter((j-i,sum(w[i:j])) for i in range(len(w)) for j in range(i+1,len(w)+1))

def check_examples():
    w=tuple(map(int,'00011011')); v=tuple(map(int,'00100111'))
    assert w!=v and w[::-1]!=v and poly(w)==poly(v)
    assert bipoly(w)!=bipoly(v) and comp(w)!=comp(v)
    checked=0
    for u in range(1,19):
        for t in range(1,19):
            H=u+2*t; g=(u,t,t,H)
            for h in [(u,2*t,u+t,t),(u,u+t,2*t,t)]:
                assert folded_A(g)==folded_A(h) and poly(word(g))!=poly(word(h))
                checked+=1
    return checked

if __name__=='__main__':
    print('folded measures and all exceptional pairs:',check_A(),flush=True)
    print('Laurent identities:',check_formula(),flush=True)
    print('exact sparse words:',check_exact_sparse(),flush=True)
    print('ambiguity orientations and source witness:',check_examples(),flush=True)
    print('PASS',flush=True)
