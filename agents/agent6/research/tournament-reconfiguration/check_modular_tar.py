"""Exact bounded-arity TAR saturation; bitsets represent vertex subsets."""
from functools import lru_cache
from itertools import combinations
from random import Random
from collections import deque

class Node:
    def __init__(self, children=(), arcs=(), leaf=None):
        self.children=tuple(children)
        self.arcs=tuple(arcs)
        self.leaf=leaf
        self.mask=(1<<leaf) if leaf is not None else sum(c.mask for c in children)
        if leaf is None:
            self.supports=tuple(acyclic_masks(self.arcs))
        self.table=lru_cache(None)(self._table)
    def _table(self,start):
        assert start & ~self.mask == 0
        if self.leaf is not None:return tuple(self.mask for _ in range(start.bit_count()+1))
        s=[start & c.mask for c in self.children]
        tables=[c.table(x) for c,x in zip(self.children,s)]
        n=[x.bit_count() for x in s]
        init=sum(1<<i for i,x in enumerate(s) if x)
        assert init in self.supports
        return tuple(self.saturate(init,n,tables,k)[0] for k in range(sum(n)+1))
    def saturate(self,init,n,tables,k):
        t=len(n); low=n[:]; R={init}
        allowed=set(self.supports)
        while True:
            reps=[tab[l] for tab,l in zip(tables,low)]
            cap=[x.bit_count() for x in reps]
            newR=set(R); newlow=low[:]
            for I in R:
                total=sum(cap[i] for i in range(t) if I>>i&1)
                assert total>=k
                for i in range(t):
                    if I>>i&1:
                        outside=total-cap[i]
                        newlow[i]=min(newlow[i],max(0,k-outside))
                        if outside>=k:newR.add(I^(1<<i))
                    else:
                        assert low[i]==0
                        J=I|(1<<i)
                        if J in allowed:newR.add(J)
            if newR==R and newlow==low:break
            R,low=newR,newlow
        choices=[sum(reps[i] for i in range(t) if I>>i&1) for I in R]
        return min(choices,key=lambda x:(-x.bit_count(),x)),frozenset(R),tuple(low)

def acyclic_masks(arcs):
    n=len(arcs)
    tri=[]
    for a,b,c in combinations(range(n),3):
        if ((arcs[a]>>b)&1)==((arcs[b]>>c)&1)==((arcs[c]>>a)&1):
            tri.append((1<<a)|(1<<b)|(1<<c))
    return [s for s in range(1<<n) if all(s&z!=z for z in tri)]

def expand(node):
    if node.leaf is not None:return {}
    result={}
    for c in node.children:result.update(expand(c))
    for i,c in enumerate(node.children):
        for j,d in enumerate(node.children):
            if node.arcs[i]>>j&1:
                for v in range(c.mask.bit_length()):
                    if c.mask>>v&1:result[v]=result.get(v,0)|d.mask
    return result

def arcs_from_bits(n,x):
    a=[0]*n
    for k,(i,j) in enumerate(combinations(range(n),2)):
        if x>>k&1:a[i]|=1<<j
        else:a[j]|=1<<i
    return tuple(a)

def check(root):
    n=root.mask.bit_count();assert root.mask==(1<<n)-1
    d=expand(root);a=tuple(d.get(i,0) for i in range(n));valid=acyclic_masks(a)
    count=0
    for k in range(n+1):
        rem={x for x in valid if x.bit_count()>=k}
        while rem:
            s=next(iter(rem));rem.remove(s);component=[s];q=deque([s])
            while q:
                u=q.popleft()
                for i in range(n):
                    v=u^(1<<i)
                    if v in rem:rem.remove(v);component.append(v);q.append(v)
            want=min(component,key=lambda x:(-x.bit_count(),x))
            for u in component:
                assert root.table(u)[k]==want,(a,k,u,root.table(u)[k],want)
                count+=1
    return count

def random_tree(n,rng,w=4):
    def rec(leaves):
        if len(leaves)==1:return Node(leaf=leaves[0])
        t=rng.randint(2,min(w,len(leaves)))
        cut=[0]+sorted(rng.sample(range(1,len(leaves)),t-1))+[len(leaves)]
        ch=[rec(leaves[cut[i]:cut[i+1]]) for i in range(t)]
        return Node(ch,arcs_from_bits(t,rng.randrange(1<<(t*(t-1)//2))))
    L=list(range(n));rng.shuffle(L);return rec(L)

def main():
    count=instances=0
    for n in range(2,6):
        for b in range(1<<(n*(n-1)//2)):
            count+=check(Node([Node(leaf=i) for i in range(n)],arcs_from_bits(n,b)))
            instances+=1
    rng=Random(62126)
    for n in range(2,10):
        for j in range(60):
            count+=check(random_tree(n,rng))
            instances+=1
    assert (instances,count)==(1578,336662)
    print('PASS',instances,'instances',count,'literal state/threshold comparisons',flush=True)
if __name__=='__main__':main()
