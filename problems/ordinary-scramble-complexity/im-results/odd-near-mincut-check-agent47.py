#!/usr/bin/env python3
"""Finite tests of the ring-refinement and laminar-coverage theorem.
Python 3 + NetworkX 3.x. Exhaustive cut oracle; not the FPT algorithm.
"""
import itertools as it
import random
from collections import Counter
from functools import lru_cache
import networkx as nx

def canon(s,n):return min(s,((1<<n)-1)^s)
def crosses(a,b,F):return bool(a&b and a&(F^b) and (F^a)&b and F&~(a|b))
def graph(n,es):
    g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from((u,v) for u,v,w in es);return g

def allcuts(n,es,K):
    adj=[[] for _ in range(n)];deg=[0]*n
    for u,v,w in es:
        adj[u].append((v,w));adj[v].append((u,w));deg[u]+=w;deg[v]+=w
    s=d=0;ss={}
    for i in range(1,1<<(n-1)):
        bit=i&-i;j=bit.bit_length()-1
        diff=deg[j]-2*sum(w for v,w in adj[j] if s>>v&1)
        d+=-diff if s&bit else diff;s^=bit
        if d<K:ss[s]=d
    return ss

def cap(A,B,es):return sum(w for u,v,w in es if ((A>>u&1) and (B>>v&1)) or ((B>>u&1) and (A>>v&1)))
def check_ring(R,n,es,t):
    F=(1<<n)-1;assert len(R)>=4 and sum(R)==F and sum(x.bit_count() for x in R)==n
    g=graph(n,es)
    for i,A in enumerate(R):
        assert A.bit_count()>=2 and A.bit_count()%2==0 and cap(A,F^A,es)==2*t
        assert nx.is_connected(g.subgraph(v for v in range(n) if A>>v&1))
        for j in range(i):assert cap(A,R[j],es)==(t if (i-j)%len(R) in (1,len(R)-1) else 0)

def interval_cuts(R,n):
    return {canon(sum(R[(i+j)%len(R)] for j in range(l)),n) for i in range(len(R)) for l in range(1,len(R))}

def refine(R,U,n,es,t):
    F=(1<<n)-1;old=interval_cuts(R,n);new=[]
    for i,A in enumerate(R):
        P=A&U;Q=A&~U
        if not P or not Q:new.append(A);continue
        L=R[i-1];rr=R[(i+1)%len(R)]
        if cap(P,L,es)==t:P,Q=Q,P
        assert cap(Q,L,es)==t and cap(P,L,es)==0 and cap(P,rr,es)==t and cap(Q,rr,es)==0,(R,U,i,P,Q,t,es)
        assert cap(P,Q,es)==t
        new.extend((Q,P))
    assert len(new)>len(R);check_ring(new,n,es,t)
    assert old<=interval_cuts(new,n) and U in interval_cuts(new,n)
    return new

def maximal_ring(A,B,large,n,es,t,stats):
    F=(1<<n)-1;R=[A&B,A&~B,F&~(A|B),B&~A];check_ring(R,n,es,t)
    while True:
        I=interval_cuts(R,n);U=next((s for s in large if s not in I and not any(s&~x==0 or (F^s)&~x==0 for x in R)),None)
        if U is None:break
        R=refine(R,U,n,es,t);stats['refinements']+=1
    assert A in I and B in I
    for x in R:
        assert not any(crosses(x,s,F) for s in large)
    stats['rings']+=1;stats['beads']+=len(R)
    return tuple(R)

def witnesses(n,es,k):
    g=graph(n,es);F=(1<<n)-1
    return [tuple(sum(1<<v for v in C) for C in nx.connected_components(g.subgraph(v for v in range(n) if not(h>>v&1)))) for H in it.combinations(range(n),k-1) for h in [sum(1<<v for v in H)]]

def exact(n,es,k,cheap,W):
    F=(1<<n)-1;ss=sorted(cheap)
    @lru_cache(None)
    def lit(e):
        p=q=0
        for i,s in enumerate(ss):
            if not(e&~s):p|=1<<i
            elif not(e&s):q|=1<<i
        return p,q
    constraints={tuple(sorted(set(lit(e) for e in row))) for row in W}
    @lru_cache(None)
    def solve(p,q):
        best=None
        for row in constraints:
            cand=[];sat=False
            for a,b in row:
                if a&q or b&p:continue
                if not(a&~p or b&~q):sat=True;break
                cand.append((a,b))
            if sat:continue
            if not cand:return False
            if best is None or len(cand)<len(best):best=cand
            if len(best)==1:break
        return True if best is None else any(solve(p|a,q|b) for a,b in best)
    return solve(0,0)

