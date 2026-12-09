"""Solver-free exhaustive incidence certificates for <=5 direct links."""
from itertools import combinations_with_replacement, permutations
from collections import Counter
from fractions import Fraction as Q
import networkx as nx

def canon_tree(g):
    def code(u,p):return '('+''.join(sorted(code(v,u) for v in g[u] if v!=p))+')'
    return min(code(u,-1) for u in nx.center(g))

def binary(n):
    trees=[nx.Graph([(0,3),(1,3),(2,3)])]
    for k in range(3,n):
        new={}
        for g in trees:
            for a,b in g.edges:
                h=g.copy();i=len(g);h.remove_edge(a,b);h.add_edges_from([(a,i),(b,i),(i,i+1)])
                new[canon_tree(h)]=h
        trees=list(new.values())
    return trees

def splits(t):
    leaves=[u for u in t if t.degree(u)==1];out=[]
    for a,b in t.edges:
        if t.degree(a)==1 or t.degree(b)==1:continue
        h=t.copy();h.remove_edge(a,b);s=nx.node_connected_component(h,a)
        out.append(tuple(i for i,u in enumerate(leaves) if u in s))
    return out

def matchings(a):
    if not a:yield [];return
    x,*rest=a
    for i,y in enumerate(rest):
        for m in matchings(rest[:i]+rest[i+1:]):yield [(x,y)]+m

def minimal(a):
    a=set(a);return tuple(sorted(v for v in a if not any(w!=v and w&v==w for w in a)))

def subsets(z):
    z=list(z)
    for mask in range(1<<len(z)):
        yield minimal(v for i,pair in enumerate(z) if mask>>i&1 for v in pair)

def perm_mask(a,p):return sum(1<<p[i] for i in range(5) if a>>i&1)

def canon(a,ps):return min(tuple(sorted(perm_mask(v,p) for v in a)) for p in ps)

def tau(a):return min(b.bit_count() for b in range(32) if all(b&v for v in a))

def connected():
    fam=set();trees=binary(10);assert len(trees)==11
    for t in trees:
        cuts=[set(s) for s in splits(t)]
        for m in matchings(list(range(10))):
            vals=set()
            for s in cuts:
                v=sum(1<<i for i,(a,b) in enumerate(m) if (a in s)!=(b in s))
                if v.bit_count()>=2:vals.add((v,))
            fam.update(subsets(vals))
    assert Counter(tau(a) for a in fam)=={0:1,1:342,2:1285,3:149}
    ps=list(permutations(range(5)));hard={canon(a,ps) for a in fam if tau(a)==3}
    # Numerators in exact duals (denominator 2 except two exceptional rows).
    cert={
      (3,5,6,9,10,17,20):(2,(0,1,0,0,2,1,1)),
      (3,5,6,9,10,20):(2,(1,0,0,1,1,2)),
      (3,5,6,9,17,24):(2,(1,1,1,0,0,2)),
      (3,5,6,9,18,24):(2,(1,1,1,0,0,2)),
      (3,5,6,9,24):(2,(1,1,1,0,2)),
      (3,5,6,24):(2,(1,1,1,2)),
      (3,5,10,20,24):(2,(1,1,1,1,1)),
      (3,5,10,20,25):(3,(1,1,2,2,1)),
      (3,5,14,22,24):(4,(2,2,1,1,3))}
    assert hard==set(cert)
    for a,(d,y) in cert.items():
        assert len(y)==len(a) and all(v>=0 for v in y)
        assert all(sum(y[j] for j,v in enumerate(a) if v>>i&1)<=d for i in range(5))
        assert Q(sum(y),d)>=Q(9,4)
    # Exact matching primal certificates for exceptional fractional optima.
    for a,d,x in [((3,5,10,20,25),3,(1,2,2,1,1)),((3,5,14,22,24),4,(3,1,1,2,2))]:
        assert all(sum(x[i] for i in range(5) if v>>i&1)>=d for v in a)
        assert sum(x)==sum(cert[a][1])
    print('connected',len(fam),'hard',len(hard),'certified max gap 3/4')

def component_families(e,internals):
    labels=list(range(e))+[i for i in internals for _ in range(2)];fam=set()
    for t in binary(len(labels)):
        cuts=splits(t)
        for p in set(permutations(labels)):
            vals=set()
            for s in cuts:
                c=Counter(p[i] for i in s);b=sum(1<<j for j in internals if c[j]==1)
                a=sum(1<<j for j in range(e) if c[j]==1)
                aa=a|b;bb=(((1<<e)-1)^a)|b
                if aa.bit_count()>=2 and bb.bit_count()>=2:vals.add(tuple(sorted((aa,bb))))
            fam.update(subsets(vals))
    return fam

def disconnected():
    expected={(3,0):(17,9,8),(3,1):(13,10,3),(4,0):(14,12,2),(5,0):(8,8,0)}
    for (e,s),exp in expected.items():
        F=component_families(e,range(e,e+s));G=component_families(e,range(e+s,5))
        ps=[p+q+r for p in permutations(range(e)) for q in permutations(range(e,e+s)) for r in permutations(range(e+s,5))]
        H={canon(minimal(a+b),ps) for a in F for b in G};cross=(1<<e)-1;counts=Counter()
        for a in H:
            # exhibit an integral 0/1 augmentation of cost <=3
            i=min(b.bit_count() for b in range(32) if (b&cross).bit_count()>=2 and all(b&v for v in a))
            assert i in (2,3);counts[i]+=1
            if i==2:continue # component cut alone lower bounds cost by 2
            rows=a+(cross,);rhs=(1,)*len(a)+(2,)
            # Find half-integral dual certificate of value >=5/2, by multiset of rows.
            assert any(sum(rhs[j] for j in c)>=5 and all(sum(rows[j]>>k&1 for j in c)<=2 for k in range(5))
                       for l in range(1,6) for c in combinations_with_replacement(range(len(rows)),l))
        assert (len(H),counts[2],counts[3])==exp
        print('disconnected',e,s,len(H),dict(counts),'certified gap <=1/2')

if __name__=='__main__':
    connected();disconnected()
