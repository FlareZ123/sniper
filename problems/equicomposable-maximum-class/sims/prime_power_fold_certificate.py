#!/usr/bin/env python3
"""Uniform certificates for p^a*q (a=3,4,5) and p^2*q^2.

p,q distinct odd primes; order p^i*q^j encoded by (i,j). No numeric prime cap.
All tests are necessary conditions or reductions to strictly smaller divisors.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb


def support_partitions(exps, k):
    orders = tuple(o for o in product(*(range(e+1) for e in exps)) if any(o))
    N = len(orders)

    def bits(m):
        while m:
            b = m & -m
            yield b.bit_length()-1
            m ^= b

    @lru_cache(None)
    def decode(m):
        return tuple(orders[i] for i in bits(m))

    def connected(B):
        axes = [{i for i, a in enumerate(o) if a} for o in B]
        reached, pending = set(axes[0]), axes[1:]
        while pending:
            new = [s for s in pending if not (s & reached)]
            if len(new) == len(pending):
                return False
            for s in pending:
                if s & reached:
                    reached |= s
            pending = new
        return True

    possible = {}
    for i, a in enumerate(orders):
        for j, b in enumerate(orders):
            c = [[max(x,y)] if x != y else range(x+1) for x,y in zip(a,b)]
            possible[i,j] = sum(1 << l for l,o in enumerate(orders)
                                if all(t in s for t,s in zip(o,c)))

    @lru_cache(None)
    def pair(A, B):
        # Pure prime-power singleton forces companions on a nonzero slice.
        for C,D in ((A,B),(B,A)):
            if C.bit_count() != 1:
                continue
            o = decode(C)[0]
            axes = [i for i,a in enumerate(o) if a]
            if len(axes) != 1:
                continue
            h = axes[0]
            for w in decode(D):
                if w[h] == 0 and not any(1 <= v[h] <= o[h] and v[1-h] == w[1-h]
                                          for v in decode(D)):
                    return -1
        U = 0
        for i in bits(A):
            for j in bits(B):
                U |= possible[i,j]
        if not U & (A|B):
            return -1
        return (0 if U&B else 1) + (0 if U&A else 2)

    # Each selected block is nonempty; leave all unselected orders unused.
    candidates = [[] for _ in orders]
    for b in range(1,1<<N):
        if b.bit_count() <= N-k+1 and connected(decode(b)):
            candidates[(b&-b).bit_length()-1].append(b)

    def dfs(remaining, blocks, arcs):
        need = k-len(blocks)
        if need == 0:
            yield tuple(decode(b) for b in blocks)
            return
        if remaining.bit_count() < need:
            return
        i = (remaining&-remaining).bit_length()-1
        if remaining.bit_count() > need:
            yield from dfs(remaining^(1<<i),blocks,arcs)
        for b in candidates[i]:
            if b&remaining != b or (remaining^b).bit_count() < need-1:
                continue
            bigger,smaller = [],[]
            for j,a in enumerate(blocks):
                f = pair(a,b)
                if f < 0:
                    break
                if f&1:
                    bigger.append(j)  # deg a > deg b
                if f&2:
                    smaller.append(j)
            else:
                # arcs[j] is transitive descendant bitset for strict degree edges.
                if any(s==t or (arcs[s]>>t)&1 for s in smaller for t in bigger):
                    continue
                m = len(blocks)
                descendants = sum(1<<s for s in smaller)
                for s in smaller:
                    descendants |= arcs[s]
                new_arcs = list(arcs)+[descendants]
                for j in range(m):
                    if j in bigger or any((arcs[j]>>t)&1 for t in bigger):
                        new_arcs[j] |= (1<<m)|descendants
                yield from dfs(remaining^b,blocks+[b],new_arcs)

    yield from dfs((1<<N)-1,[],[])


def actual_assignments(blocks, orders):
    unused = sorted(set(orders)-set(sum(blocks,())))
    for owners in product(range(len(blocks)+1),repeat=len(unused)):
        actual = [list(b) for b in blocks]+[[]]
        for o,j in zip(unused,owners):
            actual[j].append(o)
        yield actual


def split_top(actual, exps, h):
    e = exps[h]
    return all(not any(o[h]==e and w[h]<e and o[1-h]==w[1-h]
                       for o in B for w in B) for B in actual)


def interleaves(B, orders, exps):
    return any(set(B)=={o for o in orders if all(x<=y for x,y in zip(o,d))}
               for d in orders if d!=exps)


def elementary_geometry(blocks,actual):
    for j,B in enumerate(actual[:-1]):
        # D=Phi_(p^i)*Phi_(p^i q) is S_p(z^(p^(i-1)q)); both orders active.
        if len(B)==2 and B[0][0]==B[1][0]>0 and len(blocks[j])==1:
            return 'paired-geometric'
    for j,B in enumerate(actual[:-1]):
        if len(B)!=1 or B[0][1] or B[0][0]<2:
            continue
        i=B[0][0]
        for h,C in enumerate(blocks):
            if h!=j and any(y==1 and x<i for x,y in C) and (i,1) not in C:
                return 'low-component'
    return None


# Exact elementary polynomial sign certificates for p>=3, t=q-1>=2.
def add(a,b):
    return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
                 for i in range(max(len(a),len(b))))


def neg(a):
    return tuple(-x for x in a)


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return tuple(c)


def shift3(a):
    return tuple(sum(a[j]*comb(j,i)*3**(j-i) for j in range(i,len(a)))
                 for i in range(len(a)))


def nonpos(a):
    return all(x<=0 for x in shift3(a))


def positive(a):
    c=shift3(a)
    return c[0]>0 and all(x>=0 for x in c)


def degree(B):
    v=[(0,),(0,)]
    for x,y in B:
        phi=(1,) if not x else (0,)*(x-1)+(-1,1)
        v[y]=add(v[y],phi)
    return tuple(v)


def possible_orders(a,b):
    return set(product(*([max(x,y)] if x!=y else range(x+1) for x,y in zip(a,b))))


def degree_reject(blocks):
    inequalities=[]
    for B in blocks:
        missed=[]
        for C in blocks:
            if C!=B:
                U=set().union(*(possible_orders(a,b) for a in B for b in C))
                missed.extend(set(C)-U)
        # Each missed individual order divides the numerator, plus the root 1.
        inequalities.append(tuple(add(a,neg(b)) for a,b in zip(degree(B),degree(missed))))
    for A,B in inequalities:
        if nonpos(A) and nonpos(B):
            return True
        if nonpos(B) and nonpos(add(A,add(B,B))):
            return True  # A+tB <= A+2B <= 0
    for (A,B),(C,D) in product(inequalities,repeat=2):
        # Positive linear combination eliminates t.
        if positive(B) and positive(neg(D)) and nonpos(add(mul(A,neg(D)),mul(C,B))):
            return True
    return False


def q_slice_reject(blocks,actual):
    for i,B in enumerate(actual[:-1]):
        if len(B)!=2 or B[0][0]!=B[1][0] or B[0][0]==0:
            continue
        h=B[0][0]
        for j,C in enumerate(blocks):
            if j==i or any(y for x,y in C):
                continue
            M=max(x for x,y in C)
            if M<=h:
                continue
            if any(k not in (i,j) and all(y and x<M for x,y in D)
                   for k,D in enumerate(blocks)):
                return True
    return False


def certify(exps):
    k=sum(exps)+1
    orders=tuple(o for o in product(*(range(e+1) for e in exps)) if any(o))
    stats=Counter()
    for blocks in support_partitions(exps,k):
        stats['spectral']+=1
        for actual in actual_assignments(blocks,orders):
            stats['actual']+=1
            if split_top(actual,exps,0):
                stats['p-top-fold']+=1
            elif any(interleaves(B,orders,exps) for B in actual[:-1]):
                stats['geometric-interleave']+=1
            elif split_top(actual,exps,1):
                stats['q-top-fold']+=1
            elif exps[1]==1:
                reason=elementary_geometry(blocks,actual)
                if reason:
                    stats[reason]+=1
                elif degree_reject(blocks):
                    stats['degree']+=1
                elif q_slice_reject(blocks,actual):
                    stats['q-slice']+=1
                else:
                    stats['unresolved']+=1
            else:
                stats['unresolved']+=1
    print(exps,dict(sorted(stats.items())))
    assert stats['unresolved']==0
    assert stats['actual']==sum(v for k,v in stats.items() if k not in ('actual','spectral'))
    return stats


if __name__=='__main__':
    for e in ((3,1),(4,1),(5,1),(2,2)):
        certify(e)
    print('PASS: all prime pairs covered; no numerical cutoff.')
