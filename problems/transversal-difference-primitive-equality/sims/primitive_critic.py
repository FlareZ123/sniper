from itertools import product

def check(mods):
    G=list(product(*(range(m) for m in mods))); z=G[0]
    def add(a,b): return tuple((x+y)%m for x,y,m in zip(a,b,mods))
    def neg(a): return tuple(-x%m for x,m in zip(a,mods))
    def sub(a,b): return add(a,neg(b))
    def cyclic(a):
        s={z}; b=a
        while b!=z: s.add(b); b=add(b,a)
        return frozenset(s)
    cyc={a:cyclic(a) for a in G}
    groups={frozenset([z])}; queue=list(groups)
    for L in queue:
        for a in G:
            if a in L: continue
            K=frozenset(add(x,y) for x in L for y in cyc[a])
            if K not in groups: groups.add(K); queue.append(K)
    groups=sorted(groups,key=len)
    mu={}
    for L in groups: mu[L]=1 if len(L)==1 else -sum(mu[K] for K in mu if K<L)
    def primitive_count(K,H):
        q=len(K)//len(H)
        return sum(mu[L]*len(H)**(q//len(L)) for L in groups if L<=K and L&H=={z})
    cases=sections=flips=0
    for H in groups:
        q=len(G)//len(H); h=len(H)
        if q<2 or h**q>10000: continue
        rem=set(G); cosets=[]
        while rem:
            a=min(rem); C=sorted(add(a,b) for b in H); cosets.append(C); rem.difference_update(C)
        prim=eq=0
        for T0 in product(*cosets):
            T=set(T0); P=[a for a in G if all(add(t,a) in T for t in T)]
            if len(P)==1:
                prim+=1; eq+=len({sub(x,y) for x in T for y in T})==2*q-1
            elif q>=3 and h>1:
                t=T0[0]; a=next(x for x in H if x!=z); U=(T-{t})|{add(t,a)}
                assert not any(b!=z and all(add(x,b) in U for x in U) for b in G)
                flips+=1
            sections+=1
        assert prim==primitive_count(frozenset(G),H)
        large=sum(len(cyc[a])>2*q and len(cyc[a])//len(cyc[a]&H)==q for a in G)
        rhs=len(G)*large//2
        for K in groups:
            N=K&H
            if len(K)==2*q and len(N)==2: rhs+=len(G)//len(K)*primitive_count(K,N)
        assert eq==rhs,(mods,H,eq,rhs)
        cases+=1
    return cases,sections,flips

if __name__=='__main__':
    total=[0,0,0]
    for mods in [(n,) for n in range(2,25)]+[(2,2),(2,4),(2,6),(2,8),(2,10),(2,12),(3,3),(3,6),(4,4),(2,2,2),(2,2,4),(2,2,2,2)]:
        v=check(mods); total=[x+y for x,y in zip(total,v)]
    print('PASS pairs, sections, one-flips:',*total)
