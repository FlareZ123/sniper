#!/usr/bin/env python3
"""Exact diagnostics for the endpoint-band converse; not the proof."""
from fractions import Fraction
from itertools import combinations, product
from math import comb, factorial, prod


def clique_data(k):
    p = sum(factorial(k-2)//factorial(k-2-i) for i in range(k-1))
    d = sum(comb(k,l)*factorial(l-1)//2 for l in range(3,k+1))
    return p,d,comb(p,2)-d


def graph(k, edges, pairs=(), xs=()):
    adj = [0]*(k+sum(xs))
    def add(u,v):
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    for u,v in edges: add(u,v)
    t=k
    for (u,v),x in zip(pairs,xs):
        for _ in range(x):
            add(u,t); add(v,t); t+=1
    return adj


def connected(adj, mask):
    if not mask: return False
    seen = 0
    todo = mask & -mask
    while todo:
        bit = todo & -todo
        todo ^= bit
        seen |= bit
        todo |= adj[bit.bit_length()-1] & mask & ~seen
    return seen == mask


def count_sets(adj):
    return sum(connected(adj,s) for s in range(1,1<<len(adj)))


def count_cycles(adj):
    n=len(adj)
    def dfs(start,last,seen,length):
        ans=int(length>=3 and bool(adj[last] & (1<<start)))
        mask=adj[last] & ~seen & ~((1<<(start+1))-1)
        while mask:
            bit=mask & -mask; mask ^= bit
            ans += dfs(start,bit.bit_length()-1,seen|bit,length+1)
        return ans
    ans=sum(dfs(u,u,1<<u,1) for u in range(n))
    assert ans%2==0
    return ans//2


def polynomial(k, edges, pairs):
    l=len(pairs); adj=graph(k,edges,pairs,[1]*l); a=[0]*(1<<l)
    for mask in range(1,1<<(k+l)):
        if mask & ((1<<k)-1) and connected(adj,mask):
            T=mask>>k; S=T
            while True:
                a[S]+=(-1)**((T^S).bit_count())
                if not S: break
                S=(S-1)&T
    return a


def normalized(k,a,t):
    return sum(Fraction(c,1<<k)*prod(t[i] for i in range(len(t)) if not S>>i&1)
               for S,c in enumerate(a))


def compositions(m,l):
    if l==1:
        if m>=1: yield (m,)
        return
    for x in range(1,m-l+2):
        for tail in compositions(m-x,l-1): yield (x,)+tail


# Independent literal cycle and connected-subset counts for small cores.
literal=0
for k in range(3,5):
    p,d0,D=clique_data(k)
    for m in range(1,5):
        for j,b in product(range(2),range(3)):
            cost=D+b if j==0 else D-b-1
            if cost<0: continue
            C=m+p-1-j
            e=b if j==0 else C-b
            if not 0<=e<=C: continue
            # Use cost disjoint triangle blocks; no cone-feasibility assumption.
            L=max(0,2*cost-p+k-2+j)
            s=L+p-(k-2)-j
            coreedges=list(combinations(range(k),2))
            # Build whole graph in the order: clique, exterior, twins.
            for i in range(cost):
                u=k+2*i; v=u+1
                coreedges.extend([(0,u),(0,v),(u,v)])
            for v in range(k+2*cost,k+s): coreedges.append((0,v))
            adj=graph(k+s,coreedges,[(0,1)],[m])
            n=C+3+L
            assert len(adj)==n
            assert count_cycles(adj)==comb(C+1,2)+e
            assert adj[0].bit_count()==n-1
            if n<=18: assert count_sets(adj)>=(1<<(n-1))+(1<<m)
            literal+=1

# Exact cost arithmetic for smaller explicit non-feasible endpoints.
p,d,D=clique_data(6); assert (p,d,D)==(65,197,1883)
costs=[(j,clique_data(j+1)[1]) for j in range(2,7)]
assert costs==[(2,1),(3,7),(4,37),(5,197),(6,1172)]
endpoint=0
for j,b in product(range(2),range(21)):
    cost=D+b if j==0 else D-b-1
    rem=cost; order=0
    for k,w in reversed(costs):
        q,rem=divmod(rem,w); order+=q*k
    assert rem==0 and order<=p-4-j
    for C in (65,66,100,10**6):
        m=C+1+j-p; e=b if j==0 else C-b
        assert d+p*m+comb(m,2)+cost==comb(C+1,2)+e
        endpoint+=1

# Connected-set polynomial and exact multi-affine corner/error bound.
polys=counts=errors=0
k=4; es=list(combinations(range(k),2))
for mask in range(1<<len(es)):
    edges=[e for i,e in enumerate(es) if mask>>i&1]
    for pairs in ([(0,1)],[(0,1),(0,2)],[(0,1),(0,2),(0,3)],[(0,1),(2,3)]):
        l=len(pairs)
        aug=graph(k,edges,pairs,[1]*l)
        if not connected(aug,(1<<len(aug))-1): continue
        a=polynomial(k,edges,pairs); polys+=1
        for xs in product((1,2),repeat=l):
            N=sum(xs)+sum(c*(1<<sum(x for i,x in enumerate(xs) if S>>i&1)) for S,c in enumerate(a))
            assert N==count_sets(graph(k,edges,pairs,xs)); counts+=1
        corners=[t for t in product((Fraction(0),Fraction(1,2)),repeat=l) if 0 in t]
        rho=max(normalized(k,a,t) for t in corners)
        A=Fraction(sum(abs(c) for c in a),1<<k)
        for m in (l,8,11):
            vals=[normalized(k,a,[Fraction(1,1<<x) for x in xs]) for xs in compositions(m,l)]
            assert rho-l*A/(1<<(m//l)) <= max(vals) <= rho+A/(1<<(m//l))
            errors+=1
print(f'PASS {literal} literal endpoint graphs; {endpoint} exact endpoint budgets; {polys} polynomials, {counts} literal connected-set counts, {errors} exact corner bounds')
