#!/usr/bin/env python3
"""Literal canonical branches, gap colouring, scalar monotone state, exact block inequalities."""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb
from random import Random

@lru_cache(None)
def components(n, holes):
    occ = ((1 << n)-1) ^ holes
    return (occ & ~(occ << 1)).bit_count()

@lru_cache(None)
def children(n, holes, p):
    b = 1 << p
    if holes & b:
        return ((holes ^ b, True, p),)
    L = holes & (b-1)
    R = holes & ~(2*b-1)
    out = []
    if L:
        q = L.bit_length()-1
        out.append((holes ^ (1 << q), False, q))
    if R:
        q = (R & -R).bit_length()-1
        out.append((holes ^ (1 << q), False, q))
    return tuple(out)

@lru_cache(None)
def colours(n, h):
    """Explicit gap-index parity, holes counted left to right."""
    c=0; was_occ=False; ans={}
    for i in range(n):
        if h >> i & 1:
            if was_occ:
                c += 1
            ans[i] = c%2
            was_occ=False
        else:
            was_occ=True
    return ans

@lru_cache(None)
def counts(n,h,word):
    """Event vs no-event terminal mass by exact final component count."""
    if not word:
        return ((components(n,h),0,1),)
    c=components(n,h); out=Counter()
    for h2,lucky,_ in children(n,h,word[0]):
        e=lucky or components(n,h2)<c
        for d,f,k in counts(n,h2,word[1:]):
            out[d,int(e or f)] += k
    return tuple((d,f,k) for (d,f),k in sorted(out.items()))

def powroot(k):
    return (2**(k//2),0) if k%2==0 else (0,2**(k//2))

def sgn(a,b):
    # sign(a+b sqrt(2)) by exact integer comparisons
    if a==0: return (b>0)-(b<0)
    if b==0: return (a>0)-(a<0)
    if (a>0)==(b>0): return 1 if a>0 else -1
    d=a*a-2*b*b
    assert d!=0
    return (1 if d>0 else -1)*(1 if a>0 else -1)

def check_block(n,h,w):
    t=len(w); M=h.bit_count()-t; c=components(n,h)
    assert c>0 and M>=0 and t>0
    res=counts(n,h,w)
    a,b=powroot(c+1)
    a*=2**t; b*=2**t
    no=0
    for d,e,k in res:
        if e:
            x,y=powroot(d)
            a-=2*k*x; b-=2*k*y
        else:
            assert d==c
            no+=k
    assert sgn(a,b)>=0, (n,h,w,res,a,b)
    black=sum(v==0 for v in colours(n,h).values())
    B=sum(comb(t,j) for j in range(max(0,black-M),min(t,black)+1))
    assert no<=B

@lru_cache(None)
def lucky_counts(n,h,word):
    if not word: return (1,0)
    no=event=0
    for h2,lucky,_ in children(n,h,word[0]):
        x,y=lucky_counts(n,h2,word[1:])
        if lucky: event+=x+y
        else: no+=x; event+=y
    return no,event

def high_suffix(n,h,p):
    assert not h >> p & 1
    upper=h & ~((1 << (p+1))-1)
    r=upper.bit_count()
    return upper == (((1<<r)-1)<<(n-r))

def check_monotone(n,h,p,w):
    assert high_suffix(n,h,p)
    assert p<=w[0] and all(a<=b for a,b in zip(w,w[1:]))
    t=len(w); M=h.bit_count()-t
    no,ev=lucky_counts(n,h,w)
    assert 2*ev<=2**t
    r=(h >> (p+1)).bit_count()
    assert no<=sum(comb(t,j) for j in range(max(0,r-M),min(t,r)+1))

def main():
    local=monlocal=blocks=monblocks=0
    for n in range(1,10):
        for h in range((1<<n)-1):
            c=components(n,h); C=colours(n,h)
            for p in range(n):
                out=children(n,h,p)
                if not h>>p&1 and len(out)==2:
                    assert C[out[0][2]]!=C[out[1][2]]
                for h2,lucky,q in out:
                    d=components(n,h2)
                    assert c-1<=d<=c+1
                    if not lucky:
                        assert d in (c-1,c)
                        if d==c:
                            C2=colours(n,h2)
                            assert all(C2[i]==C[i] for i in C2)
                    local+=1
            for p in range(n):
                if h>>p&1 or not high_suffix(n,h,p): continue
                for q in range(p,n):
                    for h2,lucky,d in children(n,h,q):
                        assert high_suffix(n,h2,q)
                        if not lucky:
                            assert (h2>>(q+1)).bit_count()==(h>>(p+1)).bit_count()-int(d>q)
                        monlocal+=1
    # All states, all word prefixes, all block endpoints through n=5.
    for n in range(2,6):
        for h in range(1,(1<<n)-1):
            for t in range(1,h.bit_count()+1):
                for w in product(range(n),repeat=t):
                    check_block(n,h,w); blocks+=1
                    if all(a<=b for a,b in zip(w,w[1:])):
                        for p in range(w[0]+1):
                            if not h>>p&1 and high_suffix(n,h,p):
                                check_monotone(n,h,p,w); monblocks+=1
        counts.cache_clear(); lucky_counts.cache_clear()
    # Independent random larger block checks (bounded by 11 branches).
    rng=Random(6320261207)
    for _ in range(1000):
        n=rng.randrange(6,31); h=rng.randrange(1,(1<<n)-1)
        t=rng.randint(1,min(11,h.bit_count())); w=tuple(rng.randrange(n) for _ in range(t))
        check_block(n,h,w); blocks+=1
        p=rng.randrange(n)
        h=rng.randrange(1<<p)
        r=rng.randrange(n-p); h|=((1<<r)-1)<<(n-r)
        if h:
            t=rng.randint(1,min(11,h.bit_count())); w=tuple(sorted(rng.randrange(p,n) for _ in range(t)))
            check_monotone(n,h,p,w); monblocks+=1
        counts.cache_clear(); lucky_counts.cache_clear()
        children.cache_clear(); components.cache_clear(); colours.cache_clear()
    print('PASS',local,'gap transitions;',monlocal,'monotone transitions;',blocks,'exact weighted blocks;',monblocks,'exact monotone blocks')
if __name__=='__main__': main()
