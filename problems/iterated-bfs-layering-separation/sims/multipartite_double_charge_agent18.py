"""Distinct regression: arbitrary multipartite repeat budget, deletion-time clique
charge, two representatives and oriented biclique marginal charge.  Does not
simulate exact rank; checks necessary sphere-descent facts. Python + NetworkX.
"""
from collections import Counter, defaultdict
from itertools import combinations
from fractions import Fraction
from math import comb, factorial, prod
import random
import networkx as nx

rng = random.Random(2026120719)
checks = Counter()


def byblock(H, owner):
    z = defaultdict(set)
    for v in H:
        z[owner[v]].add(v)
    return z


def live(H, owner, part):
    return {T for T,V in byblock(H,owner).items() if len({part[v] for v in V})>1}


def dist(H, root):
    return nx.multi_source_dijkstra_path_length(H,root,weight=None)


def clique_number_count(V,part,k):
    # Elementary symmetric function of the class sizes, k=0 -> 1.
    coef=[1]+[0]*k
    for n in Counter(part[v] for v in V).values():
        for i in range(k,0,-1): coef[i]+=n*coef[i-1]
    return coef[k]


def g(t,k,c,D):
    if k==1:return Fraction(1)
    b=max(0,t-1-c)
    return Fraction(prod(max(0,b-i*D) for i in range(k-1)),factorial(k-1))


def choose(n,k):return comb(n,k) if 0<=k<=n else 0


def check(H0,chain,owner,part,c,bip):
    graphs=[H0]
    ds=[]
    for root,h,V in chain:
        H=graphs[-1]; d=dist(H,root)
        assert h>=3 and set(V) in [set(C) for C in nx.connected_components(H.subgraph([x for x in H if d[x]==h]))]
        graphs.append(H.subgraph(V).copy());ds.append(d)
    q=[len(live(H,owner,part)) for H in graphs]
    assert all(x>=y for x,y in zip(q,q[1:]))
    blocks=byblock(H0,owner)
    lifetimes={T:0 for T in live(H0,owner,part)}
    for t,H in enumerate(graphs):
        for T in live(H,owner,part):lifetimes[T]=t
    reps={}
    for T,L in lifetimes.items():
        V=byblock(graphs[L],owner)[T]
        x=min(V)
        reps[T]=(x,min(v for v in V if part[v]!=part[x])) if bip else (x,)
    D=max([1]+[n for T in lifetimes for n in Counter(part[v] for v in blocks[T]).values()])
    internal,external=defaultdict(set),defaultdict(set)
    ev=[];witness_uses=defaultdict(list);p_when={};w_when={};quota=Counter()
    for t,((root,h,V),H,H1,d) in enumerate(zip(chain,graphs,graphs[1:],ds),1):
        small=byblock(H1,owner);large=byblock(H,owner)
        for T in live(H1,owner,part):
            m=min(d[x] for x in large[T]);assert m in (h-1,h)
            if not bip:
                x=reps[T][0]
                # For the one-event theorem use nearest internal p even
                # if the representative is not adjacent to it.
                if m==h:
                    quota[T,0]+=1
                    continue
                ps=[(min(v for v in large[T] if d[v]==h-1),0)]
            else:
                ps=[]
                for i,x in enumerate(reps[T]):
                    pp=[p for p in H[x] if d[p]==h-1 and owner[p]==T]
                    if pp:ps.append((min(pp),i))
                    else:
                        quota[T,i]+=1
                        assert any(d[p]==h-1 and owner[p]!=T for p in H[x])
                assert len(set(p for p,i in ps))==len(ps)
            for p,i in ps:
                assert m==h-1
                w=min(x for x in H[p] if d[x]==h-2);W=owner[w]
                assert W!=T and p not in H1 and w not in H1
                assert all(part[z]==part[w] for z in small.get(W,set()))
                assert W not in live(H1,owner,part)
                assert p not in p_when and p not in w_when
                p_when[p]=t
                assert w not in p_when and (w not in w_when or w_when[w]==t)
                w_when[w]=t
                internal[T].add(p);external[W].add(w)
                witness_uses[W].append((t,T,w,p))
                ev.append((t,T,W,p,w))
        checks['descents']+=1
    assert all(x<=c for x in quota.values())
    assert all(not internal[T]&external[T] for T in blocks)
    # A witness is deleted at a single step and sees distinct p's.
    assert max(Counter(w for t,T,W,p,w in ev).values(),default=0)<=c
    assert len({tuple(sorted((p,w))) for t,T,W,p,w in ev})==len(ev)
    for W,recs in witness_uses.items():
        t0=min(t for t,T,w,p in recs)
        later=[(t,T,w,p) for t,T,w,p in recs if t>t0]
        assert all(t<=lifetimes.get(W,0)+c+2 for t,T,w,p in recs)
        if W in lifetimes: assert len(later)<=c*D
        else: assert t0<=c+2
        for t,T,w,p in later:
            # After collapse the witness needs an external predecessor,
            # leaving at most c-1 edges for the events at that step.
            assert Counter(w for u,S,w,p in later)[w]<=c-1
    # Per-pair repeat bound for the one-event version; in two-event version
    # two p's may be charged at a step for the same retained block.
    pairs=Counter(tuple(sorted((T,W))) for t,T,W,p,w in ev)
    assert max(pairs.values(),default=0)<=c*(2 if bip else 1)
    if not bip:
        late=[(t,T,W,p,w) for t,T,W,p,w in ev if t>c+2]
        assert all(W in lifetimes for t,T,W,p,w in late)
        assert len(late)-len({tuple(sorted((T,W))) for t,T,W,p,w in late}) <= c*D*q[0]
    # Assign k-cliques to selected latest-deletion vertices. Earlier internal
    # neighbors are numerous because every survivor loses a predecessor.
    when={**p_when,**w_when}
    for k in range(1,5):
        exact=sum(clique_number_count(V,part,k) for V in blocks.values())
        charged=0
        for v,t in when.items():
            older={u for u in H0[v] if owner[u]==owner[v] and u not in graphs[t-1]}
            assert len(older)>=max(0,t-1-c)
            charged+=clique_number_count(older,part,k-1)
            assert clique_number_count(older,part,k-1)>=g(t,k,c,D)
        # Distinct assigned cliques have different strictly latest vertices.
        assert exact>=charged
        reward=sum(g(t,k,c,D) for t,T,W,p,w in ev)
        assert c*charged>=(c+1)*reward
        rhs=sum((2 if bip else 1)*g(u,k,c,D)*q[u+c] for u in range(1,len(q)-c))
        assert reward>=rhs
        checks['clique_charges']+=1
    if bip:
        for T,L in lifetimes.items():
            B=max(0,L-c)
            classes=set(part[v] for v in blocks[T]);assert len(classes)==2
            for A in classes:
                assert sum(part[v]==A for v in internal[T])>=B
                assert sum(part[v]==A for v in blocks[T])>=B+sum(part[v]==A for v in external[T])
        for s,t in [(1,1),(1,3),(2,2),(2,3)]:
            def F(B):return choose(B,s)*choose(B,t)
            def mu(B):return min(choose(B,s-1)*choose(B,t),choose(B,s)*choose(B,t-1))
            exact=0
            for T,V in blocks.items():
                sizes=[n for _,n in sorted(Counter(part[v] for v in V).items())]
                if len(sizes)==2:exact+=choose(sizes[0],s)*choose(sizes[1],t)
            base=sum(F(max(0,L-c)) for L in lifetimes.values())
            bonus=sum(mu(max(0,u-2*c-2)) for u,T,W,p,w in ev)
            assert c*exact>=c*base+bonus
            rhs=sum((c*(F(u)-F(u-1))+2*mu(max(0,u-2*c-2)))*q[u+c] for u in range(1,len(q)-c))
            assert c*base+bonus>=rhs
            checks['biclique_charges']+=1
    checks['events']+=len(ev);checks['chains']+=1
    checks['max_depth']=max(checks['max_depth'],len(chain))


