#!/usr/bin/env python3
"""Independent checks of upper-interval support/cap criterion."""
from itertools import product
import random,argparse
from port_spectra56 import bits,rev,transitive_masks,substitute,literal,rand_t

def components(G):
    if not G:return [],[]
    seen=set();order=[];R={x:[] for x in G}
    for x,L in G.items():
        for y in L:R[y].append(x)
    def dfs(x):
        seen.add(x)
        for y in G[x]:
            if y not in seen:dfs(y)
        order.append(x)
    for x in G:
        if x not in seen:dfs(x)
    label={};C=[]
    for x in reversed(order):
        if x in label:continue
        q=[x];label[x]=len(C)
        for y in q:
            for z in R[y]:
                if z not in label:label[z]=len(C);q.append(z)
        C.append(set(q))
    sink=[True]*len(C)
    for x,L in G.items():
        for y in L:
            if label[x]!=label[y]:sink[label[x]]=False
    return C,sink

def support_graph(Q,T,b,l):
    q=len(Q);allowed=sum(1<<i for i in range(q) if b[i]);w={s:sum(b[i] for i in bits(s)) for s in T}
    V={s for s in T if s&~allowed==0 and w[s]>=l}
    G={s:set() for s in V}
    for s in V:
        for j in bits(allowed&~s):
            z=s|(1<<j)
            if z in V:G[s].add(z);G[z].add(s)
        for i in bits(s):
            if w[s]-b[i]+1<l:continue
            for j in bits(Q[i]&allowed&~s):
                z=s^(1<<i)^(1<<j)
                if z in V:G[s].add(z)
    return G

def floor(C,b,l,i):
    if any(s>>i&1==0 for s in C):return 0
    return min(max(1,l-sum(b[h] for h in bits(s) if h!=i)) for s in C)

def escape(Q,T,C,b,A,l):
    E={i for i in range(len(b)) if 0<b[i]<A[i]}
    for i in range(len(b)):
        if b[i] or not A[i]:continue
        for s in C:
            if s|(1<<i) in T:
                E.add(i);break
            if any((Q[j]>>i&1) and (s^(1<<j)^(1<<i) in T) and
                   sum(b[h] for h in bits(s) if h!=j)+1>=l for j in bits(s)):
                E.add(i);break
    return E

def criterion(Q,children,L,lr,l):
    T=transitive_masks(Q);A=[x[2] for x in L]
    H=support_graph(Q,T,A,l);C,_=components(H)
    assert C
    if len(C)!=1:return False
    U=C[0];occupied=0
    for s in U:occupied|=s
    for i in bits(occupied):
        a=floor(U,A,l,i)
        if not L[i][4][a]:return False
    for R,loc in ((Q,L),(rev(Q),lr)):
        for b in product(*(range(a+1) for a in A)):
            G=support_graph(R,T,b,l);C,Sn=components(G)
            for U,sink in zip(C,Sn):
                if not sink:continue
                occ=0
                for s in U:occ|=s
                if any(b[i] and not occ>>i&1 for i in range(len(b))):continue
                E=escape(R,T,U,b,A,l)
                if E and all(b[i] in loc[i][3][floor(U,b,l,i)] for i in E):return False
    return True

def minimum_bad(Q,L,l):
    T=transitive_masks(Q);A=[x[2] for x in L];best=None
    for b in product(*(range(a+1) for a in A)):
        G=support_graph(Q,T,b,l);C,Sn=components(G)
        for U,sink in zip(C,Sn):
            if not sink:continue
            occ=0
            for s in U:occ|=s
            if any(b[i] and not occ>>i&1 for i in range(len(b))):continue
            E=escape(Q,T,U,b,A,l)
            if all(b[i] in L[i][3][floor(U,b,l,i)] for i in E):
                v=max(sum(b[i] for i in bits(s)) for s in U)
                best=v if best is None else min(best,v)
    assert best is not None
    return best

