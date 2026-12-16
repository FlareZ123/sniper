"""Exact signed pinned-spin factor criterion, matching construction and tests.

Python 3.10+, NetworkX 3.x. Edges are indexed triples (u,v,sign), sign 0
means equal incidence bits and 1 opposite. Loops contribute twice to degree.
Vertices in pins have exact spin 2*r-d; vertices in free have only red parity.
"""
from collections import Counter, defaultdict
from itertools import product
import random
import networkx as nx


def data(edges, pins, free):
    V = set(pins) | set(free)
    assert not set(pins) & set(free)
    d = Counter({v: 0 for v in V})
    for u,v,t in edges:
        assert u in V and v in V and t in (0,1)
        d[u] += 1; d[v] += 1
    p = dict(free)
    for v,s in pins.items():
        assert abs(s) <= d[v] and (d[v]+s)%2 == 0
        p[v] = ((d[v]+s)//2)%2
    assert all(x in (0,1) and x <= d[v] for v,x in p.items())
    assert (sum(p.values())-sum(t for u,v,t in edges))%2 == 0
    return V,d,p


def criterion(edges, pins, free):
    """Return (feasible, certificate). On failure certificate=(S,T,2*eta)."""
    V,d,p = data(edges,pins,free)
    G=nx.Graph(); G.add_nodes_from(V); G.add_edges_from((u,v) for u,v,t in edges)
    P=list(pins)
    for sides in product(range(3),repeat=len(P)):
        S={v for v,a in zip(P,sides) if a==1}
        T={v for v,a in zip(P,sides) if a==2}
        Z=S|T
        b=delta=0
        for u,v,t in edges:
            if (u in Z) != (v in Z): delta+=1
            if u in Z and v in Z and int((u in T)!=(v in T))==t: b+=1
        q=0
        for C in nx.connected_components(G.subgraph(V-Z)):
            parity=sum(p[v] for v in C)
            for u,v,t in edges:
                if u in C or v in C: parity += t
                if (u in C and v in T) or (v in C and u in T): parity += 1
            q += parity%2
        eta2=2*b+delta-2*q+sum(pins[v] for v in S)-sum(pins[v] for v in T)
        assert eta2%4==0, (edges,pins,free,S,T,eta2)
        if eta2<0: return False,(S,T,eta2)
    return True,None


def check(edges,pins,free,bits):
    d=Counter();r=Counter()
    for (u,v,t),(a,b) in zip(edges,bits):
        assert a in (0,1) and b in (0,1) and a^b==t
        d[u]+=1;d[v]+=1;r[u]+=a;r[v]+=b
    return all(2*r[v]-d[v]==s for v,s in pins.items()) and all(r[v]%2==p for v,p in free.items())


def brute(edges,pins,free):
    for xs in product((0,1),repeat=len(edges)):
        bits=[(a,a^t) for a,(u,v,t) in zip(xs,edges)]
        if check(edges,pins,free,bits):return bits
    return None


def construct(edges,pins,free):
    """Construct an exact factor by ordinary perfect matching on incidence ports."""
    V,d,p=data(edges,pins,free)
    # Each original vertex is ('v',v); each gadget is ('a',edge_index).
    E=[];ends=[];aux={}
    for i,(u,v,t) in enumerate(edges):
        U=('v',u);W=('v',v)
        if t==0 and u!=v:
            ends.append((len(E),len(E))); E.append((U,W))
        else:
            A=('a',i);aux[A]=t
            ends.append((len(E),len(E)+1));E.extend([(U,A),(A,W)])
    G=nx.Graph();inc=defaultdict(list)
    for i,(u,v) in enumerate(E):
        a=('port',i,0);b=('port',i,1);G.add_edge(a,b);inc[u].append(a);inc[v].append(b)
    for A in [('v',v) for v in V]+list(aux):
        n=len(inc[A])
        if A[0]=='v' and A[1] in pins:
            g=f=(n+pins[A[1]])//2
        else:
            g=p[A[1]] if A[0]=='v' else aux[A]
            f=n-((n-g)%2)
        assert 0<=g<=f<=n
        for j in range(n-f):
            a=('mand',A,j);G.add_node(a);G.add_edges_from((a,z) for z in inc[A])
        for j in range((f-g)//2):
            a=('opt',A,j,0);b=('opt',A,j,1);G.add_edge(a,b)
            G.add_edges_from((x,z) for x in (a,b) for z in inc[A])
    M=nx.max_weight_matching(G,maxcardinality=True)
    if 2*len(M)!=len(G):return None
    M={frozenset(e) for e in M}
    x=[int(frozenset((('port',i,0),('port',i,1))) in M) for i in range(len(E))]
    bits=[(x[i],x[j]) for i,j in ends]
    assert check(edges,pins,free,bits)
    return bits


def star_arithmetic():
    # Use the exact minimum internal positive-star penalty.
    # Label nonflexible high spins -3; low spins can be +/-1 (including free-offset pins).
    # The worst case bound uses only total high count and the tie rule.
    count=0;worst={}
    for d in range(3,34,2):
        for h in range(d+1):
            for K in range((h+1)//2+1):
                for centerhigh in (0,1):
                    if centerhigh>K or (2*K==h+1 and not centerhigh):continue
                    if K-centerhigh>h:continue
                    for t in range(h+1):
                        for Hleaf in range(min(t,K-centerhigh)+1):
                            if t-Hleaf>h-(K-centerhigh):continue
                            # Complement has cuts of size >=3, so use 3*2eta bound.
                            # Leaves only.
                            x=d*t-3*(t+2*Hleaf)
                            assert x>-12,(d,h,K,centerhigh,t,Hleaf,x)
                            # Center included. If d=3 and h=t=3, a higher-degree
                            # direct neighbor improves the total boundary by >=2.
                            H=Hleaf+centerhigh
                            penalty=2*min(Hleaf,3) if centerhigh else 0
                            x=d+(d-2)*t-3*(t+1+2*H)+3*penalty
                            if d==3 and h==t==3:x+=2
                            assert x>-12,(d,h,K,centerhigh,t,Hleaf,x)
                            count+=2;worst[d]=min(worst.get(d,1000),x)
    # Even star, minimum degree four. For d=4, full four-leaf star
    # includes a neighbor of degree >=6; if min >=6 no exception needed.
    for d in range(4,104,2):
        for h in range(d+1):
            for t in range(h+1):
                delta=d+(d-2)*t+(2 if d==4 and t==4 else 0)
                assert delta-4*(t+1)>-8
                assert d*t-4*t>=0
                count+=2
    return count,{d:worst[d] for d in (3,5,7,9,11)}


def random_factor_tests():
    rng=random.Random(2104114);yes=no=0;loops=0;all_pinned=0;complicated=0
    for _ in range(3600):
        n=rng.randrange(2,8);V=list(range(n))
        E=[(v,rng.randrange(v),rng.randrange(2)) for v in range(1,n)]
        E += [(rng.randrange(n),rng.randrange(n),rng.randrange(2)) for _ in range(rng.randrange(13-len(E)))]
        d=Counter(v for u,w,t in E for v in (u,w))
        P=set(rng.sample(V,rng.randrange(n+1)))
        if rng.random()<.35:
            # Plant feasible assignment, including loops, to cover positives.
            r=Counter()
            for u,v,t in E:
                x=rng.randrange(2);r[u]+=x;r[v]+=x^t
            pin={v:2*r[v]-d[v] for v in P};free={v:r[v]%2 for v in V if v not in P}
        else:
            pin={v:rng.randrange(-d[v],d[v]+1,2) for v in P}
            free={v:rng.randrange(2) for v in V if v not in P}
            mismatch=(sum((d[v]+s)//2 for v,s in pin.items())+sum(free.values())-sum(t for u,v,t in E))%2
            if mismatch:
                if free:free[next(iter(free))]^=1
                else:
                    v=next(iter(pin));pin[v]+=2 if pin[v]<d[v] else -2
        b=brute(E,pin,free);ok,cert=criterion(E,pin,free);m=construct(E,pin,free)
        assert ok==(b is not None)==(m is not None),(E,pin,free,cert,b,m)
        yes+=ok;no+=not ok;loops+=any(u==v for u,v,t in E);all_pinned+=not free
        G=nx.Graph();G.add_nodes_from(free);G.add_edges_from((u,v) for u,v,t in E if u in free and v in free)
        complicated+=nx.number_connected_components(G)>=3
    return dict(cases=yes+no,feasible=yes,infeasible=no,with_loops=loops,all_pinned=all_pinned,three_or_more_free_components=complicated)


def sharp_example():
    for q in range(3,31):
        E=[(0,v,0) for v in range(1,q+1) for _ in range(2)]
        pin={0:4};free={v:1 for v in range(1,q+1)}
        ok,cert=criterion(E,pin,free);assert not ok and cert[2]==-4
        assert construct(E,pin,free) is None


if __name__=='__main__':
    print(random_factor_tests(),flush=True)
    print('arithmetic',star_arithmetic(),flush=True)
    sharp_example();print('sharp family: 28 exact infeasible instances')
