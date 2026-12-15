#!/usr/bin/env python3
"""Check explicit integer MPF constructions from Agent134 Theorem A.
Not a proof of necessity. Standard library only.
"""
from collections import Counter

def make(n):
    return [set() for _ in range(n)]

def edge(g,u,v):
    assert u != v
    g[u].add(v); g[v].add(u)

def cycle(g,vs):
    for i,u in enumerate(vs):
        edge(g,u,vs[(i+1)%len(vs)])

def components(g):
    unseen=set(range(len(g))); out=[]
    while unseen:
        u=min(unseen); stack=[u]; unseen.remove(u); group=[]
        while stack:
            w=stack.pop();group.append(w)
            for v in g[w] & unseen:
                unseen.remove(v);stack.append(v)
        out.append(group)
    return out

def ordered_cycles(g):
    out=[]
    for group in components(g):
        u=min(group); vs=[u,min(g[u])]
        while len(vs)<len(group):
            v=next(iter(g[vs[-1]]-{vs[-2]}))
            assert v not in vs
            vs.append(v)
        assert u in g[vs[-1]]
        out.append(vs)
    return out

def check(B,F):
    n=len(B); C=make(n)
    assert all(len(s)==2 for s in B)
    assert all(len(s)==2 for s in F) or all(not s for s in F)
    for u in range(n):
        assert Counter(w for v in B[u] for w in F[v]) == Counter(w for v in F[u] for w in B[v])
    cs=ordered_cycles(B)
    for j in range(n):
        vals=[None]*n
        for vs in cs:
            t=len(vs); assert t%2
            # Re-index equations along step-two, rotating to a known zero.
            h=next(i for i,v in enumerate(vs) if v==j or v in F[j])
            v=vs[(h-1)%t]; vals[v]=0; z=0
            for r in range(t):
                i=(h+2*r)%t
                a=int(vs[i]!=j and vs[i] not in F[j])
                w=vs[(i+1)%t]; z=a-z
                assert z in (0,1)
                if vals[w] is not None: assert vals[w]==z
                vals[w]=z
        assert vals[j]==0
        C[j]={i for i,v in enumerate(vals) if v==1}
    for u in range(n):
        assert u not in C[u]
        assert all(u in C[v] for v in C[u])
        product=Counter(w for v in B[u] for w in C[v])
        assert product==Counter({v:1 for v in range(n) if v!=u and v not in F[u]})
    return C

def equal(n,k):
    B,F=make(n),make(n)
    cycle(B,list(range(n)))
    for u in range(n): edge(F,u,(u+2*k)%n)
    assert sorted(map(len,components(F))) == [n//k]*k
    return B,F

def mixed(k):
    n=3+6*k; B,F=make(n),make(n)
    cycle(F,list(range(3)))
    for j in range(k):
        start=3+6*j
        cycle(F,list(range(start,start+6)))
        for x in range(6):
            edge(B,(x%3 if j==0 else start-6+x),start+x)
    for x in range(3): edge(B,n-6+x,n-3+x)
    assert sorted(map(len,components(F)))==[3]+[6]*k
    assert sorted(map(len,components(B)))==[2*k+1]*3
    return B,F

def main():
    cases=0
    for n in range(3,152,4):
        for k in range(1,n//3+1,2):
            if n%k==0:
                B,F=equal(n,k); C=check(B,F)
                assert all(len(s)==(n-3)//2 for s in C)
                cases+=1
        if n>3 and (n-3)%6==0:
            B,F=mixed((n-3)//6); C=check(B,F)
            assert all(len(s)==(n-3)//2 for s in C)
            cases+=1
    complete=0
    for n in range(5,102,4):
        B,F=make(n),make(n); cycle(B,list(range(n)))
        C=check(B,F); assert all(len(s)==(n-1)//2 for s in C)
        complete+=1
    print(f"PASS explicit equal/mixed cases={cases}, complete cases={complete}")

if __name__=="__main__":main()
