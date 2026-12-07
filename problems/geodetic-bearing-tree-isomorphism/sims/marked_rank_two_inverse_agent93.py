#!/usr/bin/env python3
"""Exact diagnostics for marked rank-two inverse, seed 9311.
Analytic proof in ../im-results/marked-rank-two-inverse-agent93.md.
"""
from collections import Counter, defaultdict
from itertools import combinations
from random import Random
from rank_two_connector_agent93 import graph, edges, bfs, bearing, code, path, cut, add, side, cycle_core, longseg
R=Random(9311)

def decorate(g, v, count):
    if not count:return
    a=len(g);g.append({v});g[v].add(a);pool=[a]
    for _ in range(count-1):
        x=R.choice(pool);b=len(g);g.append({x});g[x].add(b);pool.append(b)
        if len(g[x])==3:pool.remove(x)

def make_rank2():
    h,k=R.randrange(1,8),R.randrange(1,8);L,M=2*h+1,2*k+1
    p=0;a=R.randrange(L);q=L;d=R.randrange(1,9)
    g=graph(L+M+d-1,[(i,(i+1)%L) for i in range(L)]+[(L+i,L+(i+1)%M) for i in range(M)])
    z=[a]+list(range(L+M,len(g)))+[q]
    for x,y in zip(z,z[1:]):g[x].add(y);g[y].add(x)
    for v in range(len(g)):
        if v not in (a,q) and R.randrange(3)==0:decorate(g,v,R.randrange(1,8))
    return g,p,q

def cactus_code(g,p,mark=-1):
    cyc=[set() for _ in g]
    for x,y in edges(g):
        if y in bfs(cut(g,x,y),x)[0]:cyc[x].add(y);cyc[y].add(x)
    def rec(v,parent=-1):
        def tree_at(w):return (w==mark,tuple(sorted(rec(z,w) for z in g[w] if z not in cyc[w] and z!=parent)))
        if not cyc[v]:return (0,tree_at(v))
        def orient(w):
            seq=[v,w]
            while True:
                z=next(x for x in cyc[seq[-1]] if x!=seq[-2])
                if z==v:break
                seq.append(z)
            return tuple(tree_at(x) for x in seq)
        return (1,min(orient(w) for w in cyc[v]))
    return rec(p)

def relabel(T,r,p):
    n=len(T);others=[v for v in range(n) if v!=p];R.shuffle(others);order=[p]+others
    f={v:i for i,v in enumerate(order)}
    return graph(n,[(f[a],f[b]) for a,b in edges(T)]),f[r],0

def marked_decks(g,p):
    dist,_=bfs(g,p);by=defaultdict(Counter);samples={}
    for r in range(len(g)):
        T=bearing(g,r);c=code(T,r,marker=p);by[dist[r]][c]+=1;samples[dist[r],c]=relabel(T,r,p)
    return by,samples

def opening_from_two(H,T,r,p):
    # Literal reconstruction from the p-card and minimum p-drop card.
    h=bfs(T,p)[0][r];u=path(T,p,r)[1]
    ext=[v for v in T[p] if v!=u];AB=[code(H,v,p) for v in H[p]]
    Q=cut(T,p,u)
    for v in ext:
        AB.remove(code(T,v,p));Q=cut(Q,p,v)
    d,pa=bfs(Q,u);assert d[r]==h-1
    AB=tuple(sorted(AB));assert len(AB)==2;out=[]
    for w in Q[r]:
        if w==pa[r]:continue
        F=cut(Q,r,w);A=code(F,u)
        if A not in AB:continue
        B=AB[1-AB.index(A)]
        for v,dist in bfs(F,w)[0].items():
            if dist==h-1 and code(F,v)==B:
                G=add(add(Q,p,u),p,v)
                for z in ext:G=add(G,p,z)
                out.append(G)
    assert out and len({cactus_code(g,p) for g in out})==1
    return out[0]

def local_pair(T,r,p):
    _,pa=bfs(T,p);q=pa[r];children=[v for v in T[q] if v!=pa[q]]
    assert r in children and 1<=len(children)<=2
    return code(T,r,q), next((code(T,v,q) for v in children if v!=r),None)

