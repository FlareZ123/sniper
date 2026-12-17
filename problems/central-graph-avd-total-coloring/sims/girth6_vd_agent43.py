"""Bounded full-VD row certificates for 3-degenerate direct graphs of girth >=6.
Also add triangle-free 3-degenerate components to a protected reservoir.
"""
from collections import Counter, deque
from itertools import combinations, product
import random, sys
from two_degenerate_vd_agent43 import (edge,check,extend,add_leaf,add_ear3,add_ear2,base)
from subcubic_vd_agent43 import (adj,freq,components,glue,cubic,degree3_move)


def degenerate(V,H,k):
    A=adj(V,H);W=set(V)
    while W:
        u=min(W,key=lambda v:len(A[v]&W))
        if len(A[u]&W)>k:return False
        W.remove(u)
    return True


def short_cycle(V,H,g):
    A=adj(V,H)
    for r in V:
        d={r:0};p={r:None};Q=deque([r])
        while Q:
            u=Q.popleft()
            for v in A[u]:
                if v not in d:d[v]=d[u]+1;p[v]=u;Q.append(v)
                elif p[u]!=v and p[v]!=u and d[u]+d[v]+1<g:return True
    return False


def ear3_cap3(V,H,R,r,s,x,y):
    counts=freq(H,R);c=next(c for c in sorted(V) if counts[c]<=2)
    S={(u,v):r if l==c else c if l==r else l for (u,v),l in R.items()}
    return add_ear3(V,H,S,r,s,x,y)


def grow(V,H,W,J,seed,solver,stats):
    """H is protected and disjoint from J. For ordinary induction H is empty."""
    protected=bool(V);tag='protected_' if protected else ''
    def rec(U,B):
        P=V|U;E=H|B
        if protected and not U:return seed
        if not protected:
            assert len(U)>=5 and len(B) not in (1,2)
            if not B:return {(u,v):v for u in U for v in U if u!=v}
            if len(U)<=7:
                stats['base']+=1;return base(U,B,solver)
        A=adj(U,B);z=min(U,key=lambda u:(len(A[u]),u));N=A[z];assert len(N)<=3
        U0=U-{z};B0={e for e in B if z not in e};P0=V|U0;E0=H|B0
        if not N:
            stats[tag+'isolate']+=1;S=extend(P0,rec(U0,B0),{z})
        elif len(N)==1:
            stats[tag+'leaf']+=1;_,S=add_leaf(P0,E0,rec(U0,B0),next(iter(N)),z)
        elif len(N)==2:
            r,s=sorted(N)
            if any(len(A[u])==2 for u in N):
                v=next(u for u in sorted(N) if len(A[u])==2);u=next(iter(N-{v}));t=next(iter(A[v]-{z}));assert t!=u
                U1=U0-{v};B1={e for e in B0 if v not in e}
                stats[tag+'ear3']+=1;_,S=ear3_cap3(V|U1,H|B1,rec(U1,B1),u,t,z,v)
            else:
                stats[tag+'ear2']+=1;_,S=add_ear2(P0,E0,rec(U0,B0),r,s,z)
        elif not protected and all(len(N0)==3 for N0 in A.values()):
            stats['cubic']+=1;X=set();D=set();S={}
            for C,K in components(U,B):
                T,_=cubic(C,K,solver);D,S=glue(X,D,S,C,K,T);X|=C
            assert X==U and D==B
        else:
            assert len(E0)>=24
            T=rec(U0,B0);result=degree3_move(P0,E0,T,N,z);assert result is not None
            S,k=result;stats[tag+f'degree3_{k}']+=1
        check(P,E,S);assert max(freq(E,S).values(),default=0)<=3
        return S
    return rec(W,J)


def bounded_three(V,H,solver,stats):
    return grow(set(),set(),set(V),set(H),{},solver,stats)


def add_protected(V,H,R,W,J,stats):
    assert not V&W and len(H)>=24 and len(H)<3*len(V)
    check(V,H,R);assert max(freq(H,R).values(),default=0)<=3
    return grow(V,H,W,J,R,None,stats)


def steiner2(d):
    v=(1<<d)-1;P=set(range(1,v+1));L=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(P,2)})
    V=P|set(range(v+1,v+1+len(L)));H={edge(p,v+1+i) for i,l in enumerate(L) for p in l}
    return V,H


def steiner3(d):
    P=list(product(range(3),repeat=d));idx={p:i for i,p in enumerate(P)}
    L=sorted({tuple(sorted((a,b,idx[tuple((-x-y)%3 for x,y in zip(P[a],P[b]))]))) for a,b in combinations(range(len(P)),2)})
    v=len(P);V=set(range(v+len(L)));H={edge(p,v+i) for i,l in enumerate(L) for p in l}
    return V,H


def relabel(V,H,rng,start=0):
    L=list(range(start,start+len(V)));rng.shuffle(L);p=dict(zip(sorted(V),L));return set(L),{edge(p[u],p[v]) for u,v in H}


def test(solver):
    rng=random.Random(434350);stats=Counter();total=0
    for V,H in [steiner2(3),steiner2(4),steiner3(2),steiner3(3)]:
        assert not short_cycle(V,H,6) and degenerate(V,H,3)
        for i in range(3 if len(V)<100 else 1):
            U,J=relabel(V,H,rng)
            if i:
                W=set(rng.sample(sorted(U),i*2));U-=W;J={e for e in J if not set(e)&W}
            R=bounded_three(U,J,solver,stats);check(U,J,R);total+=1
            print('Steiner incidence fixture',len(U),len(J),max(map(len,adj(U,J).values())),flush=True)
    for n in (10,18,30,50):
        for _ in range(20):
            V=set(range(n));H=set();A=adj(V,H)
            for z in range(n):
                N=[];pool=set(range(z));k=rng.randrange(4)
                while pool and len(N)<k:
                    u=rng.choice(sorted(pool));N.append(u);X={u}
                    for _ in range(3):X|={v for t in X for v in A[t]}
                    pool-=X
                for u in N:H.add(edge(u,z));A[u].add(z);A[z].add(u)
            V,H=relabel(V,H,rng)
            if len(H) in (1,2):continue
            assert not short_cycle(V,H,6) and degenerate(V,H,3)
            R=bounded_three(V,H,solver,stats);check(V,H,R);total+=1
    print('girth-six certificates',total,dict(stats),flush=True)
    V,H=steiner2(4);R=bounded_three(V,H,solver,stats);protected=0
    for n in (6,10,20,40):
        for _ in range(12):
            W=set(range(max(V)+1,max(V)+1+n));L=sorted(W);J=set()
            for i,z in enumerate(L):
                pool=[u for u in L[:i] if (u+z)%2];J|={edge(u,z) for u in rng.sample(pool,rng.randrange(min(3,len(pool))+1))}
            assert not short_cycle(W,J,4) and degenerate(W,J,3)
            S=add_protected(V,H,R,W,J,stats);check(V|W,H|J,S);protected+=1
    for t in (3,4,8,16):
        a=max(V)+1;P=set(range(a,a+3));Q=set(range(a+3,a+3+t));W=P|Q;J={edge(u,v) for u in P for v in Q}
        S=add_protected(V,H,R,W,J,stats);check(V|W,H|J,S);protected+=1
    print('protected triangle-free certificates',protected,dict(stats),flush=True)
    assert stats['degree3_2']+stats['degree3_3']>0 and stats['protected_degree3_2']+stats['protected_degree3_3']>0
    print('PASS')

if __name__=='__main__':test(sys.argv[1])
