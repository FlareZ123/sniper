"""Independent exact ideal-DP check of set-valued P-partition psi coefficients.
Uses only the Python standard library. The direct side enumerates set assignments
vertex-by-vertex, then uses a signed last-part inversion, not the LW formula.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations
from functools import lru_cache
from math import comb
import random


def subsets(bits):
    s = bits
    while True:
        yield s
        if s == 0:
            break
        s = (s - 1) & bits


def closure(n, edges):
    r = set(edges)
    for k in range(n):
        for i in range(k):
            if (i, k) in r:
                for j in range(k + 1, n):
                    if (k, j) in r:
                        r.add((i, j))
    # The input may be arbitrary topological edges, not necessarily covers.
    return frozenset(r)


def covers_of(n, r):
    return tuple((u, v) for u, v in sorted(r)
                 if not any((u, z) in r and (z, v) in r for z in range(n)))


def direct_monomials(n, covers, labels, N):
    """Independent enumeration by vertex, in a topological ordering."""
    pred = [[] for _ in range(n)]
    for u, v in covers:
        pred[v].append((u, int(labels[u] > labels[v])))
    out = Counter()
    for k in range(1, N + 1):
        max_used = [0] * n
        col = [0] * k

        def visit(v, rem):
            if v == n:
                if rem == 0 and min(col) > 0:
                    out[tuple(col)] += 1
                return
            if sum(x == 0 for x in col) > rem:
                return
            lower = max((max_used[u] + strict for u, strict in pred[v]), default=0)
            if lower >= k:
                return
            for s in range(max(1, rem - (n-v-1)*k), min(k-lower, rem-(n-v-1))+1):
                for vals in combinations(range(lower,k),s):
                    max_used[v] = vals[-1]
                    for i in vals:
                        col[i] += 1
                    visit(v+1,rem-s)
                    for i in vals:
                        col[i] -= 1
        visit(0,N)
    return out


def last_part_inverse(monomials):
    """Exact inverse: each block of beta contributes (-1)^(len-1)*last."""
    out = defaultdict(int)
    for beta, c in monomials.items():
        for mask in range(1 << (len(beta)-1)):
            alpha=[]
            s=0
            wt=c
            for j,b in enumerate(beta):
                s += b
                if j==len(beta)-1 or mask>>j&1:
                    alpha.append(s)
                    s=0
                    wt*=b
                else:
                    wt=-wt
            out[tuple(alpha)]+=wt
    return {a:c for a,c in out.items() if c}


class IdealDP:
    def __init__(self,n,r,covers,labels):
        self.n=n
        self.full=(1<<n)-1
        p=[0]*n
        s=[0]*n
        for u,v in r:
            p[v]|=1<<u
            s[u]|=1<<v
        # Enumerate ideals, rather than all subsets. The list is output-sensitive.
        ideals={0}
        todo=[0]
        while todo:
            i=todo.pop()
            for v in range(n):
                if not(i>>v&1) and not(p[v]&~i):
                    j=i|(1<<v)
                    if j not in ideals:
                        ideals.add(j);todo.append(j)
        self.ideals=sorted(ideals)
        self.maximal={i:sum(1<<v for v in range(n) if i>>v&1 and not(s[v]&i)) for i in ideals}
        self.info={}
        self.next={}
        for i in self.ideals:
            trans=[]
            for j in self.ideals:
                if i&~j:
                    continue
                new=j&~i
                terms=[]
                for t in subsets(self.maximal[i]):
                    b=new|t
                    if not b:
                        continue
                    if b not in self.info:
                        # This check is not needed for DP: theorem guarantees convexity.
                        assert all(not ((p[v]&b) and (s[v]&b) and not(b>>v&1)) for v in range(n))
                        w=d=0
                        for u,v in covers:
                            if (b>>u&1) and (b>>v&1):
                                if labels[u]<labels[v]:
                                    w|=1<<v
                                else:
                                    d|=1<<u
                        c=b.bit_count()
                        self.info[b]=None if w&d or (b&~(w|d)).bit_count()!=1 else (c,c-w.bit_count(),d.bit_count())
                    if self.info[b] is not None:
                        terms.append(self.info[b])
                if terms:
                    trans.append((j,tuple(terms)))
            self.next[i]=trans

    def coefficient(self,alpha):
        a={0:1}
        for part in alpha:
            b=defaultdict(int)
            for i,coef in a.items():
                for j,terms in self.next[i]:
                    weight=0
                    for c,h,d in terms:
                        if part>=c:
                            weight+=(-1)**(part-c+d)*comb(part-c+h-1,h-1)
                    if weight:
                        b[j]+=coef*weight
            a={j:c for j,c in b.items() if c}
        return a.get(self.full,0)


@lru_cache(None)
def compositions(n):
    if n==0:
        return ((),)
    return tuple((a,)+b for a in range(1,n+1) for b in compositions(n-a))


def chain_formula(n,alpha):
    tail={0:1}
    for a in alpha[1:]:
        new=defaultdict(int,tail)
        for s,c in tail.items():
            if s+a<n:
                new[s+a]-=c
        tail=dict(new)
    return (-1)**(sum(alpha)-n-len(alpha)+1)*sum(c for s,c in tail.items() if 1<=n-s<=alpha[0])


def main():
    rng=random.Random(327033)
    cases=terms=0
    for n in range(1,6):
        poss=list(combinations(range(n),2))
        if n<=3:
            rs={closure(n,[e for j,e in enumerate(poss) if mask>>j&1]) for mask in range(1<<len(poss))}
        else:
            rs={closure(n,[e for e in poss if rng.random()<p]) for p in (0.15,0.35,0.65,0.85) for _ in range(7)}
        for r in sorted(rs,key=lambda r:sorted(r)):
            covers=covers_of(n,r)
            if n<=3:
                labs=list(permutations(range(n)))
            else:
                labs=[tuple(rng.sample(range(n),n)) for _ in range(2)]
            for labels in labs:
                dp=IdealDP(n,r,covers,labels)
                for N in range(n,min(n+2,7)+1):
                    mon=direct_monomials(n,covers,labels,N)
                    exact=last_part_inverse(mon)
                    for a in compositions(N):
                        actual=dp.coefficient(a)
                        assert actual==exact.get(a,0),(n,r,labels,N,a,actual,exact.get(a,0))
                        terms+=1
                    cases+=1
        print('n',n,'cases',cases,'terms',terms,flush=True)
    chain_checks=0
    for n in range(1,14):
        r=closure(n,[(i,i+1) for i in range(n-1)])
        dp=IdealDP(n,r,covers_of(n,r),tuple(range(n)))
        for _ in range(250):
            k=rng.randrange(1,11)
            a=tuple(rng.randrange(1,2*n+2) for _ in range(k))
            assert dp.coefficient(a)==chain_formula(n,a),(n,a)
            chain_checks+=1
    print('PASS',cases,terms,'chain',chain_checks,flush=True)

if __name__=='__main__':
    main()