def algorithm(n,es,k,cheap,large,L,rings,W,stats):
    F=(1<<n)-1;small=[s if s.bit_count()<=2 else F^s for s in cheap if min(s.bit_count(),n-s.bit_count())<=2]
    W=[tuple(e for e in row if all(e&~s for s in small)) for row in W]
    if any(not row for row in W):return False
    def hit(allowed):return all(any(all(e&s for s in allowed) for e in row) for row in W)
    # No-active-ring coverage: enumerate orientations only for this tiny oracle.
    for bits in range(1<<len(L)):
        chosen=[s if bits>>i&1 else F^s for i,s in enumerate(L)]
        if all(any(not(a&~s) or not(a&s) for a in chosen) for s in large) and hit(chosen):
            stats['laminar_yes']+=1;return True
    for R in rings:
        l=len(R);I=interval_cuts(R,n)
        # Active ring: exclude components wholly within one bead.
        rows=[tuple(e for e in row if sum(bool(e&x) for x in R)>=2) for row in W]
        if any(not row for row in rows):continue
        for p,q in it.combinations(range(l),2):
            # Links indexed by their preceding bead in clockwise cyclic order.
            A=list(range(p,q));B=list(range(p-1,-1,-1))+list(range(l-1,q-1,-1))
            assert len(A)+len(B)==l
            def pside(i,j):
                lo,hi=sorted([i,j]);s=sum(R[lo+1:hi+1]);return s if s&R[p] else F^s
            fixed=[pside(i,j) for arm in (A,B) for i,j in it.combinations(arm,2)]
            for pos in it.combinations(range(l),len(A)):
                PP=set(pos);word=[];ia=ib=0;BR=B[::-1]
                for z in range(l):
                    if z in PP:word.append(A[ia]);ia+=1
                    else:word.append(BR[ib]);ib+=1
                rank={x:j for j,x in enumerate(word)}
                chosen=fixed+[pside(i,j) if rank[j]<rank[i] else F^pside(i,j) for i in A for j in B]
                assert set(canon(s,n) for s in chosen)==I
                stats['shuffles']+=1
                if all(any(all(e&s for s in chosen) and (e&R[p] or e&R[q]) for e in row) for row in rows):
                    stats['ring_yes']+=1;return True
    return False

def test(n,es,stats,decision=False,W=None,expected=None):
    deg=[0]*n
    for u,v,w in es:deg[u]+=w;deg[v]+=w
    if not all(d%2 for d in deg):return
    # min degree is an odd candidate for the trivial global minimum cut.
    lam=min(deg);k=lam+2;t=(lam+1)//2
    if lam<3 or n<=8:return
    cheap=allcuts(n,es,k)
    if any(d<lam or d==lam and min(s.bit_count(),n-s.bit_count())!=1 for s,d in cheap.items()):return
    stats['graphs']+=1;stats['t'+str(t)]+=1;F=(1<<n)-1
    large=[s for s,d in cheap.items() if min(s.bit_count(),n-s.bit_count())>2]
    assert all(cheap[s]==2*t and s.bit_count()%2==0 for s in large)
    L=[s for s in large if not any(crosses(s,z,F) for z in large)]
    pairs=[(s,z) for s,z in it.combinations(large,2) if crosses(s,z,F)]
    stats['large_cuts']+=len(large);stats['crossing_pairs']+=len(pairs);rings=set()
    for s,z in pairs:
        R=maximal_ring(s,z,large,n,es,t,stats)
        # Dihedral-canonical order to deduplicate finite search.
        j=R.index(min(R));R=R[j:]+R[:j];R=min(R,(R[0],)+R[:0:-1]);rings.add(R)
    for R in rings:assert all(canon(x,n) in L or x.bit_count()==2 for x in R)
    if decision and n>=k:
        W=witnesses(n,es,k) if W is None else W;a=exact(n,es,k,cheap,W);b=algorithm(n,es,k,cheap,large,L,rings,W,stats)
        if expected is not None:assert a==expected
        assert a==b,(n,es,k,a,b,L,rings)
        stats['decisions']+=1;stats['yes']+=a

