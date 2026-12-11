from fractions import Fraction
from itertools import permutations, combinations
from functools import lru_cache
from collections import defaultdict

def posets(n):
    edges=list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        down=[1<<i for i in range(n)]
        for k,(i,j) in enumerate(edges):
            if mask>>k&1: down[j]|=1<<i
        # All naturally labeled posets; reject nontransitive relations.
        if any((down[i]&~down[j]) for i,j in edges if down[j]>>i&1):continue
        yield down

def check(n,down,w):
    full=(1<<n)-1
    weight=[sum(w[i] for i in range(n) if m>>i&1) for m in range(1<<n)]
    ups=[sum(1<<j for j in range(n) if down[j]>>i&1) for i in range(n)]
    @lru_cache(None)
    def moment(S):
        if not S:return Fraction(1)
        U=0
        for x in range(n):
            if S>>x&1:U|=down[x]
        return sum(Fraction(w[x],weight[U])*moment(S^(1<<x)) for x in range(n)
                   if S>>x&1 and (ups[x]&S)==1<<x)
    rootlaw=defaultdict(Fraction); partlaw=defaultdict(Fraction)
    for p in permutations(range(n)):
        prob=Fraction(1); remaining=full
        for x in p:
            prob*=Fraction(w[x],weight[remaining]);remaining^=1<<x
        rank={x:j for j,x in enumerate(p)}
        roots=[min((y for y in range(n) if down[x]>>y&1),key=rank.__getitem__) for x in range(n)]
        R=sum(1<<x for x in range(n) if roots[x]==x)
        rootlaw[R]+=prob
        # Principal upset peeling independently, not using the direct root map.
        parts=[]; rem=full
        for x in p:
            if rem>>x&1:
                C=ups[x]&rem;parts.append((x,C));rem^=C
        assert rem==0
        assert all(roots[y]==x for x,C in parts for y in range(n) if C>>y&1)
        partlaw[tuple(parts)]+=prob
    assert sum(rootlaw.values())==1
    for parts,pr in partlaw.items():
        rem=full; q=Fraction(1)
        for x,C in parts:
            q*=Fraction(w[x],weight[rem]);assert C==ups[x]&rem;rem^=C
        assert q==pr
    for S in range(1<<n):
        pr=sum(p for R,p in rootlaw.items() if R&S==S)
        assert pr==moment(S)
        prod=Fraction(1)
        for x in range(n):
            if S>>x&1:prod*=Fraction(w[x],weight[down[x]])
        assert pr>=prod
    for x,y in combinations(range(n),2):
        px=Fraction(w[x],weight[down[x]]);py=Fraction(w[y],weight[down[y]])
        if down[y]>>x&1:
            expected=px*py
        else:
            expected=px*py*(1+Fraction(weight[down[x]&down[y]],weight[down[x]|down[y]]))
        assert moment((1<<x)|(1<<y))==expected
    return len(rootlaw),len(partlaw)

if __name__=='__main__':
    pcount=cases=perms=checks=parts=0
    import math
    for n in range(1,6):
        for d in posets(n):
            pcount+=1
            for w in ([1]*n,list(range(1,n+1))):
                _,a=check(n,d,w);cases+=1;perms+=math.factorial(n);checks+=1<<n;parts+=a
    print('PASS',pcount,'posets',cases,'weighted cases',perms,'permutations',checks,'joint moments',parts,'partition probabilities')
