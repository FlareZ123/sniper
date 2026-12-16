#!/usr/bin/env python3
"""Exact finite checks for the additive-permutation generation proof."""
from itertools import permutations
from collections import deque

def additive(p):
    n = len(p)
    t = n // 2
    return sorted(p) == list(range(n)) and sorted(i+x-t for i,x in enumerate(p)) == list(range(n))

def comp(p,q):
    return tuple(p[x] for x in q)

def inverse(p):
    return tuple(p.index(i) for i in range(len(p)))

def shift(n,k):
    return tuple((i+k)%n for i in range(n))

def odd(p):
    return sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))%2

def group(ps):
    e=tuple(range(len(ps[0])))
    seen={e}
    todo=deque([e])
    while todo:
        g=todo.popleft()
        for p in ps:
            h=comp(p,g)
            if h not in seen:
                seen.add(h)
                todo.append(h)
    return seen

TAILS={3: [(1,2,0),(1,3,0,2),(1,3,0,4,2)],
       5: [(2,3,4,0,1),(2,3,5,0,4,1),(2,3,1,5,6,4,0),
           (2,3,1,5,6,7,0,4),(2,3,1,5,6,8,0,7,4)]}

def block(n,b,v):
    a=b//2
    L,s=divmod(n//2-a,b)
    L*=b
    assert L>=b
    p=tuple((x+a)%b for x in range(b))
    q=tuple(((2*x+a)%b if b==5 else (x+2)%b) for x in range(b))
    return tuple(
        L+s+b*(i//b)+(q if v and i<b else p)[i%b] if i<L else
        2*L+s+TAILS[b][s][i-L] if i<L+b+s else
        b*((i-L-b-s)//b)+p[(i-L-b-s)%b] if i<2*L+b+s else
        L+i-(2*L+b+s)
        for i in range(n))

def main():
    for n,expected in [(1,1),(3,3),(5,20)]:
        ps=[p for p in permutations(range(n)) if additive(p)]
        G=group(ps)
        assert len(G)==expected
        if n==5:
            assert G=={tuple((a*x+b)%5 for x in range(5)) for a in range(1,5) for b in range(5)}
        print("small",n,len(ps),len(G))
    ps7=[(3,5,2,6,4,0,1),(5,3,1,6,4,2,0),
         (3,6,4,1,5,0,2),(5,6,1,3,0,4,2)]
    g=tuple(range(7))
    for p in ps7:
        assert additive(p)
        g=comp(p,g)
    assert g==(1,0,2,3,4,5,6)
    for p in [(4,5,6,8,1,7,3,0,2),(5,6,4,7,9,10,8,1,3,0,2),
              (6,7,5,8,10,11,12,2,9,1,3,4,0)]:
        assert additive(p) and odd(p)
    blocks=0
    for b in (3,5):
        for n in range(3*b,1002,2):
            a=n//2
            L=b*((a-b//2)//b)
            s=(a-b//2)%b
            P,Q=block(n,b,0),block(n,b,1)
            assert additive(P) and additive(Q) and additive(shift(n,a))
            g=comp(P,inverse(Q))
            g=comp(shift(n,-L-s),comp(g,shift(n,L+s)))
            if b==3:
                assert g==(2,0,1)+tuple(range(3,n))
            else:
                assert g==(1,4,2,0,3)+tuple(range(5,n))
                h=comp(shift(n,4),comp(g,shift(n,-4)))
                comm=comp(g,comp(h,comp(inverse(g),inverse(h))))
                assert comm==(0,1,2,5,3,4)+tuple(range(6,n))
            blocks+=1
    print("PASS",blocks,"block pairs; all small certificates")
if __name__=="__main__":
    main()
