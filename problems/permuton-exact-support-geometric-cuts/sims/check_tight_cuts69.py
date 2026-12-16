"""Exhaustive finite test of the tight-cut code decomposition (unit marginals)."""
from itertools import permutations
from collections import Counter


def run(n):
    allbits=(1<<n)-1
    ps=[tuple(1<<j for j in p) for p in permutations(range(n))]
    feasible=0
    checked_arcs=0
    for mask in range(1<<(n*n)):
        rows=[(mask>>(i*n))&allbits for i in range(n)]
        matches=[p for p in ps if all(rows[i]&p[i] for i in range(n))]
        nei=[0]*(1<<n)
        for a in range(1,1<<n):
            b=a&-a
            nei[a]=nei[a^b]|rows[b.bit_length()-1]
        hall=all(nei[a].bit_count()>=a.bit_count() for a in range(1<<n))
        assert hall==bool(matches),(n,mask,'Hall')
        if not hall:
            continue
        feasible+=1
        cuts=[(a,nei[a]) for a in range(1<<n) if nei[a].bit_count()==a.bit_count()]
        xc=[tuple(bool(a>>i&1) for a,b in cuts) for i in range(n)]
        yc=[tuple(bool(b>>j&1) for a,b in cuts) for j in range(n)]
        assert Counter(xc)==Counter(yc),(n,mask,'paired masses')
        active=[0]*n
        for p in matches:
            for i,jbit in enumerate(p): active[i]|=jbit
        for i in range(n):
            for j in range(n):
                allowed=bool(rows[i]>>j&1)
                pred=allowed and xc[i]==yc[j]
                assert pred==bool(active[i]>>j&1),(n,mask,i,j,'active code')
                checked_arcs+=allowed
        for code in set(xc):
            xs=[i for i in range(n) if xc[i]==code]
            ys=sum(1<<j for j in range(n) if yc[j]==code)
            for a in range(1,(1<<len(xs))-1):
                aa=sum(1<<i for k,i in enumerate(xs) if a>>k&1)
                assert (nei[aa]&ys).bit_count()>a.bit_count(),(n,mask,'strict block')
    return feasible,checked_arcs


if __name__=='__main__':
    for n in range(1,5):
        f,a=run(n)
        print(f'n={n}: feasible={f}, allowed_arcs={a}, PASS',flush=True)