def gen(c,bip):
    H=nx.Graph();owner={};part={};blocks=[]
    for T in range(rng.randrange(4,10)):
        k=rng.randrange(1,3 if bip else 6)
        B=[]
        for j in range(k):
            vs=list(range(len(owner),len(owner)+rng.randrange(1,8)))
            owner.update({v:T for v in vs});part.update({v:j for v in vs})
            H.add_nodes_from(vs);H.add_edges_from((x,y) for x in B for y in vs);B.extend(vs)
        blocks.append(B)
    d=Counter()
    for T in range(1,len(blocks)):
        W=rng.randrange(T)
        ps=[(x,y) for x in blocks[T] for y in blocks[W] if d[x]<c and d[y]<c]
        if ps:
            x,y=rng.choice(ps);H.add_edge(x,y);d[x]+=1;d[y]+=1
    for i in range(3*len(blocks)):
        T,W=rng.sample(range(len(blocks)),2)
        ps=[(x,y) for x in blocks[T] for y in blocks[W] if d[x]<c and d[y]<c and not H.has_edge(x,y)]
        if ps:
            x,y=rng.choice(ps);H.add_edge(x,y);d[x]+=1;d[y]+=1
    return H.subgraph(max(nx.connected_components(H),key=len)).copy(),owner,part


def chain_for(H,owner,part):
    out=[]
    for j in range(6):
        roots=[(v,) for v in H]+list(H.edges())
        opts=[]
        for root in rng.sample(roots,min(25,len(roots))):
            d=dist(H,root)
            for h in range(3,max(d.values())+1):
                for V in nx.connected_components(H.subgraph([x for x in H if d[x]==h])):
                    if live(H.subgraph(V),owner,part):opts.append((root,h,V))
        if not opts:break
        root,h,V=rng.choice(opts);out.append((root,h,V));H=H.subgraph(V).copy()
    return out


if __name__=='__main__':
    # Both predecessor events in one retained K_2,2 use the same w.
    H=nx.Graph([(0,1),(1,2),(1,3),(2,3),(2,5),(3,4),(4,5)])
    owner={0:0,1:1,2:2,3:2,4:2,5:2};part={0:0,1:0,2:0,3:1,4:0,5:1}
    # w=1 has three external edges (root predecessor and two p's).
    check(H,[((0,),3,{4,5})],owner,part,3,True)
    for c in range(1,6):
        for bip in (False,True):
            for i in range(100):
                H,owner,part=gen(c,bip)
                check(H,chain_for(H,owner,part),owner,part,c,bip)
    print('PASS',dict(sorted(checks.items())))