def reconstruct(g,p):
    # Only the marked deck and its independently represented tree cards are used.
    G,gs=marked_decks(g,p);H=next(iter(gs[0,c][0] for c in G[0]))
    d0=min(d for (d,c),(T,r,p0) in gs.items() if len(T[p0])==len(H[0])-1)
    T,r,p0=next((T,r,p0) for (d,c),(T,r,p0) in gs.items() if d==d0 and len(T[p0])==len(H[0])-1)
    U=opening_from_two(H,T,r,p0);p=p0
    O,os=marked_decks(U,p)
    D=min(d for d in set(G)|set(O) if G[d]!=O[d])
    negative=O[D]-G[D];positive=G[D]-O[D]
    assert sum(negative.values())==sum(positive.values())==2
    N=next(iter(negative));old,oldr,op=os[D,N]
    _,pa=bfs(U,p);rr=next(r for r in range(len(U)) if code(bearing(U,r),r,marker=p)==N)
    q=pa[rr];assert q!=p
    oldlevels=Counter(bfs(old,op)[0].values());new,newr,np=gs[D,next(iter(positive))]
    newlevels=Counter(bfs(new,np)[0].values())
    h=min(k for k in set(oldlevels)|set(newlevels) if oldlevels[k]!=newlevels[k])-(D-1)
    assert h>=1
    target=Counter()
    for c,m in positive.items():
        T,r,p0=gs[D,c];target[local_pair(T,r,p0)]+=m
    b1,b2=[v for v in U[q] if v!=pa[q]]
    ds=bfs(U,q)[0];X=bfs(cut(U,q,b1),b1)[0];Y=bfs(cut(U,q,b2),b2)[0]
    candidates=[];tries=0
    for x in X:
        if ds[x]!=h or len(U[x])>=3:continue
        for y in Y:
            if ds[y]!=h or len(U[y])>=3:continue
            tries+=1;V=add(U,x,y)
            got=Counter(local_pair(bearing(V,r),r,p) for r in (b1,b2))
            if got==target:candidates.append(V)
    assert candidates
    assert {cactus_code(V,p) for V in candidates}=={cactus_code(g,p)}
    return tries,len(candidates)

def root_orbit_test(n):
    count=opp=0
    for _ in range(n):
        g=side(R.randrange(1,9));p=0;decorate(g,p,R.randrange(5));C=cycle_core(g);seen={};dp=bfs(g,p)[0]
        for r in range(len(g)):
            T=bearing(g,r);key=code(T,r,marker=p);v=cactus_code(g,p,mark=r)
            if key in seen:
                assert seen[key][0]==v
                s=seen[key][1]
                # Count equal marked cards with different cycle entries.
                pr=min(C,key=lambda x:bfs(g,r)[0][x]);ps=min(C,key=lambda x:bfs(g,s)[0][x])
                opp+=pr!=ps
            else:seen[key]=(v,r)
            count+=1
    return count,opp

def prune_test(n):
    count=0
    for _ in range(n):
        g=graph(R.randrange(2,40));
        for v in range(1,len(g)):
            a=R.randrange(v);g[v].add(a);g[a].add(v)
        _,pa=bfs(g,0);seen={}
        for v in range(1,len(g)):
            t=cut(g,v,pa[v]);c=code(t,0);m=code(g,0,marker=v)
            assert seen.setdefault(c,m)==m;count+=1
    return count

def arbitrary_card_counterexample():
    T=graph(15,[(0,1),(0,9),(1,2),(1,6),(2,3),(2,4),(4,5),(6,7),(7,8),(9,10),(9,12),(10,11),(12,13),(13,14)])
    A=add(T,5,12);B=add(T,8,10)
    assert code(bearing(A,0),0)==code(bearing(B,0),0)
    assert code(bearing(A,1),1,marker=0)==code(bearing(B,1),1,marker=0)
    assert len(cycle_core(A))==len(cycle_core(B))==7
    assert cactus_code(A,0)!=cactus_code(B,0)
    assert marked_decks(A,0)[0]!=marked_decks(B,0)[0]

def long_tail_test(n):
    parsed=0
    for _ in range(n):
        while True:
            G,p,q=make_rank2()
            if len(G[p])==2:break
        m=len(G);ell=m+R.randrange(3);g=[set(x) for x in G];z=p
        for i in range(ell):
            w=len(g);g.append({z});g[z].add(w);z=w
        D=Counter();samples={};leaves=[]
        for r in range(len(g)):
            T=bearing(g,r);c=code(T,r);D[c]+=1;samples[c]=(T,r)
            if len(T[r])==1:
                z=r;prev=-1;P=[r]
                while len(T[z])<=2:
                    w=next((v for v in T[z] if v!=prev),None)
                    if w is None:break
                    prev,z=z,w;P.append(z)
                leaves.append((len(P)-1,T,P))
        k,T,P=max(leaves,key=lambda x:x[0]);assert k==ell and sum(x[0]==k for x in leaves)==1
        for r in P[:-1]:D[code(T,r)]-=1
        got=Counter()
        for c,num in D.items():
            if not num:continue
            assert num>0
            T,r=samples[c];L,S=longseg(T);assert len(S)==1;S=S[0]
            dr=bfs(T,r)[0]
            if dr[S[0]]<dr[S[-1]]:S=S[::-1]
            assert dr[S[0]]>=ell>dr[S[-1]]
            p0=S[ell];F=cut(T,S[ell-1],p0)
            got[code(F,r,marker=p0)]+=num;parsed+=num
        assert got==Counter(code(bearing(G,r),r,marker=p) for r in range(m))
    return parsed

def main():
    print('prune-orbit checks',prune_test(2000),flush=True)
    print('marked unicyclic root-orbit checks, opposite entries',root_orbit_test(3000),flush=True)
    arbitrary_card_counterexample();print('15-vertex arbitrary-card counterexample PASS',flush=True)
    tries=accepted=multi=0
    for i in range(300):
        g,p,q=make_rank2();t,k=reconstruct(g,p);tries+=t;accepted+=k;multi+=k>1
    print('rank-two reconstructions 300; candidate pairs',tries,'accepted',accepted,'multiple equivalent',multi)
    print('long tail 100 graphs, parsed reduced cards',long_tail_test(100))
if __name__=='__main__':main()
