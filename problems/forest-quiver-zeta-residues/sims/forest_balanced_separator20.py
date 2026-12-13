#!/usr/bin/env python3
"""Independent exact support-ideal recursion for the balanced separator theorem.
No external dependencies. Diagnostics only; the general proof is analytic.
"""
from functools import lru_cache
from random import Random
from math import isqrt


def prime(p):
    return p >= 2 and all(p % a for a in range(2, isqrt(p)+1))


def factors(n):
    out = []
    a = 2
    while a*a <= n:
        if n % a == 0:
            out.append(a)
            while n % a == 0:
                n //= a
        a += 1
    return out + ([n] if n > 1 else [])


def split_root(K):
    p = K+1
    while not prime(p):
        p += K
    fac = factors(K)
    for a in range(2, p):
        x = pow(a, (p-1)//K, p)
        if all(pow(x, K//b, p) != 1 for b in fac):
            assert pow(x, K, p) == 1
            return p, x
    raise AssertionError('no primitive root')


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length()-1
        mask ^= b


def partition(n, k, rng):
    assert n >= k >= 1
    cuts = sorted(rng.sample(range(1, n), k-1))
    return [b-a for a,b in zip([0]+cuts, cuts+[n])]


def generate(d, rank, rng):
    # The inward degree-two separator is vertex 0; vertices 1 and 2 are
    # its two parents. Other internal vertices form small random trees.
    # d and d+1 sink leaves on the two sides, enough adjacent to the parents.
    L = 2*d+1
    u = rng.randrange(15, 50)
    M = 9*u
    A = 3*u
    S = 3*u
    while True:
        leafw = partition(S, L, rng)
        w = max(leafw)
        if w < A-4:
            break
    nc = rng.randrange(w+1, A-2)
    R = A-nc
    nleft = rng.randrange(1, min(3,d)+1)
    nright = rng.randrange(1, min(3,d+1,R)+1)
    weights = [nc]+partition(A,nleft,rng)+partition(R,nright,rng)
    left = list(range(1,nleft+1))
    right = list(range(nleft+1,nleft+nright+1))
    lp,rp = left[0],right[0]
    arcs = [(lp,0),(rp,0)]
    for side in [left,right]:
        for i in range(1,len(side)):
            a,b = rng.choice(side[:i]),side[i]
            arcs.append((a,b) if rng.randrange(2) else (b,a))
    ninternal = len(weights)
    # At least one new leaf on every nonparent internal vertex of
    # undirected degree one, preserving precisely the intended L leaves.
    def attach(side, count):
        deg = {v:sum(v in e for e in arcs) for v in side}
        pending = [v for v in side[1:] if deg[v] == 1]
        # Put the remainder at the parent, maximizing guaranteed components.
        assert len(pending) < count
        return pending+[side[0]]*(count-len(pending))
    parents = attach(left,d)+attach(right,d+1)
    dl = parents[:d].count(lp)
    dr = parents[d:].count(rp)
    assert dl+dr+(dl<d)+(dr<d+1) >= d+2
    for pa,w0 in zip(parents,leafw):
        arcs.append((pa,len(weights)))
        weights.append(w0)
    assert sum(weights)==M and sum(leafw)==S
    return weights,arcs,ninternal,left,right,rank


def check(weights, arcs, ninternal, left, right, rank):
    N=len(weights); full=(1<<N)-1
    adj=[0]*N; out=[0]*N
    for a,b in arcs:
        adj[a]|=1<<b; adj[b]|=1<<a; out[a]+=1
    M=sum(weights); r=rank-1; L=N-ninternal; S=sum(weights[ninternal:]); K=((r*(L-1)-1)*M+S)//2
    assert 2*K==(r*(L-1)-1)*M+S
    p,x=split_root(K)
    E=[weights[i]+M*r*(1-out[i]) for i in range(N)]
    J=(1<<ninternal)-1
    A=sum(1<<i for i in left)
    B=J^A
    assert sum(E[i] for i in bits(A))==-K
    assert sum(E[i] for i in bits(J))==-2*K
    @lru_cache(None)
    def components(mask):
        result=[]
        while mask:
            todo=mask&-mask; found=0
            while todo:
                z=todo&-todo; todo^=z
                if found&z: continue
                found|=z
                todo|=adj[z.bit_length()-1]&mask&~found
            result.append(found); mask^=found
        return tuple(result)
    def es(mask): return sum(E[i] for i in bits(mask))
    def mono(e): return pow(x,(-e)%K,p)
    def unit_inv(y):
        assert y%p
        return pow(y%p,-1,p)
    ideals=[mask for mask in range(1<<N)
            if all(not(mask>>b&1) or mask>>a&1 for a,b in arcs)]
    connected=[i for i in ideals if i and i!=full and len(components(i))==1]
    singular=[i for i in connected if es(i)%K==0]
    pairs=[]
    for i,I in enumerate(singular):
        for U in singular[i+1:]:
            if not I&U or I&U==I or I&U==U:
                pairs.append(frozenset((I,U)))
    assert pairs==[frozenset((A,J))], (weights,arcs,[(i,es(i)) for i in singular],pairs)
    @lru_cache(None)
    def normalized(mask):
        # Maximum structural singular count and sum of corresponding
        # regularized coefficients, from literal support ideals, not
        # the claimed sector factorization.
        best=-1; acc=0
        for i in ideals:
            if i==mask or i&mask!=i: continue
            order=0; coeff=1
            for c in components(i):
                k,f=normalized(c); e=es(c); z=mono(e)
                if z==1:
                    assert e<0 and e%K==0
                    order+=k+1; coeff=coeff*f*unit_inv(-e//K)%p
                else:
                    order+=k; coeff=coeff*f*z*unit_inv(1-z)%p
            if order>best: best,acc=order,coeff
            elif order==best: acc=(acc+coeff)%p
        return best,acc
    order,actual=normalized(full)
    assert order==2
    def cutprod(block):
        ans=1
        for a,b in arcs:
            if not ((block>>a&1) and (block>>b&1)): continue
            seen=1<<a; todo=seen
            while todo:
                z=todo&-todo; todo^=z
                new=adj[z.bit_length()-1]&block&~seen&~(1<<b)
                seen|=new; todo|=new
            ans=ans*unit_inv(1-mono(es(seen)))%p
        return ans
    expect=unit_inv(2)*(1-mono(rank*M))*cutprod(A)*cutprod(B)%p
    for v in range(ninternal,N):
        expect=expect*unit_inv(1-mono(E[v]))%p
    assert expect and actual==expect, (weights,arcs,rank,p,x,actual,expect)
    return len(singular),len(ideals)


def main():
    rng=Random(2026121320)
    rows=0; singular=0; ideals=0
    for d in (2,3,4):
        for rank in (2,3,4):
            for i in range(12):
                a,b=check(*generate(d,rank,rng)); rows+=1; singular+=a; ideals+=b
    print(f'PASS {rows} trees, {singular} singular ideals, {ideals} literal support ideals; unique double pair and nonzero exact coefficient agree')


if __name__=='__main__':
    main()
