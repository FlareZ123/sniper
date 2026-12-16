#!/usr/bin/env python3
"""Independent exact regression for the k=5 reduction (stdlib only).

Enumerates local relation tables, bridges, all signed NAE formulas on 3 vars,
and tests concrete globally timed padded graphs with source bitset propagation.
Mathematical proof covers all sizes; regression does not enumerate all orders.
"""
from itertools import product, combinations
from collections import defaultdict, deque
import random


def nae(bits):
    return len(set(bits)) == 2


def sat_nae(formula, assignment):
    return all(nae([assignment[v] ^ s for v, s in c]) for c in formula)


def implication_ok(a, b, x, y):
    assert a[0] == b[1]
    g = a[0]
    assert len({g, a[1], b[0]}) == 3
    # The ternary selector chooses a two-element late subset. A fixed
    # singleton chooses g. All three singleton selections must fit.
    return any({a[x], b[y], g} <= set(p) for p in combinations((g, a[1], b[0]), 2))


def bridge(a, b, u, v):
    assert len({u, v}) == 2 and not ({u,v} & set(a+b))
    return [a, (u,a[0]), (v,u), (b[1],v), b]


def graph(formula):
    # Vertex names are integers; core budgets explicit.
    edges, budget, roles, head, boolpal, original, implications = [], {}, {}, {}, {}, {}, []
    checks, ys = [], []
    fresh_label = 3*len(formula)
    def node(role, b):
        x = len(budget); budget[x]=b; roles[x]=role; return x
    def edge(a,b):
        assert a != b; edges.append((a,b))
    def X(l):
        if l not in head:
            h=node('X',2); y=node('Y',2); edge(h,y); head[l]=h; ys.append(y)
        return head[l]
    def selector(pal):
        assert len(set(pal))==len(pal) in (2,3)
        b=len(pal); z=node('V'+str(b),b+2); u=node('U',b+1)
        edge(u,z); checks.append(u)
        for l in pal: edge(z,X(l))
        if b==2: boolpal[z]=tuple(pal)
        return z
    def pair(z,t):
        c=node('C',5); checks.append(c); edge(c,z); edge(c,t)
    byvar=defaultdict(list)
    for i,c in enumerate(formula):
        assert len({v for v,s in c})==3
        labels=[3*i+j for j in range(3)]
        t=selector(labels); zz=[]
        for j,(var,sign) in enumerate(c):
            pal=(labels[j], labels[(j+1)%3])
            if sign: pal=pal[::-1]
            z=selector(pal); byvar[var].append(z); zz.append(z); pair(z,t)
        original[t]=tuple(zz)
    def link(a,b):
        pa,pb=boolpal[a],boolpal[b]
        g=pa[0]; assert g==pb[1]
        assert len({g,pa[1],pb[0]})==3
        t=selector((g,pa[1],pb[0])); w=node('W',2); edge(w,X(g))
        pair(a,t); pair(b,t); pair(w,t)
        implications.append((a,b,t,w,g))
    bridges=[]
    for var,occ in byvar.items():
        if len(occ)<2: continue
        for a,b in zip(occ,occ[1:]+occ[:1]):
            p=bridge(boolpal[a],boolpal[b],fresh_label,fresh_label+1); fresh_label+=2
            middle=[selector(x) for x in p[1:-1]]; seq=[a]+middle+[b]
            bridges.append((var,tuple(middle)))
            for i,j in zip(seq,seq[1:]): link(i,j)
    s=node('s',0); t=node('t',2)
    def arbo(root, leaves, outward):
        if len(leaves)<=2:
            if outward: budget[root]=1+len(leaves)
            for l in leaves: edge(root,l) if outward else edge(l,root)
        else:
            if outward: budget[root]=3
            mid=len(leaves)//2
            for part in (leaves[:mid],leaves[mid:]):
                if len(part)==1: z=part[0]
                else:
                    z=node('signal' if outward else 'merge',0 if outward else 2)
                    arbo(z,part,outward)
                edge(root,z) if outward else edge(z,root)
    arbo(s,checks,True); arbo(t,ys,False); f=(t,s); edge(*f)
    assert len(set(edges))==len(edges)
    outgoing=defaultdict(list); indeg=[0]*len(budget)
    for a,b in edges:
        outgoing[a].append(b); indeg[b]+=1
    assert all(1+len(outgoing[a])<=budget[a]<=5 for a in budget)
    # Verify topological order after removing feedback arc.
    de=indeg[:]; de[s]-=1; q=deque(i for i,d in enumerate(de) if d==0); topo={}
    while q:
        a=q.popleft(); topo[a]=len(topo)
        for b in outgoing[a]:
            if (a,b)==f: continue
            de[b]-=1
            if de[b]==0:q.append(b)
    assert len(topo)==len(budget)
    # All core vertices lie on a path from s to t (except endpoints).
    fw={s}; bw={t}
    for a in sorted(topo,key=topo.get):
        if a in fw:fw.update(b for b in outgoing[a] if (a,b)!=f)
    for a in sorted(topo,key=topo.get,reverse=True):
        if any(b in bw for b in outgoing[a] if (a,b)!=f):bw.add(a)
    assert fw==bw==set(budget)
    assert max(indeg[a]+len(outgoing[a])+5-budget[a] for a in budget)<=21
    return locals()


