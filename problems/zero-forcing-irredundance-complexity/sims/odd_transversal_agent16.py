#!/usr/bin/env python3
"""Exact Graph Atlas diagnostics and connected cactus witnesses. Requires networkx."""
import networkx as nx

def bits(x):
    while x:
        b=x&-x; yield b.bit_length()-1; x^=b

def masks(g):
    return [sum(1<<j for j in g[i]) for i in range(len(g))]

def state_ir(adj,E,D):
    V=(1<<len(adj))-1; F=V^E^D; R=V^E
    for e in bits(E): R &= ~adj[e]
    for c in bits(F):
        T=D|(1<<c)
        while True:
            remove=0
            for row in bits(R):
                k=adj[row]&T
                if k and not (k&(k-1)): remove |= k
            if not remove: break
            if remove&(1<<c): return False
            T &= ~remove
    return True

def state_maximal(adj,E,D):
    return (state_ir(adj,E,D) and
            all(not state_ir(adj,E^(1<<e),D|(1<<e)) for e in bits(E)) and
            all(not state_ir(adj,E,D^(1<<d)) for d in bits(D)))

def alpha_table(adj):
    a=[0]*(1<<len(adj))
    for S in range(1,len(a)):
        b=S&-S; v=b.bit_length()-1
        a[S]=max(a[S^b],1+a[(S^b)&~adj[v]])
    return a

def bipartite_mask(adj,S):
    unseen=S; colors={}
    while unseen:
        root=(unseen&-unseen).bit_length()-1
        colors[root]=0; todo=[root]; unseen^=1<<root
        while todo:
            v=todo.pop()
            for w in bits(adj[v]&S):
                if w in colors:
                    if colors[w]==colors[v]: return False
                else:
                    colors[w]=1-colors[v]; unseen^=1<<w; todo.append(w)
    return True

def atlas_check():
    ng=ns=tight=0
    for g in nx.graph_atlas_g():
        if not len(g) or min(dict(g.degree()).values())==0: continue
        adj=masks(g); V=(1<<len(g))-1; a=alpha_table(adj); tau=len(g)-a[V]
        delta=max(L.bit_count()-2*a[L] for L in range(V+1))
        octn=len(g)-max(L.bit_count() for L in range(V+1) if bipartite_mask(adj,L))
        assert 0<=delta<=octn
        best=2*len(g)
        for E in range(V+1):
            C=V^E; D=C
            while True:
                if state_maximal(adj,E,D):
                    ns+=1; R=V^E; J=0
                    for e in bits(E):
                        R &= ~adj[e]
                        if adj[e]&E: J |= 1<<e
                    P=0
                    for e in bits(J):
                        pr=[v for v in bits(V^E) if adj[v]&E==1<<e]
                        assert len(pr)>=2
                        P |= (1<<pr[0])|(1<<pr[1])
                    K=J|P|R
                    assert K.bit_count()==3*J.bit_count()+R.bit_count()
                    s=2*C.bit_count()-D.bit_count(); slack=R.bit_count()-D.bit_count()
                    assert slack>=0
                    assert s>=2*tau+J.bit_count()+2*a[K]-K.bit_count()+slack
                    I=E^J; U=V^I
                    for i in bits(I): U &= ~adj[i]
                    assert K&~U==0
                    assert s>=2*tau+J.bit_count()+2*a[U]-U.bit_count()+slack+(U.bit_count()-K.bit_count())
                    assert s>=2*tau-delta+J.bit_count()+slack
                    assert s>=2*tau-octn
                    best=min(best,s)
                if not D: break
                D=(D-1)&C
        assert best<=2*tau
        tight+=best==2*tau-octn; ng+=1
    print(f'atlas: {ng} bases, {ns} maximal states, {tight} tight OCT bounds PASS',flush=True)

def family(lengths):
    g=nx.Graph(); E=set(); D=set(); F=set(); roots=[]
    for ell in lengths:
        assert ell>=3 and ell%2
        v=len(g); cyc=list(range(v,v+ell)); nx.add_cycle(g,cyc)
        p,e=v+ell,v+ell+1; g.add_edges_from([(cyc[0],p),(p,e)])
        D.update(cyc); F.add(p); E.add(e); roots.append(p)
    if len(roots)>=2:
        spine=list(range(len(g),len(g)+2*len(roots)-1)); nx.add_path(g,spine)
        E.update(spine[::2]); F.update(spine[1::2]); g.add_edges_from(zip(roots,spine[::2]))
    return g,E,D,F

def direct_closure(adj,blue):
    V=(1<<len(adj))-1
    while True:
        new=blue
        for v in bits(blue):
            white=adj[v]&(V^blue)
            if white and not (white&(white-1)): new |= white
        if new==blue: return blue
        blue=new

