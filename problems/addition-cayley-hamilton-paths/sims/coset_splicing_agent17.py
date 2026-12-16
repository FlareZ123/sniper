#!/usr/bin/env python3
"""Exact diagnostics for the coset-splicing Hamilton path construction."""
from itertools import product, combinations
from math import gcd
from random import Random


def construct(moduli, sums):
    z = tuple(0 for _ in moduli)
    add = lambda x, y: tuple((a+b)%m for a,b,m in zip(x,y,moduli))
    neg = lambda x: tuple((-a)%m for a,m in zip(x,moduli))
    sub = lambda x,y: add(x,neg(y))
    G = set(product(*(range(m) for m in moduli)))
    S = set(sums)
    assert S and S <= G
    H2 = {add(x,x) for x in G}
    # Haar path with fixed plus start. T contains zero.
    def build(T, first=None, want_sum=False):
        H = {z}
        Q = [(0,z),(1,z)]
        P = [z]
        if first is not None:
            T = [first] + [t for t in sorted(T) if t != first]
        else:
            T = sorted(T)
        for b in T:
            if b in H:
                continue
            reps = [z]
            x = b
            while x not in H:
                reps.append(x)
                x = add(x,b)
            d = len(reps)
            old = Q
            Q = []
            v = z
            for _ in range(d):
                Q.extend((tag, add(w,v) if tag == 0 else sub(w,v)) for tag,w in old)
                v = sub(b,Q[-1][1])
            if want_sum:
                if d % 2 == 0:
                    assert H == {z}
                    P = [w for k in range(1,d//2+1) for w in (reps[k],neg(reps[k]))][:d-1]
                    P.insert(0,z)
                else:
                    for _ in range((d-1)//2):
                        v = sub(b,P[-1])
                        P.extend(add(w,v) if tag == 0 else sub(w,v) for tag,w in old)
            H = {add(h,r) for h in H for r in reps}
            assert len(Q)==2*len(H) and len(set(Q))==len(Q)
            assert all(t != u and add(x,y) in T for (t,x),(u,y) in zip(Q,Q[1:]))
            if want_sum:
                assert len(P)==len(H) and set(P)==H
                assert all(add(x,y) in T for x,y in zip(P,P[1:]))
        return H,Q,P

    if len(G) % 2 and S:
        s0 = min(S)
        c = next(x for x in G if add(x,x)==s0)
        T = {sub(s,s0) for s in S}
        H,Q,P = build(T,want_sum=True)
        if H!=G:
            return None
        result=[add(x,c) for x in P]
    elif len(H2)*2==len(G):
        # Unique involution. If S is wholly outside 2G, use the Haar graph on 2G.
        inside = S & H2
        if not inside:
            s0=min(S)
            T={sub(s,s0) for s in S}
            H,Q,P=build(T)
            if H!=H2:
                return None
            result=[w if tag==0 else add(s0,w) for tag,w in Q]
        else:
            s0=min(inside)
            c=next(x for x in G if add(x,x)==s0)
            T={sub(s,s0) for s in S}
            outside=T-H2
            if not outside:
                return None
            H,Q,P=build(T,first=min(outside),want_sum=True)
            if H!=G:
                return None
            result=[add(x,c) for x in P]
    else:
        raise ValueError('outside the theorem')
    assert len(result)==len(G) and set(result)==G
    assert all(x!=y and add(x,y) in S for x,y in zip(result,result[1:]))
    return result


def connected(moduli,S):
    G=set(product(*(range(m) for m in moduli)))
    start=next(iter(G)); seen={start}; queue=[start]
    for x in queue:
        for s in S:
            y=tuple((a-b)%m for a,b,m in zip(s,x,moduli))
            if y not in seen:
                seen.add(y);queue.append(y)
    return seen==G


def check(moduli,S):
    c=connected(moduli,S)
    p=construct(moduli,S)
    assert c==(p is not None),(moduli,S,c,p)
    return int(c)


def main():
    cases=hits=0
    for n in range(2,15):
        G=[(x,) for x in range(n)]
        for k in range(1,n+1):
            for S in combinations(G,k):
                cases+=1;hits+=check((n,),S)
    print('all subsets cyclic n=2..14:',cases,'connected',hits)
    cases=hits=0
    for n in range(3,202,2):
        for a,b in combinations(range(1,n),2):
            if gcd(gcd(n,a),b)!=1 or gcd(n,a)==1 or gcd(n,b)==1 or gcd(n,b-a)==1:
                continue
            cases+=1;hits+=check((n,),[(0,),(a,),(b,)])
    print('normalized hard triples odd n<=201, no generating difference:',cases,'connected',hits)
    rng=Random(170418)
    cases=hits=0
    for moduli in [(3,3),(3,5),(3,9),(5,5),(3,3,3),(3,5,7),(2,3,3),(4,3,3),(8,3,5),(2,5,5),(3,7,9)]:
        G=list(product(*(range(m) for m in moduli)))
        for _ in range(250):
            S=rng.sample(G,rng.randint(1,min(9,len(G))))
            cases+=1;hits+=check(moduli,S)
    print('noncyclic random odd / unique-involution groups:',cases,'connected',hits)
    for n in [2,3,4,8,15,45,105,210,315,420,1001,2025]:
        for _ in range(10):
            S=[(x,) for x in rng.sample(range(n),rng.randint(1,min(12,n)))]
            check((n,),S)
    print('large random cyclic: 120 cases PASS')


if __name__=='__main__':
    main()
