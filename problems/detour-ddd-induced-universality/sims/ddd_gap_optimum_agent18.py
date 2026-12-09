#!/usr/bin/env python3
"""Independent finite diagnostics for Agent18 cyclic-gap theorem (not proof)."""
def check(condition, message):
    if not condition:
        raise RuntimeError(message)

def graph(g):
    a,b=g,g+1
    adj=[0]*(g+2)
    def edge(u,v):
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    if g%2==0:
        k=g//2
        for u in [a]+list(range(k)):
            for v in [b]+list(range(k,g)):
                edge(u,v)
    else:
        for i in range(g):
            edge(i,(i+1)%g)
        for i in range(g-2):
            edge(i,a if i%2==0 else b)
        edge(a,b)
    return adj

def longest(adj,w,forbidden=0):
    """Longest path vertex count to every endpoint; exact set-mask DP."""
    n=len(adj)
    dp=[0]*(1<<n)
    dp[1<<w]=1<<w
    best=[0]*n
    for mask,ends in enumerate(dp):
        if not ends:
            continue
        length=mask.bit_count()
        while ends:
            bit=ends & -ends
            ends-=bit
            u=bit.bit_length()-1
            if length>best[u]:
                best[u]=length
            avail=adj[u]&~(mask|forbidden)
            while avail:
                nxt=avail&-avail
                avail-=nxt
                dp[mask|nxt]|=nxt
    return best

def check_gap(g):
    a,b=g,g+1
    adj=graph(g)
    check(longest(adj,a)[b]==g+2,('G1',g))
    good_types=set()
    for w in range(g):
        x=longest(adj,w,1<<b)[a]
        y=longest(adj,w,1<<a)[b]
        check(sorted((x,y))==[g,g+1],('G2',g,w,x,y))
        good=a if x>y else b
        good_types.add(good)
        check(longest(adj,w)[good]<g+2,('G3',g,w,good))
    check(good_types=={a,b},('G4',g))

def seq(m,even_only=False):
    k=m//2
    lows=list(range(2,2*k+1,2))
    peak=[2*k+2,2*k+2] if m%2 else [2*k+2 if even_only else 2*k+1]
    return lows+peak+lows[:0:-1]

def check_weights(m,even_only):
    g=seq(m,even_only)
    p=[min(g[i],g[i-1]+1) for i in range(m)]
    q=[min(g[i-1],g[i]+1) for i in range(m)]
    target=(m*m+6*m)//2 if even_only else (m*m+6*m-1)//2
    check(len(g)==m and min(g)>=2,('shape',m))
    check(all(x%2==0 or x>=7 for x in g),('gadget',m))
    check(not even_only or all(x%2==0 for x in g),('parity',m))
    check(len(set(p))==len(set(q))==m,('injectivity',m))
    check(m+sum(g)==target,('order',m,even_only,m+sum(g),target))

if __name__=='__main__':
    gaps=list(range(2,13,2))+list(range(7,16,2))
    for g in gaps:
        check_gap(g)
    for m in range(5,1001):
        for even_only in (False,True):
            check_weights(m,even_only)
    print(f'PASS {len(gaps)} gap gadgets, {sum(gaps)} starting vertices, 1992 weight arrays')