def actual_maximal(g,E,D,F):
    adj=[]
    for v in range(len(g)):
        nb=sum(3<<(2*w) for w in g[v]); adj.extend((nb,nb))
    S=sum(1<<(2*v) for v in D)|sum(3<<(2*v) for v in F); V=(1<<len(adj))-1
    def ir(T):
        return all(not (direct_closure(adj,T^(1<<v))&(1<<v)) for v in bits(T))
    return ir(S) and all(not ir(S|(1<<v)) for v in bits(V^S))

def family_check():
    cases=[[ell] for ell in (3,5,7,9,21,51)]
    cases += [[3+2*((i+j)%5) for i in range(r)] for r in range(2,7) for j in range(5)]
    for lengths in cases:
        g,E,D,F=family(lengths); r=len(lengths); s=len(D)+2*len(F)
        a=sum((ell+1)//2 for ell in lengths)+(r if r>=2 else 0)
        assert s==2*(len(g)-a)-r
        assert nx.is_connected(g) and max(dict(g.degree()).values())<=3
        assert len({frozenset(g[v]) for v in g})==len(g)
        assert state_maximal(masks(g),sum(1<<v for v in E),sum(1<<v for v in D))
        assert actual_maximal(g,E,D,F)
        if len(g)<=16: assert alpha_table(masks(g))[-1]==a
    print(f'family: {len(cases)} compressed and actual-vertex maximality checks PASS',flush=True)


def weighted_mixed_check():
    import itertools
    cases=states=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<2 or n>5 or min(dict(g.degree()).values())==0: continue
        adj=masks(g); V=(1<<n)-1
        for w in itertools.product((2,3),repeat=n):
            if len(set(w))==1: continue
            W=sum(w); al=[0]*(V+1)
            for L in range(1,V+1):
                b=L&-L; v=b.bit_length()-1
                al[L]=max(al[L^b],w[v]+al[(L^b)&~adj[v]])
            delta=max(L.bit_count()-al[L] for L in range(V+1))
            idx=[]; k=0
            for t in w: idx.append(((1<<t)-1)<<k); k+=t
            blow=[]
            for v in range(n): blow.extend([sum(idx[j] for j in g[v])]*w[v])
            valid={}
            def ir(s):
                return all(not (direct_closure(blow,s^(1<<v))&(1<<v)) for v in bits(s))
            def state(s):
                if s not in valid:
                    S=0
                    for v,c in enumerate(s):
                        b=idx[v]&-idx[v]; S |= ((1<<c)-1)*b
                    valid[s]=ir(S)
                return valid[s]
            best=W
            for s in itertools.product(*(range(t+1) for t in w)):
                if not state(s): continue
                if any(state(s[:i]+(s[i]+1,)+s[i+1:]) for i in range(n) if s[i]<w[i]): continue
                states+=1; E=sum(1<<i for i in range(n) if s[i]==0)
                A=sum(1<<i for i in range(n) if 0<s[i]<=w[i]-2)
                B=sum(1<<i for i in range(n) if s[i]==w[i]-1)
                assert all(s[a]==w[a]-2 for a in bits(A))
                L=E|A; N=0
                for v in bits(L): N|=adj[v]
                J=E&N; R=V&~(E|N); P=0
                assert all(w[j]==2 for j in bits(J))
                for e in bits(J|A):
                    pr=[v for v in bits(V^E) if adj[v]&L==1<<e]
                    assert len(pr)>=2
                    P|=(1<<pr[0])|(1<<pr[1])
                K=J|P|R; slack=R.bit_count()-B.bit_count()
                assert slack>=0 and K.bit_count()==3*J.bit_count()+2*A.bit_count()+R.bit_count()
                assert sum(s)>=W-al[V]+J.bit_count()+slack+al[K]-K.bit_count()
                I=E^J; U=V^I
                for i in bits(I): U &= ~adj[i]
                assert K&~U==0 and A&~U==0
                assert sum(s)>=W-al[V]+J.bit_count()+slack+al[U]-K.bit_count()
                assert sum(s)>=W-al[V]-delta+J.bit_count()+slack
                if nx.is_bipartite(g) and sum(s)==W-al[V]:
                    assert not J and not A and not slack and all(w[v]==2 for v in bits(U))
                    assert al[U]==U.bit_count() and al[V]==sum(w[v] for v in bits(E))+al[U]
                best=min(best,sum(s))
            assert best<=W-al[V]
            if nx.is_bipartite(g): assert best==W-al[V]
            cases+=1
    print(f'mixed: {cases} actual blowups, {states} maximal states PASS',flush=True)

if __name__=='__main__':
    atlas_check(); family_check(); weighted_mixed_check()
