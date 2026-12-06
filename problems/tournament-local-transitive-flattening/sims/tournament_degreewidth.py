#!/usr/bin/env python3
"""Exact companion diagnostics, not needed by analytic proofs.
All tournament masks through 6 vertices, Paley7 sharpness, all triple-block
sizes 1..16 via independent lattice reachability, and randomized finite
H-free tests. Pure Python standard library.
"""
from itertools import combinations
from functools import lru_cache
from random import Random

def tt(m):
    return [(1<<m)-(1<<(i+1)) for i in range(m)]

def frommask(n,bits):
    O=[0]*n
    for k,(i,j) in enumerate(combinations(range(n),2)):
        if bits>>k&1: O[i]|=1<<j
        else: O[j]|=1<<i
    return O

def members(bits):
    while bits:
        bit=bits&-bits; bits^=bit; yield bit.bit_length()-1

def tstar(O):
    n=len(O); full=(1<<n)-1
    for x in range(n):
        I=full^(O[x]|1<<x)
        for y,z in combinations(members(O[x]),2):
            if (O[y]&O[z]&I).bit_count()>=2:return True
    return False

def dw_at_most(O,D):
    n=len(O); full=(1<<n)-1
    # For a given prefix set, the next vertex's final backward degree
    # depends on the set alone, not the order within that prefix.
    @lru_cache(None)
    def go(S):
        if S==full:return ()
        for x in members(full^S):
            R=full^(S|1<<x)
            cost=(O[x]&S).bit_count()+(R&~O[x]).bit_count()
            if cost<=D:
                tail=go(S|1<<x)
                if tail is not None:return (x,)+tail
        return None
    return go(0)

def score_order(O):
    n=len(O); full=(1<<n)-1; deg=[x.bit_count() for x in O]
    groups={d:[] for d in deg}
    for i,d in enumerate(deg):groups[d].append(i)
    strict=[0]*n; strict_in=[0]*n; strict_out=[0]*n
    for x in range(n):
        for y in members(O[x]):
            P=(O[x]&~(O[y]|1<<y)).bit_count()
            Z=(O[y]&~O[x]).bit_count()
            # P = vertices reached by x and pointing to y.
            assert deg[y]-deg[x]==Z-P-1
            assert not P or Z<=2
            if deg[y]>deg[x]:
                assert P==0
                strict[x]+=1;strict[y]+=1
                strict_out[x]+=1;strict_in[y]+=1
            elif deg[y]==deg[x]:assert P<=1
    assert max(strict_out,default=0)<=1 and max(strict_in,default=0)<=1
    order=[]
    for d,G in sorted(groups.items(),reverse=True):
        assert len(G)<=7
        for x in G:
            out=sum(O[x]>>y&1 for y in G)
            if strict_out[x]:assert out<=1
            if strict_in[x]:assert len(G)-1-out<=1
            if len(G)==7:assert not strict[x]
        # A minimum-total-backedge order of the tie class via subset DP.
        m=len(G); allg=(1<<m)-1
        @lru_cache(None)
        def go(S):
            if S==allg:return (0,())
            opts=[]
            for i in members(allg^S):
                x=G[i]; c=sum(O[x]>>G[j]&1 for j in members(S))
                v,p=go(S|1<<i);opts.append((c+v,(x,)+p))
            return min(opts)
        order.extend(go(0)[1])
    back=[0]*n
    for i,x in enumerate(order):
        for y in order[:i]:
            if O[x]>>y&1:back[x]+=1;back[y]+=1
    assert max(back,default=0)<=3
    return max(back,default=0)

def triple_formula(a,b,c):
    x,y,z=sorted((a,b,c))
    return min(y,max(x,(y+z+2)//3))

def triple_dp(a,b,c,D):
    # Reachability for the literal step costs in a three-block word.
    @lru_cache(None)
    def go(i,j,k):
        if (i,j,k)==(a,b,c):return True
        if i<a and j+c-k<=D and go(i+1,j,k):return True
        if j<b and k+a-i<=D and go(i,j+1,k):return True
        if k<c and i+b-j<=D and go(i,j,k+1):return True
        return False
    return go(0,0,0)

def main():
    hist={}
    for n in range(1,7):
        counts=[0]*4
        for mask in range(1<<(n*(n-1)//2)):
            O=frommask(n,mask)
            if tstar(O):continue
            D=score_order(O)
            opt=next(d for d in range(D+1) if dw_at_most(O,d) is not None)
            counts[opt]+=1
        hist[n]=counts
        print('Tstar-free labelled',n,counts,flush=True)
    # Paley7: all outneighborhoods are directed triangles, hence no TT4.
    O=[sum(1<<j for j in range(7) if (j-i)%7 in (1,2,4)) for i in range(7)]
    assert all(x.bit_count()==3 for x in O) and not tstar(O)
    assert dw_at_most(O,2) is None and dw_at_most(O,3) is not None
    assert score_order(O)==3
    print('Paley7 exact degreewidth 3',flush=True)
    for a in range(1,17):
        for b in range(1,17):
            for c in range(1,17):
                D=triple_formula(a,b,c)
                assert triple_dp(a,b,c,D) and not triple_dp(a,b,c,D-1),(a,b,c,D)
    print('Triple-block formula PASS: 4096 ordered size triples',flush=True)
    rng=Random(501206)
    # Grow a random H-free tournament; choose random viable extension.
    for trial in range(200):
        O=[0]
        for n in range(1,18):
            choices=list(range(1<<n)) if n<=8 else [rng.randrange(1<<n) for _ in range(128)] + [0,(1<<n)-1]
            rng.shuffle(choices)
            for p in choices:
                W=[O[i]|((0 if p>>i&1 else 1)<<n) for i in range(n)]+[p]
                if not tstar(W): O=W;break
            else:raise AssertionError('no extension')
            score_order(O)
    print('200 random H-free extension chains through order 18 PASS',flush=True)
if __name__=='__main__':main()
