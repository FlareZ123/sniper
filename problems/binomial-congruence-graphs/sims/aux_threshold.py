#!/usr/bin/env python3
"""Small k extremizer classification and sharp-exponent auxiliary diagnostic.
Run in the sims directory, with finite_horn.py from the all-k proof.
"""
from math import gcd
from finite_horn import System, bits
from collections import Counter

def coloring(adj,q):
    n=len(adj); c=[-1]*n; sat=[0]*n
    def visit(U,used):
        if not U:return True
        v=max(bits(U),key=lambda i:(sat[i].bit_count(),(adj[i]&U).bit_count(),-i))
        for j in range(min(q,used+1)):
            if sat[v]>>j&1:continue
            c[v]=j; new=U^(1<<v); changed=[]
            for z in bits(adj[v]&new):
                if not sat[z]>>j&1:sat[z]|=1<<j;changed.append(z)
            if visit(new,max(used,j+1)):return True
            for z in changed:sat[z]^=1<<j
            c[v]=-1
        return False
    return c if visit((1<<n)-1,0) else None

def feasible(D,a,b,k,counts):
    S=System(D,a,b);m0=S.close(0)
    if m0 is None:return False
    n=min(a//gcd(a,b),D//b+1)
    edges=[(r,s,seed) for (r,s),seed in S.seeds.items() if s<n and S.close(seed|m0) is not None]
    def adjacency(E):
        adj=[0]*n
        for r,s,_ in E:adj[r]|=1<<s;adj[s]|=1<<r
        return adj
    if coloring(adjacency(edges),k-1) is not None:return False
    counts['noncolorable_union']+=1
    seen=set()
    def visit(M):
        if M in seen:return False
        seen.add(M);counts['branch_nodes']+=1
        E=[e for e in edges if e[2]&M==e[2]]
        C=coloring(adjacency(E),k-1)
        if C is None:return True
        # Any high-chromatic extension of M must invalidate C, hence
        # include a monochromatic edge from the individually feasible union.
        for r,s,seed in edges:
            if C[r]!=C[s]:continue
            nxt=S.close(M|seed)
            if nxt is not None and nxt!=M and visit(nxt):return True
        return False
    return visit(m0)

def small():
    for k,W in [(3,35),(4,71)]:
        t=k-1; counts=Counter(); winners=[]
        for b in range(k+1,W//t+1):
            for a in range(k,b):
                g=gcd(a,b)
                if a//g<k:continue
                for D in range(max(a*(t-1)+b*t,4*t*t-t),W+1):
                    if D%g==0 and D//g<4*t*t-t:continue
                    counts['triples']+=1
                    if feasible(D,a,b,k,counts):winners.append((D,a,b))
        assert winners==[(W,2*k,2*(k+1))],(k,winners)
        print('SMALL PASS',k,dict(counts),winners)

def upper(k):return {3:35,4:71}.get(k,5*k*k-k-1 if k%2==0 else 5*k*k-2*k-2)

def monoid(D,gens):
    M=1;mask=(1<<(D+1))-1
    for g in sorted(gens):
        # Unbounded generator copies; doubling step exactly closes along g.
        s=g
        while s<=D:
            M|=(M<<s)&mask;s*=2
    return M

def graph_ok(k,D,M):
    a,b=2*k,2*(k+1)
    for r in range(D//a+1):
        for s in range((D-a*r)//b+1):
            if bool(M>>(D-a*r-b*s)&1)!=(r<k and s<k and r!=s):return False
    return True

def diagnostic():
    for k in range(3,101):
        D=upper(k);a,b=2*k,2*(k+1);F=k*k-k-1;step=2*(2*k+1)
        R={D-a*r-b*s for r in range(k) for s in range(k) if r!=s}
        B={D-a*r-b*s for r in range(k) for s in range(k) if r!=s and max(r,s)==k-1}
        assert len(B)==2*k-2 and gcd(*B)==1
        assert graph_ok(k,D,monoid(D,B|{step})),k
        if k<=20:
            # Independently test every single additional generator; only the
            # claimed even step can complete the mandatory boundary set.
            assert [g for g in range(1,D+1) if graph_ok(k,D,monoid(D,B|{g}))]==[step],k
        # Check the elementary small-even exclusion witnesses directly.
        for z in range(1,F+1):
            if z%(2*k+1)==0:continue
            q,j=divmod(z,k)
            if q>=j:
                assert D-2*z in R
            else:
                p=j-q
                if p==1 and j==k-1:
                    assert D-4*z in R
                else:
                    choices=[(r,s) for r in range(k-p,k) for s in range(j,k) if r!=s]
                    assert choices
                    r,s=choices[0]
                    assert D-a*r-b*s in R and r+p>=k and s-j>=0
                    assert D-a*(r+p)-b*(s-j)==D-a*r-b*s+2*z
    print('AUX PASS k=3..100, unique extra generator exhaustively k=3..20')
if __name__=='__main__':small();diagnostic()
