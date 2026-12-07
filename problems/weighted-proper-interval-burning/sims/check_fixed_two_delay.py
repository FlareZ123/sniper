#!/usr/bin/env python3
"""Exact diagnostics for A11's saturated fixed-delay path reduction.
No external dependencies. The theorem's proof is independent of enumeration.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
import random


def slot_params(a, b, M):
    return [(r//a, (r%a)//(b-a)) for r in range(a*M)]


def literal_end(weights, r):
    """H[p] = longest prefix after adding an actual outgoing ball of radius r."""
    n = len(weights)
    H = list(range(n+1))
    for c in range(n):
        l = u = c
        left = right = r
        while l and left >= weights[l]:
            left -= weights[l]
            l -= 1
        while u+1<n and right >= weights[u]:
            right -= weights[u]
            u += 1
        H[l] = max(H[l], u+1)
    for p in range(1,n+1):
        H[p] = max(H[p], H[p-1])
    return H


def literal_cover(weights, B):
    """Independent exact subset-prefix DP, no use of saturation."""
    n = len(weights)
    H = [literal_end(weights,r) for r in range(B)]
    F = [-1]*(1<<B)
    F[0] = 0
    for mask,p in enumerate(F):
        if p == n:
            return True
        if p < 0:
            continue
        for r in range(B):
            if not (mask>>r)&1:
                nxt = mask|(1<<r)
                F[nxt] = max(F[nxt],H[r][p])
    return False


def core_slots(a,b,m):
    return [2*k+1 for k,t in slot_params(a,b,m) if t==0 and k>0]


def build(a,b,M,parts,m=None):
    """Return literal weights, prefix/guard witness, core start, padding start.
    Parts are core block orders using tolerance-zero slots with k<m.
    """
    if m is None:
        m=M
    T=(a-1)//(b-a)
    assert T+2<=m<=M
    slots=slot_params(a,b,M)
    used=[r for r,(k,t) in enumerate(slots) if k<=t]
    w=[]
    witness=[]
    for r in used:
        k,t=slots[r]
        witness.append((r,len(w)+k))
        w += [b]*(2*k+1)
    for t in range(T,0,-1):
        for r,(k,u) in enumerate(slots):
            if t==u and k>t:
                witness.append((r,len(w)+k))
                w += [b]*(t+1)+[a]*(2*k+1-2*(t+1))+[b]*(t+1)
    start=len(w)
    assert all(x>=3 for x in parts) and sum(parts)==sum(core_slots(a,b,m))
    for x in parts:
        w += [b]+[a]*(x-2)+[b]
    pad=len(w)
    if m<M:
        w += [b]+[a]*(sum(core_slots(a,b,M))-sum(core_slots(a,b,m))-1)
    assert len(w)==a*M*M
    return w,witness,start,pad


def core_partition(slots,parts):
    """Independent exact bin allocation with copies; return an allocation or None."""
    cnt=Counter(slots)
    vals=tuple(sorted(cnt,reverse=True))
    targets=tuple(parts)
    @lru_cache(None)
    def go(cs,j,rem):
        if j==len(targets):
            return () if not any(cs) else None
        if rem==0:
            return go(cs,j+1,targets[j+1] if j+1<len(targets) else 0)
        for i,z in enumerate(vals):
            if cs[i] and z<=rem:
                cc=list(cs); cc[i]-=1
                tail=go(tuple(cc),j,rem-z)
                if tail is not None:
                    return ((j,z),)+tail
        return None
    if not targets:
        return () if not slots else None
    return go(tuple(cnt[z] for z in vals),0,targets[0])


def check_cover(w,centers,B):
    covered=set()
    seen=set()
    for r,c in centers:
        assert 0<=r<B and r not in seen
        seen.add(r)
        covered.add(c)
        l=u=c
        d=r
        while l and d>=w[l]:
            d-=w[l]; l-=1; covered.add(l)
        d=r
        while u+1<len(w) and d>=w[u]:
            d-=w[u]; u+=1; covered.add(u)
    assert len(covered)==len(w),(len(covered),len(w))


def random_composition(n,rng):
    parts=[]
    while n>=6 and rng.random()<0.9:
        p=rng.randint(3,n-3)
        parts.append(p); n-=p
    if n: parts.append(n)
    return parts


def main():
    rng=random.Random(1104049)
    local=0
    for a in range(1,7):
        for b in range(a+1,a+5):
            for k in range(5):
                for s in range(a):
                    t=s//(b-a)
                    for h in product((0,1),repeat=2*k+1):
                        w=[a+(b-a)*v for v in h]
                        actual=sum(w[1:k+1])<=a*k+s and sum(w[k:2*k])<=a*k+s
                        formula=sum(h[1:k+1])<=t and sum(h[k:2*k])<=t
                        assert actual==formula
                        if actual and k>t:
                            assert not all(h)
                            L=next((i for i,v in enumerate(h) if not v),len(h))
                            R=next((i for i,v in enumerate(reversed(h)) if not v),len(h))
                            assert L<=t+1 and R<=t+1
                            assert all(len(run)<=2*t for run in ''.join(map(str,h))[L:len(h)-R].split('0'))
                        local+=1
    cases=yes=no=0
    for a in range(1,6):
        for b in range(a+1,a+5):
            T=(a-1)//(b-a)
            for M in range(T+2,min(6,16//a+1)):
                slots=core_slots(a,b,M)
                n=sum(slots)
                pos=list(slots)
                caseset={tuple(pos),(n,)}
                for _ in range(8):
                    rng.shuffle(pos)
                    if len(pos)>1:
                        j=rng.randrange(1,len(pos))
                        caseset.add((sum(pos[:j]),sum(pos[j:])))
                    caseset.add(tuple(random_composition(n,rng)))
                for parts in sorted(caseset):
                    w,guards,start,pad=build(a,b,M,parts)
                    alloc=core_partition(slots,parts)
                    expected=alloc is not None
                    actual=literal_cover(w,a*M)
                    assert actual==expected,(a,b,M,parts,actual,expected)
                    if expected:
                        avail={r for r,(k,t) in enumerate(slot_params(a,b,M)) if t==0 and k>0}
                        centers=list(guards)
                        p=start
                        for j,part in enumerate(parts):
                            for jj,z in alloc:
                                if jj==j:
                                    r=next(r for r in avail if 2*(r//a)+1==z)
                                    avail.remove(r); centers.append((r,p+r//a)); p+=z
                        assert p==pad and not avail
                        check_cover(w,centers,a*M); yes+=1
                    else:
                        no+=1
                    cases+=1
    print('full-arm diagnostic',local,'literal subset cases',cases,'yes',yes,'no',no)
    # Promise-gap witnesses with arbitrary core bin choices, including NO bins.
    pads=0
    for a in range(1,7):
        for b in range(a+1,a+5):
            T=(a-1)//(b-a); m=T+2
            M=max(m+1, (b*sum(core_slots(a,b,m))+a-1)//a)
            # The witness uses O(M^2) explicit vertices; bound test size.
            if a*M*M>300000:
                continue
            for _ in range(4):
                parts=random_composition(sum(core_slots(a,b,m)),rng)
                w,guards,start,pad=build(a,b,M,parts,m)
                centers=list(guards)+[(a*M,start)]
                p=pad
                for r,(k,t) in enumerate(slot_params(a,b,M)):
                    if t==0 and k>=m:
                        centers.append((r,p+k)); p+=2*k+1
                assert p==len(w)
                check_cover(w,centers,a*M+1); pads+=1
    print('promise-gap witnesses',pads,'PASS')


if __name__=='__main__':
    main()
