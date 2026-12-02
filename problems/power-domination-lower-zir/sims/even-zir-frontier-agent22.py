#!/usr/bin/env python3
"""Literal closure diagnostics for the even-zir frontier (no external packages)."""
def graph(n, edges):
    g=[0]*n
    for a,b in edges:
        assert a!=b and not (g[a]>>b&1)
        g[a]|=1<<b; g[b]|=1<<a
    return g

def mask(xs): return sum(1<<x for x in set(xs))
def bits(x):
    while x:
        t=x&-x; yield t.bit_length()-1; x^=t

def closure(g, blue, inert=0, record=False):
    ff=[]
    while True:
        old=blue
        for v in bits(blue&~inert):
            w=g[v]&~blue
            if w and not w&(w-1):
                ff.append((v,w.bit_length()-1)); blue|=w
        if old==blue: return (blue,ff) if record else blue

def pd(g, seeds):
    initial=mask(seeds)
    for v in seeds: initial|=g[v]
    return closure(g,initial)

def attach(n, edges, P, groups):
    E=list(edges); D=[]; R=list(range(n,n+len(groups)))
    for w,A in zip(R,groups):
        E.extend((P[i],w) for i in A)
    m=n+len(groups)
    for p in P:
        d=m; D.append(d); E.extend([(p,d),(d,d+1),(d,d+2)]); m+=3
    g=graph(m,E)
    assert max(x.bit_count() for x in g)<=3
    return g,D,R

def test(n, edges, S, P, groups, expected, check_sparse=False):
    g,D,R=attach(n,edges,P,groups); C=(1<<n)-1; allv=(1<<len(g))-1
    sm=mask(S); pm=mask(P)
    assert closure(g,sm)==C
    for s in S: assert not (closure(g,sm^(1<<s))>>s&1)
    for v in range(len(g)):
        if sm>>v&1: continue
        T=sm|(1<<v)
        assert any(closure(g,T^(1<<t))>>t&1 for t in bits(T)), v
    base=pd(g,D); assert base!=allv
    best=[v for v in range(len(g)) if pd(g,D+[v])==allv]
    assert best and expected==len(S)+1
    # Every PDS must hit every disjoint support triple; replacing a leaf by
    # its support enlarges the initial observed set. Hence exact gamma_P.
    cg=graph(n,edges); owner={P[i]:a for a,A in enumerate(groups) for i in A}
    rules=[]; all_witnesses=0
    for s in S:
        c0=closure(cg,sm^(1<<s),pm)
        for a,A in enumerate(groups):
            missing=[i for i in A if not (c0>>P[i]&1)]
            if len(missing)!=1: continue
            j=missing[0]; p=P[j]
            v=next(bits(cg[p]))
            # At least one other port in this group is a genuine incoming witness.
            if not any((c0>>P[i]&1) and (c0&cg[P[i]]) for i in A if i!=j): continue
            end,ff=closure(cg,c0|(1<<p),pm,True)
            if end!=C: continue
            all_witnesses+=1
            req={p:0 for p in P}
            for x,y in reversed(ff):
                r=(1<<owner[y]) if y in owner else req[y]
                for z in bits(cg[y]&~(1<<x)&~pm): r|=req[z]
                req[x]=r
            r=req[v]; assert not(r>>a&1)
            prereq=[R[b] for b in bits(r)]
            assert pd(g,D+prereq)>>R[a]&1
            full_groups=mask(owner[p] for p in P if not(c0>>p&1))
            rules.append((a,r,full_groups))
    if check_sparse:
        assert all_witnesses and all(r.bit_count()>=2 and w.bit_count()>=3 for a,r,w in rules)
    print('n',len(g),'k',len(S),'literal maximal extensions',len(g)-len(S),
          'one-seed PDS choices',len(best),'witness rules',all_witnesses,
          'sparse rules',sum(r.bit_count()<=1 for a,r,w in rules),'PASS')
    if check_sparse: print('deletion-support/DAG obstruction rules',rules)

# 32-vertex connected exact k=6 example (two triple groups, matching edges).
test(12,[(i,i+6) for i in range(6)]+[(0,3),(1,4)],list(range(6)),list(range(6,12)),[[0,1,2],[3,4,5]],7)
# All genuine single-addition witnesses have >=3 deletion-support groups and
# the deterministic reverse DAG gives >=2 prerequisites, yet one seed works.
S=[0,3,5,12,14,16]; P=[2,4,11,13,15,20]
E=[(0,1),(1,2),(3,4),(5,6),(6,7),(7,8),(8,9),(9,10),(10,11),(12,13),(14,15),(16,17),(17,18),(18,19),(19,20),(12,1),(3,12),(16,10),(3,19),(16,14),(0,14)]
test(21,E,S,P,[[1,4],[0,5],[2,3]],7,True)
