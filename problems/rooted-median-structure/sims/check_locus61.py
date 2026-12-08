#!/usr/bin/env python3
"""Exact finite diagnostics for the universal medico-locus construction.
The proofs are analytic; these tests check the literal set-family formulas.
"""
from itertools import combinations

def maj(a,b,c):
    return (a&b)|(a&c)|(b&c)

def roots(F):
    pairs=list(combinations(sorted(F),2))
    return {r for r in F if all(maj(r,x,y) in F for x,y in pairs)}

def iso(F):
    for x in F:
        for y in F:
            diff=x^y
            if not diff: continue
            while diff:
                bit=diff&-diff
                if x^bit in F: break
                diff-=bit
            else: return False
    return True

def meet_closed(F):
    return all(x&y in F for x,y in combinations(F,2))

def majority_closed(F):
    return roots(F)==F

def cyclic(r, punctured=False):
    """Base cube (optionally minus its top), tagged implication slices."""
    base=set(range((1<<r)-int(punctured)))
    F=set(base)
    for i in range(r):
        j=(i+1)%r
        F|={a|(1<<(r+i)) for a in base if not(a>>i&1) or (a>>j&1)}
    return F

H=cyclic(3,True)
assert H=={0,1,2,3,4,5,6,8,10,11,12,14,16,17,20,21,22,32,33,34,35,37}
assert roots(H)=={0} and iso(H) and meet_closed(H)
assert 1 in H

def attach(F, edge_bit, fresh):
    """Glue unique-root H along 0--edge_bit; five fresh coordinates."""
    assert edge_bit in F and 0 in F
    old=set(F)
    def lift(x):
        return (edge_bit if x&1 else 0)|((x>>1)<<fresh)
    old.update(map(lift,H))
    return old,fresh+5

def realize(N,n):
    """N majority-closed, 0 in N. Realize exact labels on first n bits."""
    assert 0 in N and majority_closed(N)
    full=set(range(1<<n))
    F=set(full)
    bad=[]
    for i in range(n):
        for j in range(i+1,n):
            mask=(1<<i)|(1<<j)
            seen={x&mask for x in N}
            # Unary constant coordinates are handled by attached gadgets.
            if not any(x>>i&1 for x in N) or not any(x>>j&1 for x in N):
                continue
            for a in (1<<i,1<<j,mask):
                if a not in seen:
                    bad.append((mask,a))
    for k,(mask,a) in enumerate(bad):
        F|={x|(1<<(n+k)) for x in full if x&mask!=a}
    fresh=n+len(bad)
    kill=[1<<(n+k) for k in range(len(bad))]
    kill.extend(1<<i for i in range(n) if not any(x>>i&1 for x in N))
    for bit in kill:
        F,fresh=attach(F,bit,fresh)
    return F

if __name__=='__main__':
    for r in range(2,7):
        F=cyclic(r)
        assert meet_closed(F) and iso(F) and roots(F)=={0,(1<<r)-1}, r
    for n in range(4):
        count=0
        for mask in range(1,1<<(1<<n),2):
            N={i for i in range(1<<n) if mask>>i&1}
            if not majority_closed(N): continue
            F=realize(N,n)
            assert meet_closed(F) and iso(F) and roots(F)==N,(N,F,roots(F))
            count+=1
        print(f'n={n}: all {count} majority-closed families containing 0 PASS')
    print('Unique medico gadget and arbitrary-distance examples r=2..6 PASS')