def count_graph(Q,T,b,l):
    V={c for c in product(*(range(a+1) for a in b)) if sum(c)>=l and sum(1<<i for i,a in enumerate(c) if a) in T}
    G={c:set() for c in V};q=len(Q)
    for c in V:
        for i in range(q):
            if c[i]<b[i]:
                z=list(c);z[i]+=1;z=tuple(z)
                if z in V:G[c].add(z);G[z].add(c)
            if c[i]:
                for j in bits(Q[i]):
                    if c[j]<b[j]:
                        z=list(c);z[i]-=1;z[j]+=1;z=tuple(z)
                        if z in V:G[c].add(z)
    return G

def check_support(Q,b,l):
    T=transitive_masks(Q);S=support_graph(Q,T,b,l);H=count_graph(Q,T,b,l)
    C,F=components(S);D,G=components(H)
    proj=lambda x:sum(1<<i for i,a in enumerate(x) if a)
    a={(frozenset(c),f) for c,f in zip(C,F)};d={(frozenset(proj(x) for x in c),g) for c,g in zip(D,G)}
    assert a==d and len(C)==len(D),(Q,b,l,a,d)
    for c,g in zip(D,G):
        U={proj(x) for x in c}
        assert all(floor(U,b,l,i)==min(x[i] for x in c) for i in range(len(b)))
    return len(H)

def trans(n):return tuple(sum(1<<j for j in range(i+1,n)) for i in range(n))

def main():
    p=argparse.ArgumentParser();p.add_argument('--cases',type=int,default=120);a=p.parse_args()
    rng=random.Random(56020261216);levels=states=capstates=checks=0
    for it in range(a.cases):
        q=rng.randrange(2,5);sizes=[rng.randrange(1,5) for _ in range(q)]
        while sum(sizes)>10:
            i=max(range(q),key=lambda j:sizes[j]);sizes[i]-=1
        Q=rand_t(q,rng);children=[rand_t(s,rng) for s in sizes]
        if it%3==0:Q=trans(q)
        P=substitute(Q,children);L=[literal(T,True) for T in children];R=[literal(rev(T),True) for T in children]
        glob=literal(P,True);g_rev=literal(rev(P),True);states+=len(transitive_masks(P));A=[x[2] for x in L]
        for l in range(glob[2]+1):
            got=criterion(Q,children,L,R,l);want=glob[4][l]
            assert minimum_bad(Q,L,l)==min(glob[3][l])
            assert minimum_bad(rev(Q),R,l)==min(g_rev[3][l])
            assert got==want,(Q,children,l,got,want)
            if l<=3:assert want==(len(components(support_graph(Q,transitive_masks(Q),A,l))[0])==1)
            levels+=1
        for b in product(*(range(x+1) for x in A)):
            l=rng.randrange(sum(b)+1);capstates+=check_support(Q,b,l);checks+=1
        if it%25==24:print('checked',it+1,flush=True)
    print(f'PASS substitutions={a.cases} interval_levels={levels} literal_states={states} support_profiles={checks} count_states={capstates}',flush=True)
    cyc=(2,4,1)
    for l in range(4,8):
        child=substitute(cyc,[trans(1),trans(l-2),trans(2)])
        C=[child,trans(l-2),trans(1)];P=substitute(cyc,C)
        L=[literal(T,True) for T in C];R=[literal(rev(T),True) for T in C];A=[x[2] for x in L]
        assert A==[l,l-2,1]
        H=support_graph(cyc,transitive_masks(cyc),A,l);U=components(H)[0];assert len(U)==1
        assert all(L[i][4][floor(U[0],A,l,i)] for i in range(3))
        assert not criterion(cyc,C,L,R,l)
        X=(1<<(l-1))-1;X|=1<<(len(P)-1)
        T=transitive_masks(P);assert X in T and X.bit_count()==l
        assert all(X|(1<<j) not in T for j in range(len(P)) if not X>>j&1)
        assert all(X^(1<<i)^(1<<j) not in T for i in bits(X) for j in bits(P[i]&~X))
        print('family',l,'order',len(P),'alpha',max(x.bit_count() for x in T),'frozen',X,flush=True)
    Q=(2,24,3,21,5)
    L=literal(Q,True);assert L[3][3]=={3,4}
    C,sink=components(support_graph(Q,transitive_masks(Q),[1]*5,3))
    assert {max(x.bit_count() for x in c) for c,f in zip(C,sink) if f}=={3}
    print('PASS nonminimum sink-only counterexample',flush=True)
if __name__=='__main__':main()
