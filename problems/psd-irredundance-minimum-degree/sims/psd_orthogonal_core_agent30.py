#!/usr/bin/env python3
"""Exact small-instance checks of orthogonal cyclic-flat identities and recovery.
Core proof is analytic; optional NetworkX atlas test is finite evidence only.
"""
def bits(s):
    while s:
        b=s&-s; yield b.bit_length()-1; s^=b

def comps(s,adj):
    while s:
        c=s&-s; q=c
        while q:
            b=q&-q; q^=b
            new=adj[b.bit_length()-1]&s&~c
            c|=new; q|=new
        yield c; s^=c

def closure(s,adj):
    V=(1<<len(adj))-1
    while True:
        f=0
        for c in comps(V^s,adj):
            for b in bits(s):
                z=adj[b]&c
                if z and not z&(z-1): f|=z
        if not f: return s
        s|=f

def data(n,edges):
    adj=[0]*n
    for u,v in edges: adj[u]|=1<<v; adj[v]|=1<<u
    V=(1<<n)-1
    cl=[closure(s,adj) for s in range(V+1)]
    for s in range(V+1):
        for x in bits(V^cl[s]):
            for y in bits(cl[s|1<<x]^cl[s]):
                if not cl[s|1<<y]&1<<x: return None
    rm=[0]*(V+1)
    for s in range(1,V+1):
        b=s&-s; t=s^b; rm[s]=rm[t]+int(not cl[t]&b)
    r=[s.bit_count()+rm[V^s]-rm[V] for s in range(V+1)]
    return adj,cl,r

def orth(s,adj):
    return sum(1<<v for v in range(len(adj)) if not (adj[v]|1<<v)&s)

def flat(s,r):
    return all(r[s|1<<v]>r[s] for v in bits((len(r)-1)^s))

def recover(D,adj):
    """All polynomially generated candidates for a two-component flat inside D."""
    yield D
    hcs={x:list(comps(D&orth(1<<x,adj),adj)) for x in bits(D)}
    for x in bits(D):
        for y in bits(adj[x]&D):
            for U in hcs[x]:
                for W in hcs[y]: yield U|W
    ds=list(comps(D,adj))
    if len(ds)==2:
        for U,W in (ds,ds[::-1]):
            for y in range(len(adj)): yield (U&orth(1<<y,adj))|W

def check(n,edges):
    dat=data(n,edges)
    if dat is None: return None
    a,cl,r=dat; V=(1<<n)-1; d=r[V]
    stats=[0,0,0,0]
    for W in range(1,V+1):
        if cl[V^W]!=V^W: continue
        H=orth(W,a); delta=d-r[W]-r[H]
        c=len(list(comps(W,a)))
        assert 0<=delta<=max(0,2*c-3)
        stats[0]+=1
        if c==1:
            assert delta==0
            assert orth(H,a)==sum(1<<v for v in range(n) if r[W|1<<v]==r[W])
            stats[1]+=1
        if c==2 and flat(W,r):
            assert W in set(recover(orth(H,a),a))
            stats[2]+=1; stats[3]+=delta
    return stats

def main():
    e1=[(0,1),(0,5),(0,8),(1,4),(1,5),(2,3),(2,4),(2,6),(2,7),(3,4),(3,5),(3,7),(4,7),(4,8),(5,6),(5,7)]
    e2=[(0,4),(0,5),(0,8),(0,10),(1,4),(1,5),(1,8),(1,10),(2,3),(2,4),(2,7),(2,9),(3,4),(3,5),(3,7),(4,7),(5,6),(5,7),(6,9),(8,10)]
    for n,e in [(9,e1),(11,e2)]:
        a,cl,r=data(n,e);V=(1<<n)-1
        assert all(len(list(comps(V^1<<v,a)))==1 for v in range(n))
        print(n,check(n,e))
    a,cl,r=data(9,e1);C=204;L=34;V=(1<<9)-1
    assert flat(C,r) and flat(L,r) and cl[V^C]==V^C and len(list(comps(C,a)))==1
    assert not C&L and (r[C],r[L],r[V],r[C|L])==(2,2,4,3)
    a,cl,r=data(11,e2);W=1416;V=(1<<11)-1;H=orth(W,a)
    assert flat(W,r) and cl[V^W]==V^W and len(list(comps(W,a)))==2
    assert (r[W],r[H],r[V],r[orth(H,a)])==(2,2,5,3)
    print('Both explicit biconnected counterexamples: PASS')
    try: import networkx as nx
    except ImportError: return
    total=[0]*4; positive=0
    for g in nx.graph_atlas_g():
        if len(g)<3 or not nx.is_biconnected(g): continue
        s=check(len(g),list(g.edges))
        if s is not None:
            positive+=1; total=[a+b for a,b in zip(total,s)]
    print('Atlas positive biconnected graphs:',positive,'counts [cyclic, connected, two-comp flats, defects]:',total)

if __name__=='__main__': main()
