"""Recursive exact SCC counts for hybrid interval reconfiguration on pure modules."""
from itertools import product,combinations
from functools import lru_cache
from random import Random
from check_blowup_scc import acyclic,scc,quotient_from_bits

class Node:
    def __init__(self,children=(),q=()):
        self.children=tuple(children);self.q=tuple(q)
        if not children:
            self.n=self.alpha=1;self.pure=True;self.a=(0,)
        else:
            self.n=sum(c.n for c in children);self.sup=[s for s in range(1<<len(q)) if acyclic(q,s)]
            maxsup=[s for s in self.sup if not any(s!=t and s&t==s for t in self.sup)]
            w=[sum(c.alpha for i,c in enumerate(children) if s>>i&1) for s in maxsup]
            self.alpha=max(w);self.pure=all(c.pure for c in children) and len(set(w))==1
            self.a=self.expand()
    def expand(self):
        o=[0]
        for c in self.children:o.append(o[-1]+c.n)
        a=[]
        for i,c in enumerate(self.children):
            ext=sum(((1<<d.n)-1)<<o[j] for j,d in enumerate(self.children) if self.q[i]>>j&1)
            a.extend((x<<o[i])|ext for x in c.a)
        return tuple(a)
    @lru_cache(None)
    def components(self,L,U):
        if not self.children:
            return int(L<=min(U,1))
        assert all(c.pure for c in self.children)
        q=self.q;cap=[c.alpha for c in self.children];sup=set(self.sup)
        V={c for c in product(*(range(a+1) for a in cap)) if L<=sum(c)<=U and sum(1<<i for i,x in enumerate(c) if x) in sup}
        def edges(c):
            for i in range(len(q)):
                for delta in (-1,1):
                    d=list(c);d[i]+=delta;d=tuple(d)
                    if d in V:yield d
                if c[i]:
                    for j in range(len(q)):
                        if q[i]>>j&1:
                            d=list(c);d[i]-=1;d[j]+=1;d=tuple(d)
                            if d in V:yield d
        ans=0
        for C in scc(V,edges):
            r=1
            for i,child in enumerate(self.children):
                lo=min(c[i] for c in C);hi=max(c[i] for c in C)
                r*=child.components(lo,hi)
            ans+=r
        return ans

def literal(a,L,U):
    V={x for x in range(1<<len(a)) if L<=x.bit_count()<=U and acyclic(a,x)}
    def edges(x):
        for i in range(len(a)):
            y=x^(1<<i)
            if y in V:yield y
            if x>>i&1:
                d=a[i]&~x
                while d:
                    b=d&-d;d-=b;y=x^(1<<i)^b
                    if y in V:yield y
    return len(scc(V,edges))

def pure_literal(a):
    V={x for x in range(1<<len(a)) if acyclic(a,x)}
    return len({x.bit_count() for x in V if all(x>>i&1 or x|(1<<i) not in V for i in range(len(a)))})==1

def check(t):
    assert t.pure==pure_literal(t.a)
    n=0
    for L in range(t.alpha+2):
        for U in range(L,t.alpha+2):
            p=t.components(L,U);q=literal(t.a,L,U);assert p==q,(t.a,L,U,p,q);n+=1
    return n

def tree(n,R,require_pure=False):
    if n==1:return Node()
    while True:
        q=R.randint(2,min(n,4));p=[0]+sorted(R.sample(range(1,n),q-1))+[n]
        ch=[tree(b-a,R,True) for a,b in zip(p,p[1:])]
        Q=quotient_from_bits(q,R.randrange(1<<(q*(q-1)//2)))
        t=Node(ch,Q)
        if t.pure or not require_pure:return t

def main():
    R=Random(625122026);instances=checks=0
    for n in range(2,10):
        for j in range(45):
            t=tree(n,R);checks+=check(t);instances+=1
    assert (instances,checks)==(360,11306)
    print('PASS',instances,'instances',checks,'interval/SCC comparisons',flush=True)
if __name__=='__main__':main()