def witness(g, assignment):
    # Boolean occurrence and auxiliary selectors have common value per variable.
    bits={}
    for var,occ in g['byvar'].items():
        for z in occ:bits[z]=assignment[var]
    for var,zz in g['bridges']:
        for z in zz:bits[z]=assignment[var]
    head, boolpal = g['head'],g['boolpal']
    chosen={z:{head[boolpal[z][x]]} for z,x in bits.items()}
    for z,zz in g['original'].items():
        req=set().union(*(chosen[a] for a in zz)); assert len(req)<=2
        avail=set(g['outgoing'][z]); chosen[z]=req|set(sorted(avail-req)[:2-len(req)])
    for a,b,z,w,label in g['implications']:
        req=chosen[a]|chosen[b]|{head[label]}; assert len(req)<=2
        avail=set(g['outgoing'][z]); chosen[z]=req|set(sorted(avail-req)[:2-len(req)])
    early,late=[],[]; f=g['f']; topo=g['topo']
    for a,b in g['edges']:
        if (a,b)==f:continue
        role=g['roles'][a]
        if role in ('V2','V3'): group=late if b in chosen[a] else early
        elif role in ('X','Y','merge','W'):group=late
        else:group=early
        group.append((a,b))
    core=sorted(early,key=lambda e:-topo[e[0]])+[f]+sorted(late,key=lambda e:-topo[e[0]])
    n=len(g['budget']); pads=[]
    for v,b in g['budget'].items():
        for _ in range(5-b):pads.append((v,n)); n+=1
    return n,pads+core,core


def reach_counts(n, order):
    # Forward propagation of source bitsets, exact chronological semantics.
    origins=[1<<i for i in range(n)]
    for a,b in order:origins[b]|=origins[a]
    cnt=[0]*n
    for mask in origins:
        while mask:
            lb=mask&-mask; cnt[lb.bit_length()-1]+=1; mask-=lb
    return cnt


def main():
    nrelations=0
    for bits in product(range(2),repeat=3):
        ss={ (i+bits[i])%3 for i in range(3)}
        assert (len(ss)<=2)==nae(bits); nrelations+=1
    # All overlap patterns between endpoint palettes, fresh bridge internals.
    for a in product(range(4),repeat=2):
        if a[0]==a[1]:continue
        for b in product(range(4),repeat=2):
            if b[0]==b[1]:continue
            p=bridge(a,b,4,5)
            for x,y in product(range(2),repeat=2):
                possible=False
                for mid in product(range(2),repeat=3):
                    bits=(x,)+mid+(y,)
                    ok=all(implication_ok(p[i],p[i+1],bits[i],bits[i+1]) for i in range(4))
                    possible|=ok
                    nrelations+=1
                assert possible==(not x or y)
    # All 256 subsets of the eight signed triples on three variables.
    clauses=[tuple((v,s) for v,s in enumerate(signs)) for signs in product(range(2),repeat=3)]
    rng=random.Random(451205); formulas=[]
    for mask in range(1,256):formulas.append([c for i,c in enumerate(clauses) if mask>>i&1])
    for _ in range(60):
        nv=rng.randint(3,6); nc=rng.randint(1,8)
        formulas.append([tuple((v,rng.randrange(2)) for v in rng.sample(range(nv),3)) for j in range(nc)])
    ng=nassign=0; max_n=max_deg=0
    for f in formulas:
        g=graph(f); ng+=1
        variables=sorted(g['byvar'])
        for vals in product(range(2),repeat=len(variables)):
            ass=dict(zip(variables,vals))
            # Exact clause condition for all assignments; implication-cycle
            # consistency verified by bridge truth table above.
            if not sat_nae(f,ass):continue
            n,order,core=witness(g,ass)
            rc=reach_counts(len(g['budget']),core)
            assert all(rc[v]<=b for v,b in g['budget'].items())
            assert max(reach_counts(n,order))<=5
            assert len(order)==len(set(order)); nassign+=1; max_n=max(max_n,n)
        max_deg=max(max_deg,max(g['indeg'][a]+len(g['outgoing'][a])+5-g['budget'][a] for a in g['budget']))
    print(f'PASS local/bridge truth-table rows={nrelations}; graphs={ng}; satisfying timed witnesses={nassign}; max vertices={max_n}; max degree={max_deg}')

if __name__=='__main__':main()
