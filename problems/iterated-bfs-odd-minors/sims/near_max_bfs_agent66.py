"""Exact compressed rank of pair/singleton modules, and finite-core offset.
Independent recurrence evaluation; no use of eventual formula in `rank`.
Standard library only. Default exhausts all labelled core graphs through order 4,
all attachment subsets, and compares finite-core offset at the explicit cutoff.
"""
from functools import lru_cache
from itertools import combinations
import random


def bits(mask):
    while mask:
        v = mask & -mask
        mask ^= v
        yield v.bit_length() - 1


def edges_from_mask(n, m):
    return [e for j, e in enumerate(combinations(range(n), 2)) if m >> j & 1]


class Core:
    def __init__(self, c, edges, A):
        self.c, self.full, self.A = c, (1 << c)-1, A
        self.adj = [0]*c
        for i,j in edges:
            self.adj[i] |= 1<<j
            self.adj[j] |= 1<<i
        # Instance-local caches, so all data vanish after one test case.
        self.core_rank = lru_cache(None)(self.core_rank)
        self.rank = lru_cache(None)(self.rank)
        self.gamma = lru_cache(None)(self.gamma)
        self.virt_layers = lru_cache(None)(self.virt_layers)
        self.reach = lru_cache(None)(self.reach)

    def grow(self, b, allowed):
        ans=0
        for v in bits(b): ans |= self.adj[v]
        return ans & allowed

    def comps(self, mask):
        while mask:
            comp = mask & -mask
            while True:
                d = self.grow(comp,mask) | comp
                if d == comp: break
                comp = d
            yield comp
            mask ^= comp

    def core_layers(self, mask, v):
        left=mask ^ (1<<v)
        b=1<<v
        yield b
        while left:
            b=self.grow(b,left)
            if not b: break
            left ^= b
            yield b

    def clique(self, mask):
        return all((self.adj[v] & mask)==(mask^(1<<v)) for v in bits(mask))

    def core_rank(self, mask):
        if self.clique(mask): return 0
        cs=list(self.comps(mask))
        if len(cs)>1: return max(self.core_rank(m) for m in cs)
        ans=mask.bit_count()
        for v in bits(mask):
            ans=min(ans,1+self.core_rank(mask^(1<<v)),
                    1+max(self.core_rank(m) for m in self.core_layers(mask,v)))
            if ans==1: break
        return ans

    def reach(self, mask):
        return sum(m for m in self.comps(mask) if m & self.A)

    def virt_layers(self, mask, root):
        # BFS in induced core plus representative x=c adjacent to A.
        x=1<<self.c
        left=(mask|x)^(1<<root)
        layer=1<<root
        out=[layer]
        while left:
            cand=self.grow(layer&mask,left&mask)
            if layer & x: cand |= self.A & left
            if layer & self.A: cand |= x & left
            if not cand: break
            left ^= cand
            layer=cand;out.append(layer)
        return tuple(out)

    def rank(self, mask, p, s):
        """Literal exact recursion for core plus p false-twin pairs, s true twins."""
        if p==s==0: return self.core_rank(mask)
        if not mask: return p if s else max(0,p-1)
        a=mask & self.A
        reached=self.reach(mask)
        if reached != mask:
            return max(self.rank(reached,p,s), self.core_rank(mask^reached))
        if p==0 and a==mask and self.clique(mask): return 0
        ans=mask.bit_count()+p+1
        x=1<<self.c
        for v in bits(mask):
            ans=min(ans,1+self.rank(mask^(1<<v),p,s))
            layers=self.virt_layers(mask,v)
            main=next(m^x for m in layers if m&x)
            side=max((self.core_rank(m) for m in layers if not m&x), default=0)
            ans=min(ans,1+max(side,self.rank(main,p,s)))
            if ans==1: return 1
        side=max((self.core_rank(m) for m in self.virt_layers(mask,self.c)[2:]),default=0)
        # For a pair root its mate is isolated in layer two and contributes zero.
        if p:
            ans=min(ans,1+self.rank(mask,p-1,s+1),1+max(side,self.rank(a,p-1,s)))
        if s:
            ans=min(ans,1+self.rank(mask,p,s-1),1+max(side,self.rank(a,p,s-1)))
        return ans

    def gamma(self, mask):
        """Finite-core formula; no positive-p rank calls."""
        if not mask: return -1
        a=mask & self.A
        c=mask.bit_count()
        if a==mask:
            ans=min(self.rank(mask,0,s) for s in range(c+2))
        else:
            ans=self.rank(mask,0,c+1)
            ans=min(ans,self.gamma(a)) # free B drop via pair root
        reached=self.reach(mask)
        if reached!=mask: ans=min(ans,self.gamma(reached))
        x=1<<self.c
        for v in bits(mask):
            ans=min(ans,1+self.gamma(mask^(1<<v)))
            if reached>>v&1:
                main=next(m^x for m in self.virt_layers(mask,v) if m&x)
                ans=min(ans,1+self.gamma(main))
        return ans

    def graph(self,p,s):
        """Explicit labelled graph, for small independent literal checks."""
        c=self.c
        E=[(i,j) for i in range(c) for j in bits(self.adj[i]) if i<j]
        module=list(range(c,c+2*p+s))
        E.extend((i,j) for i in bits(self.A) for j in module)
        E.extend((i,j) for i,j in combinations(module,2)
                 if not (i<c+2*p and (i-c)//2==(j-c)//2))
        return c+2*p+s,E


def verify_one(c, em, A, literal=False):
    C=Core(c,edges_from_mask(c,em),A)
    m=C.full
    expected=C.gamma(m)
    cutoff=2*c+3
    for p in (cutoff,cutoff+1):
        got=C.rank(m,p,0)-p
        assert got==expected,(c,em,A,p,expected,got)
    for mask in range(m+1):
        k=mask.bit_count()
        assert C.rank(mask,0,k+1)==C.rank(mask,0,k+2),(c,em,A,mask,'clique saturation')
    if literal:
        # Independent literal recursion (from graph bit-mask checker).
        from even_extremizers_agent66 import encode,rank
        for p,s in [(0,1),(0,2),(1,0),(1,1),(2,0)]:
            n,E=C.graph(p,s)
            if n>8: continue
            assert C.rank(m,p,s)==rank(n,encode(n,E)),(c,em,A,p,s)
    # Break instance-local cache reference cycles.
    for f in (C.core_rank,C.rank,C.gamma,C.virt_layers,C.reach):f.cache_clear()


if __name__=='__main__':
    import sys
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 4
    count=0
    for c in range(lim+1):
        for em in range(1<<(c*(c-1)//2)):
            for A in range(1<<c):
                verify_one(c,em,A,literal=c<=3)
                count+=1
        print('complete labelled core order',c,'cumulative',count,flush=True)
    rng=random.Random(20261205)
    for _ in range(80):
        c=rng.choice([5,6,7])
        verify_one(c,rng.randrange(1<<(c*(c-1)//2)),rng.randrange(1<<c))
    print('PASS',count,'labelled core/attachment pairs; 80 seeded random larger cores')
