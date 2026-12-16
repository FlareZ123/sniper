"""Independent exact rooted-fringe recursion and literal orbit checks.
Requires networkx for the unrooted tree enumeration; all weights are Fraction.
"""
from fractions import Fraction as F
from collections import defaultdict
from functools import lru_cache
import networkx as nx

@lru_cache(None)
def sz(T):
    return 1+sum(sz(c) for c in T)

@lru_cache(None)
def internal(T):
    return bool(T)+sum(internal(c) for c in T)

def replace(T,c,z):
    L=list(T)
    L.remove(c)
    L.append(z)
    return tuple(sorted(L))

@lru_cache(None)
def moves_subtree(T,a):
    # Nonroot vertex degree = 1 + number of children.
    out=[(tuple(sorted(T+((),))),len(T)+a)]
    for c in set(T):
        for z,w in moves_subtree(c,a):
            out.append((replace(T,c,z),w))
    return tuple(out)

@lru_cache(None)
def moves_fringe(H,a):
    out=[(tuple(sorted(H+(((),),))),a)]
    for c in set(H):
        for z,w in moves_subtree(c,a):
            out.append((replace(H,c,z),w))
    return tuple(out)

def nucleus(H):
    return 1+sum(internal(c) for c in H)

def coeffs(cap,a,maxk):
    buckets=[defaultdict(F) for _ in range(cap+1)]
    buckets[0][()]=F(1)
    w={}
    for h in range(cap+1):
        for H,incoming in buckets[h].items():
            q=sum(z for _,z in moves_fringe(H,a))
            val=incoming/(q-a) if h else incoming
            w[H]=val
            for G,z in moves_fringe(H,a):
                nh=sz(G)-1
                if nh<=cap and nucleus(G)<=maxk:
                    buckets[nh][G]+=val*z
    return w

def rising(a,n):
    x=F(1)
    for i in range(n):
        x*=a+i
    return x

def rootcode(G,v,p=None):
    return tuple(sorted(rootcode(G,u,v) for u in G[v] if u!=p))

def reps(G):
    out={}
    for v in G:
        out.setdefault(rootcode(G,v),v)
    return list(out.values())

def fringe_graph(H,N):
    G=nx.Graph()
    G.add_node(0)
    def add(T,p):
        v=len(G)
        G.add_edge(p,v)
        for c in T:
            add(c,v)
    for c in H:
        add(c,0)
    for _ in range(N-len(G)):
        add((),0)
    return G

def fringe_from_graph(G):
    return tuple(sorted(rootcode(G,v,0) for v in G[0] if G.degree(v)>1))

def literal(G,a):
    out=defaultdict(F)
    for v in reps(G):
        w=G.degree(v)+a-1
        H=G.copy()
        H.add_edge(v,len(G))
        out[fringe_from_graph(H)]+=w
    return dict(out)

def main():
    shifts=[F(1,2),F(1),F(2),F(3)]
    twohub_checks=0
    checks=0
    for a in shifts:
        w=coeffs(20,a,5)
        for n in range(1,20):
            H=(((),)*n,)
            assert w[H]==a/(2*a+1)*rising(a+1,n-1)/rising(2*a+2,n-1)
            twohub_checks+=1
        d=defaultdict(F)
        for H,v in w.items():
            d[nucleus(H)]+=v
        print("a, states, lower partial masses",a,len(w),[float(d[k]) for k in range(1,6)])
        for H in coeffs(8,a,5):
            h=sz(H)-1
            N=2*h+5
            G=fringe_graph(H,N)
            assert G.degree(0)>max(G.degree(v) for v in G if v)
            expect=defaultdict(F)
            expect[H]=G.degree(0)+a-1
            for H2,rate in moves_fringe(H,a):
                expect[H2]+=rate
            assert literal(G,a)==dict(expect)
            checks+=1
    ncheck=0
    for n in range(4,13):
        for G in nx.nonisomorphic_trees(n):
            k=sum(G.degree(v)>1 for v in G)
            if k<2:
                continue
            vs=reps(G)
            ell=sum(G.degree(v)==1 for v in vs)
            for a in shifts:
                W=sum(G.degree(v)+a-1 for v in vs)
                B=4*k+2*a*k+2*a
                assert 2*a*W<=a*ell*(n+B)
                ncheck+=1
    print("PASS twohub coefficients",twohub_checks,"literal transitions",checks,"hazards",ncheck)

if __name__=="__main__":
    main()
