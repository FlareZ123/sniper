#!/usr/bin/env python3
"""Exact rank-slack compression replay on literal PSD matroids."""
from collections import Counter, deque
from psd_bridge_descent_agent25 import bits, data, cycle_branch
import networkx as nx

def check(G):
    z=data(G)
    if z is None:return Counter()
    V,nb,H,comps,cy,r=z
    ct=Counter(positive_bases=1)
    circuits=[t for t in range(1,V+1) if cy[t]==t and r[t]==t.bit_count()-1]
    Cset=set(circuits)
    def close(S):
        return S | sum(1<<j for j in bits(V^S) if r[S|(1<<j)]==r[S])
    def basis(S,B):
        for j in bits(S&~B):
            if r[B|(1<<j)]>r[B]: B|=1<<j
        return B
    def fundamental(B,x):
        return x | sum(1<<j for j in bits(B) if r[(B^(1<<j))|x]==r[B])
    def shortest(Y,L,R):
        start=[j for j in bits(Y) if nb[j]&L]
        q=deque(start);paths={j:[j] for j in start}
        while q:
            j=q.popleft()
            if nb[j]&R:return paths[j]
            for k in bits(nb[j]&Y):
                if k not in paths:
                    paths[k]=paths[j]+[k];q.append(k)
        raise AssertionError('no path across split')
    for u,v in G.edges():
        U,VV=1<<u,1<<v;X=U|VV
        def detour(A):
            return any(c&nb[u] and c&nb[v] for c in comps(A&~X))
        ecs=[C for C in circuits if C&X==X]
        for A in range(1,V+1):
            if A&X!=X or cy[A]!=A or r[A]!=r[A^X]+1 or not detour(A):continue
            local=[C for C in ecs if C&A==C];assert local
            m=min(C.bit_count() for C in local)
            no_local=not any(detour(C) for C in local)
            for C in local:
                if C.bit_count()!=m or detour(C):continue
                W=A^X;B=C^X;s=r[A]-r[C];F=close(B);Y=W&~F
                nb[u]^=VV;nb[v]^=U
                L=next(c for c in comps(C) if c&U);R=C^L
                nb[u]^=VV;nb[v]^=U
                I,J=L^U,R^VV
                if F&W!=(close(I)|close(J))&W:
                    assert not no_local;continue
                assert s>=1
                ct['split_minimum_witnesses']+=1
                if no_local:ct['local_detour_free_cases']+=1
                path=shortest(Y,L,R);T=sum(1<<j for j in path);ell=len(path)
                assert all(not nb[j]&L for j in path[1:])
                assert all(not nb[j]&R for j in path[:-1])
                qrank=lambda Z:r[B|Z]-r[B]
                if qrank(T)==ell:
                    assert ell<=s
                    E=basis(W,B|T)^B;Q=B|E
                    assert r[Q]==r[W] and r[Q]==Q.bit_count()
                    D=0
                    for t in bits(T):
                        zs=[1<<j for j in bits(W&~Q) if fundamental(Q,1<<j)&(1<<t)]
                        assert zs
                        d=fundamental(Q,zs[0]);assert d in Cset
                        D|=d
                    A2=C|D
                    assert A2.bit_count()<=m+s+ell
                    assert A2.bit_count()-r[A2]<=ell+1
                    ct['independent_paths']+=1
                else:
                    assert qrank(T)==ell-1 and all(qrank(T^(1<<j))==ell-1 for j in bits(T))
                    assert ell<=s+1
                    t=T&-T;D=fundamental(B|(T^t),t)
                    assert D in Cset and D&Y==T
                    A2=C|D
                    assert A2==C|T and A2.bit_count()==m+ell
                    assert A2.bit_count()-r[A2]==2
                    ct['quotient_circuit_paths']+=1
                assert cy[A2]==A2 and detour(A2) and r[A2]==r[A2^X]+1
                assert A2&A==A2 and r[A2]<=r[A]
                if s!=1:continue
                assert A2.bit_count()==m+2 and A2.bit_count()-r[A2]==2
                ct['slack_one']+=1
                if not no_local:continue
                W2=A2^X
                Ds=[D for D in circuits if D&W2==D];assert len(Ds)==1
                D=Ds[0];P0=A2^D;assert P0&X==X
                ps=[A2^D for D in circuits if D&A2==D]
                assert len(ps)>=2 and sum(ps)==A2 and all(p for p in ps)
                assert all(p.bit_count()<=2 for p in ps if p!=P0)
                assert (A2^C) in ps and (A2^C).bit_count()==2
                assert all(not detour(A2^p) for p in ps if p!=P0)
                if len(ps)>=3:
                    assert sum(p.bit_count()==2 for p in ps if p!=P0)>=2
                    ct['multiple_pair_separator_cases']+=1
                if P0==X:ct['endpoint_class_exactly_two']+=1
                elif len(ps)==2:
                    assert r[D]==1;ct['rank_one_inactive_core']+=1
                else:ct['remaining_slack_one_profiles']+=1
    return ct

if __name__=='__main__':
    total=Counter()
    for G in nx.graph_atlas_g():
        if len(G)>=2 and nx.is_connected(G):total.update(check(G))
    print('atlas',dict(sorted(total.items())))
    for G in [nx.from_graph6_bytes(b'J@~OHz?Ge@?'),nx.from_graph6_bytes(b'H`^PHyG'),cycle_branch((4,4)),cycle_branch((4,5))]:
        c=check(G);assert c['positive_bases']==1
        print('larger',len(G),dict(sorted(c.items())));total.update(c)
    print('TOTAL',dict(sorted(total.items())))
    print('PASS')
