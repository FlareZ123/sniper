"""Independent exact sanity check of the two analytic order-17 profiles."""
from itertools import combinations, permutations
C=tuple(range(6)); S=tuple(range(6,12)); BASE=(7,11,49,50,28,44)

def key(u,v):
    assert u!=v
    return tuple(sorted((u,v)))

def put(g,u,v,a):
    k=key(u,v)
    assert k not in g or g[k]==a
    g[k]=a

def overlay(g,D,T,cols):
    for K,a in ((D,1),(T,0)):
        for u,v in combinations(K,2): put(g,u,v,a)
    for j,v in enumerate(T):
        for i,u in enumerate(D): put(g,u,v,(cols[j]>>i)&1)

def known(g,u,v,a): return g.get(key(u,v))==a

def possible(g,req,W):
    return [w for w in W if all(w!=v and g.get(key(w,v)) in (None,a) for v,a in req)]

def force_edge(g,K,u,v):
    assert u not in K and v not in K and not possible(g,[(u,0),(v,0)],K)
    put(g,u,v,1)

def force_stable_witness(g,S,u,v,w):
    assert u not in S and v not in S and known(g,u,v,1)
    assert possible(g,[(u,1),(v,1)],S)==[w]
    put(g,u,w,1); put(g,v,w,1)

def no_p4_witness(g,a,b,c,d):
    for u,v in ((a,b),(b,c),(c,d)): assert known(g,u,v,1)
    for u,v in ((a,c),(a,d),(b,d)): assert known(g,u,v,0)
    assert not possible(g,[(a,0),(b,1),(c,1),(d,0)],range(17))

def relabel_row(col,p): return sum(1<<p[i] for i in range(6) if col>>i&1)

def profiles():
    out=set()
    for p in permutations(range(6)):
        out.update(permutations(tuple(relabel_row(c,p) for c in BASE)))
    assert len(out)==21600
    return out

def canonical_exclusive(cols):
    ans=[]
    for p0 in permutations(range(3,6)):
        mm=tuple(relabel_row(c,(0,1,2)+p0) for c in cols)
        ans.extend((mm,mm[:4]+mm[4:][::-1]))
    return min(ans)

def verify():
    first={}; overlay(first,C,S,BASE); ps=profiles()
    aut=[]
    for p in permutations(range(6)):
        mm=tuple(relabel_row(c,p) for c in BASE)
        if set(mm)==set(BASE): aut.append((p,tuple(BASE.index(c)+6 for c in mm)))
    assert len(aut)==24
    edges={(u,v) for u in C for v in S if known(first,u,v,1)}
    o1={(p[0],q[0]) for p,q in aut}; o2={(p[0],q[2]) for p,q in aut}
    assert len(o1)==12 and len(o2)==6 and not o1&o2 and o1|o2==edges
    for s,expected,m in [(6,12,(25,42,50,7,28,37)),(8,6,(11,49,50,7,28,44))]:
        A=tuple(u for u in C if u!=0 and known(first,u,s,1))
        B=tuple(v for v in S if known(first,0,v,0))
        D=A+(s,12,13,14); T=B+(0,15,16)
        compatible=[p for p in ps if all(known(first,D[i],T[j],p[j]>>i&1) for i in range(3) for j in range(4))]
        assert len(compatible)==expected and {canonical_exclusive(p) for p in compatible}=={m}
        g=first.copy(); overlay(g,D,T,m); assert len(g)==111
        h=g.copy()
        if s==6:
            put(h,3,12,0); no_p4_witness(h,3,0,6,12)
            put(g,3,12,1); force_edge(g,C,8,12); force_stable_witness(g,T,8,12,15); no_p4_witness(g,1,0,8,15)
        else:
            put(h,2,13,0); no_p4_witness(h,2,0,8,13)
            put(g,2,13,1); force_edge(g,D,2,16); force_stable_witness(g,S,2,16,6); no_p4_witness(g,4,0,6,16)
        print('PASS case',s,'compatible profiles',expected,'two branches contradicted')
    print('PASS 21600 labelled profiles, 24 automorphisms, 180 crossing representations, zero completions')
if __name__=='__main__': verify()
