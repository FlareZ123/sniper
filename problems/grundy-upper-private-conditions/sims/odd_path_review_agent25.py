#!/usr/bin/env python3
"""Independent exact checks of Proposition 8; standard library only."""
from itertools import combinations, product
from functools import lru_cache


def neighborhoods(n, edges):
    a = [0]*n
    for u,v in edges:
        a[u] |= 1<<v
        a[v] |= 1<<u
    return a, [x | 1<<i for i,x in enumerate(a)]


def bits(s):
    while s:
        b=s&-s
        yield b.bit_length()-1
        s-=b


def connected(a):
    seen=1
    while True:
        new=seen
        for i in bits(seen): new|=a[i]
        if new==seen: return seen==(1<<len(a))-1
        seen=new


def alpha_gamma(a,c):
    n=len(a); best_a=-1; best_g=-1; aset=[]; gset=[]
    for d in range(1<<n):
        k=d.bit_count()
        if k>=best_a and all(not(a[v]&d) for v in bits(d)):
            if k>best_a: best_a=k; aset=[]
            aset.append(d)
        if k>=best_g:
            hits=[m&d for m in c]
            if all(hits) and all(1<<v in hits for v in bits(d)):
                if k>best_g: best_g=k; gset=[]
                gset.append(d)
    return best_a, aset, best_g, gset


def grundy(c, allowed=None):
    if allowed is None: allowed=(1<<len(c))-1
    @lru_cache(None)
    def go(covered):
        return max((1+go(covered|c[v]&allowed) for v in bits(allowed) if c[v]&allowed&~covered), default=0)
    return go(0)


def prop8(a,c,d):
    full=(1<<len(a))-1
    ds=list(bits(d)); p={v:sum(1<<u for u,m in enumerate(c) if m&d==1<<v) for v in ds}
    P=0
    for s in p.values(): P|=s
    x=full&~(d|P)
    I=[sum(1<<v for v in ds if not(p[v]&~m)) for m in c]
    one=all(I[u].bit_count()>=2 and all(not(p[v]&(1<<u)) or I[u]&(1<<v) for v in ds) for u in bits(full&~d))
    two=all(a[j]&I[v] for i in ds for v in bits(p[i]) for j in bits(I[v]&~(1<<i)))
    three=all((a[i]&I[w]) or (a[w]&(1<<i)) or not(I[w]&(1<<i)) for w in bits(x) for i in ds)
    four=grundy(c,x)<=len(ds)
    return bool(one and two and three and four)


def tree_from_prufer(n,p):
    deg=[1]*n
    for v in p: deg[v]+=1
    e=[]
    for v in p:
        u=deg.index(1)
        e.append((u,v)); deg[u]-=1;deg[v]-=1
    e.append(tuple(i for i,d in enumerate(deg) if d==1))
    return e


def main():
    for n in range(1,6):
        all_e=list(combinations(range(n),2)); counts=[0,0,0,0]
        for mask in range(1<<len(all_e)):
            a,c=neighborhoods(n,[e for i,e in enumerate(all_e) if mask>>i&1])
            if not connected(a) or len(set(c))!=n: continue
            counts[0]+=1
            al,asets,ga,gsets=alpha_gamma(a,c)
            if all(prop8(a,c,d) for d in gsets):
                counts[1]+=1
                if grundy(c)>ga: counts[2]+=1
            if any(prop8(a,c,d) for d in gsets) and grundy(c)>ga: counts[3]+=1
        print('connected closed-twin-free',n,'total,universal,universal_counterexamples,existential_counterexamples',counts)
        assert (counts[2]==0 and counts[3]==0) if n<5 else counts[2]>0
    for n in range(2,8):
        checked=unique=good=0
        for p in product(range(n),repeat=n-2):
            a,c=neighborhoods(n,tree_from_prufer(n,p))
            al,asets,ga,gsets=alpha_gamma(a,c)
            assert al==ga
            local=all(prop8(a,c,d) for d in gsets)
            assert local==(len(asets)==1)
            unique+=local
            if local:
                assert asets==gsets
                star=max(x.bit_count() for x in a)==n-1
                assert (grundy(c)==ga)==star
                good+=star
            checked+=1
        print('trees',n,'total,unique,local-and-equality',checked,unique,good)
    for m in range(2,9):
        n=2*m+1;a,c=neighborhoods(n,[(i,i+1) for i in range(n-1)])
        al,asets,ga,gsets=alpha_gamma(a,c)
        assert al==ga==m+1 and len(gsets)==1 and asets==gsets
        assert all(prop8(a,c,d) for d in gsets)
        assert grundy(c)==2*m
        print('odd path',n,ga,2*m)

if __name__=='__main__':main()