def ring_graph(t,l):
    assert l%2==0;es=[(2*i,2*i+1,t-1) for i in range(l)]
    for i in range(l):
        a=1 if i%2 else t-1;es.extend([(2*i,2*((i+1)%l),a),(2*i+1,2*((i+1)%l)+1,t-a)])
    return 2*l,es

def extension(G,rng):
    G=G.copy();es=list(G.edges);e,f=rng.choice([(e,f) for e,f in it.combinations(es,2) if not set(e)&set(f)]);n=len(G);G.remove_edges_from([e,f]);G.add_edges_from([(n,e[0]),(n,e[1]),(n+1,f[0]),(n+1,f[1]),(n,n+1)]);return G

def run():
    rng=random.Random(471205);stats=Counter()
    for n in range(10,19,2):
        for i in range(60):
            G=nx.convert_node_labels_to_integers(nx.cubical_graph());
            for _ in range((n-8)//2):G=extension(G,rng)
            test(n,[(u,v,1) for u,v in G.edges],stats,n<=12)
            G=nx.random_regular_graph(3,n,seed=rng.randrange(1<<32));test(n,[(u,v,1) for u,v in G.edges],stats,n<=12)
            # Parity-preserving perturbations, allowing high-degree vertices.
            es=[(u,v,1+2*(rng.random()<.3)) for u,v in G.edges];test(n,es,stats,n<=12)
        for d in (5,7):
            for i in range(10):
                G=nx.random_regular_graph(d,n,seed=rng.randrange(1<<32));test(n,[(u,v,1) for u,v in G.edges],stats,n<=12)
    for t in range(2,7):
        for l in (6,8):
            n,es=ring_graph(t,l);test(n,es,stats,n<=12)
    # Laminar but not graph-cactus: three 4-cycles, each attached to two
    # singletons and to the preceding/following cycle.
    es=[(2+4*i+j,2+4*i+(j+1)%4,1) for i in range(3) for j in range(4)]
    es += [(0,2+4*i,1) for i in range(3)]+[(1,3+4*i,1) for i in range(3)]+[(4+4*i,5+4*((i+1)%3),1) for i in range(3)]
    test(14,es,stats,True)
    # Active ring is genuinely necessary: four robust 4-port beads and two
    # singleton degree-3 leaves. Every bead is hittable by its four core ports;
    # six disjoint paths supported on three cyclic sectors give order >= 6.
    es=[(4*i+j,4*i+h,2) for i in range(4) for j,h in it.combinations(range(4),2)]
    es += [(4*i+2+j,4*((i+1)%4)+j,1) for i in range(4) for j in range(2)]
    es += [(0,16,3),(0,17,3)]
    old_ring_yes=stats['ring_yes'];test(18,es,stats,True)
    assert stats['ring_yes']==old_ring_yes+1
    # Parity completion, with eggs restricted to the original vertices.
    for i in range(240):
        n=rng.choice((8,9,10));G=nx.gnp_random_graph(n,rng.uniform(.36,.75),seed=rng.randrange(1<<32))
        if not nx.is_connected(G):continue
        es=[(u,v,1) for u,v in G.edges];deg=dict(G.degree);lam=min(deg.values())
        if lam<3 or lam%2==0 or lam+2>n or all(x%2 for x in deg.values()):continue
        k=lam+2;cheap=allcuts(n,es,k)
        if any(d<lam or d==lam and min(s.bit_count(),n-s.bit_count())!=1 for s,d in cheap.items()):continue
        new=es.copy();N=n;leaf={}
        for v in range(n):
            if deg[v]%2==0:leaf[v]=N;new.append((v,N,k));N+=1
        lifted={canon(s+sum(1<<j for v,j in leaf.items() if s>>v&1),N):d for s,d in cheap.items()}
        assert allcuts(N,new,k)==lifted
        W=witnesses(n,es,k);ans=exact(n,es,k,cheap,W)
        test(N,new,stats,True,W,ans);stats['parity_completions']+=1
    print(dict(sorted(stats.items())));print('PASS')
if __name__=='__main__':run()
