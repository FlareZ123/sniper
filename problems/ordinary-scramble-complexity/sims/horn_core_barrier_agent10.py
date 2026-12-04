#!/usr/bin/env python3
"""Finite diagnostics: linked K4 Horn-core obstruction and exact binary subdivision.

The local pair survival and arbitrary graph/subdivision statements are analytic.
This checker verifies new chain domains, original minimal type separation, sampled
simple projections, and complete small binary fixed points. Standard library only.
"""
from itertools import combinations
from collections import defaultdict
import random
from relative_horn_agent10 import Graph
from automatic_horn_agent10 import reach, bits


def chain(m,d):
    k=4*d+1;G=Graph();info=[];links=[]
    for i in range(m):
        B=[G.bag(3*d+1,k) for _ in range(4)];types={}
        pos=[1]*4
        for a,b in combinations(range(4),2):
            strand=[]
            for _ in range(d):
                u,v=B[a][pos[a]],B[b][pos[b]];pos[a]+=1;pos[b]+=1
                G.edge(u,v,1);strand.append((u,v))
            types[a,b]=strand
        info.append((B,types))
        if i:
            G.edge(info[i-1][0][1][0],B[0][0],3*d)
            links.append((info[i-1][0][1][0],B[0][0]))
    masks=[sum(1<<v for B in I[0] for v in B) for I in info];full=sum(masks);cuts=[]
    for i in range(m-1):cuts.append((('bridge',i),sum(masks[i+1:]),sum(masks[:i+1])))
    for i,(B,_) in enumerate(info):
        def shore(S):
            z=sum(1<<v for a in S for v in B[a])
            if 0 in S:z|=sum(masks[:i])
            if 1 in S:z|=sum(masks[i+1:])
            return z
        for a in range(4):
            z=shore({a});cuts.append((('singleton',i,a),z,full^z))
        for a in range(1,4):
            z=shore({0,a});cuts.append((('pair',i,a-1),z,full^z))
    cuts.append((('empty',),0,full))
    assert len(cuts)==8*m
    models={}
    for i in range(m):
        for x in range(8):
            z=0
            for j,(label,S,T) in enumerate(cuts):
                if label[0]=='bridge':positive=i>label[1]
                elif label[0]=='empty':positive=False
                elif label[1]!=i:positive=bool(S&masks[i])
                elif label[0]=='singleton':positive=False
                else:positive=bool(x>>label[2]&1)
                if positive:z|=1<<j
            models[i,x]=z
    return G,info,masks,cuts,models,links


def special_H(info,i,x):
    B,types=info[i];P=[]
    for a in range(1,4):
        pair={0,a};P.append(pair if (x>>(a-1))&1 else set(range(4))-pair)
    star=set.intersection(*P)
    if star:
        a,=star;H={B[b][0] for b in range(4) if b!=a}
        for t in types:
            if a in t:H.update(u for u,v in types[t])
    else:
        a,=set(range(4))-set.union(*P);H={B[b][0] for b in {a,0,1}}
        for t in types:
            if a not in t:H.update(u for u,v in types[t])
    return H


def positives(cuts,z):return [S if z>>j&1 else T for j,(_,S,T) in enumerate(cuts)]


def sig(C,unforced):
    return frozenset((j,int(C&S==C)) for j,S,T in unforced if C&S==C or C&T==C)


def local_checks():
    rng=random.Random(44122026);local=types=pair_tests=refs=0
    for m,d in [(1,3),(2,3),(3,3),(7,3),(2,4)]:
        G,info,masks,cuts,models,links=chain(m,d);k=4*d+1
        pos={a:positives(cuts,z) for a,z in models.items()}
        for j,(_,S,T) in enumerate(cuts):
            assert sum(w for a,b,w in G.edges if bool(S>>a&1)!=bool(S>>b&1))<k
            assert all((S if z>>j&1 else T).bit_count()>=k for z in models.values())
        Fstar={j:(next(iter(models.values()))>>j&1)^1 for j in range(len(cuts)) if len({z>>j&1 for z in models.values()})==1}
        # F contains the negative sign (0 is T, 1 is S).
        F0={j:1 if S.bit_count()<k else 0 for j,(_,S,T) in enumerate(cuts) if min(S.bit_count(),T.bit_count())<k}
        assert F0.items()<=Fstar.items()
        selected=defaultdict(set)
        Hs=[]
        for i in range(m):
            for x in range(8):
                H=special_H(info,i,x);assert len(H)<k;Hs.append(H)
                Cs=G.components(H)
                for F in (F0,Fstar):
                    forced=[T if neg else S for j,(_,S,T) in enumerate(cuts) if (neg:=F.get(j)) is not None]
                    unforced=[(j,S,T) for j,(_,S,T) in enumerate(cuts) if j not in F]
                    live=[C for C in Cs if all(C&S for S in forced)]
                    sigs={C:sig(C,unforced) for C in live};minimal={s for s in sigs.values() if not any(t<s for t in sigs.values())}
                    witness={y:[C for C in live if all(C&S for S in pos[i,y])] for y in range(8)}
                    assert {y for y,W in witness.items() if W}==set(range(8))-{x}
                    for y,W in witness.items():
                        for C in W:
                            assert C&masks[i]==C and not any(C>>info[i][0][a][0]&1 for a in (0,1))
                    for a,b in combinations(range(3),2):
                        y,z=x^(1<<a),x^(1<<b)
                        sy=next(sigs[C] for C in witness[y] if sigs[C] in minimal)
                        sz=next(sigs[C] for C in witness[z] if sigs[C] in minimal)
                        assert sy!=sz
                        assert (models[i,x]^((models[i,y]^models[i,x])&(models[i,z]^models[i,x])))==models[i,x]
                        selected[i].update((sy,sz));local+=1
        # All original-minimal term types picked under the two different F's
        # need not agree within gadget, but separating bridge signs are free
        # under both and prohibit any overlap across gadgets.
        for i,j in combinations(range(m),2):assert not selected[i]&selected[j]
        types+=sum(map(len,selected.values()));refs+=8*m
        Hs += [set(),*({v} for v in range(len(G.adj))) ]
        Hs += [set(rng.sample(range(len(G.adj)),rng.randrange(k))) for _ in range(35)]
        forced=[T if neg else S for j,(_,S,T) in enumerate(cuts) if (neg:=Fstar.get(j)) is not None]
        for H in Hs:
            live=[C for C in G.components(H) if all(C&S for S in forced)]
            support={S:sum(1<<j for j,C in enumerate(live) if C&S) for _,A,B in cuts for S in (A,B)}
            for P in pos.values():
                assert all(support[S] for S in P)
                assert all(support[S]&support[T] for S,T in combinations(P,2));pair_tests+=len(P)*(len(P)+1)//2
        print('chain',m,d,'vertices',len(G.adj),'chosen signature types',sum(map(len,selected.values())))
    print('chains:',local,'local domain/core checks;',types,'distinct selected types (within families);',refs,'reference patterns;',pair_tests,'pair-survival checks')


def subdivide(G,which):
    """Subdivide specified unit occurrences once; leave others direct."""
    n=len(G.adj);T=Graph();T.adj=[[] for _ in range(n)];sub=[];occ=[]
    for a,b,w in G.edges:occ.extend([(a,b)]*w)
    for j,(a,b) in enumerate(occ):
        if j in which:
            v=len(T.adj);T.adj.append([]);T.edge(a,v,1);T.edge(v,b,1);sub.append((v,a,b))
        else:T.edge(a,b,1)
    return T,sub


def all_cuts(G,r):
    n=len(G.adj);full=(1<<n)-1
    S=[s for s in range(1<<(n-1)) if sum(w for a,b,w in G.edges if bool(s>>a&1)!=bool(s>>b&1))<r]
    return [(s,full^s) for s in S]


def negs(cuts,h):return {2*j+i for j,(S,T) in enumerate(cuts) for i,W in enumerate((T,S)) if W.bit_count()<h}


def literal_shores(cuts):return [W for S,T in cuts for W in (T,S)]


def binary_formula(G,h,cuts,F,Hs):
    N=2*len(cuts);Ls=literal_shores(cuts);adj=[1<<i for i in range(N)]
    for u in F:adj[u]|=1<<(u^1)
    for H in Hs:
        live=[C for C in G.components(H) if all(C&Ls[u^1] for u in F)]
        support=[sum(1<<j for j,C in enumerate(live) if C&S) for S in Ls]
        for u in range(N):
            z=0
            for v in range(N):
                if not support[u]&support[v]:z|=1<<(v^1)
            adj[u]|=z
    E={(u,v) for u,mask in enumerate(adj) for v in bits(mask)}
    return reach(len(cuts),E)


def sat(R):return not any(R[u]>>(u^1)&1 and R[u^1]>>u&1 for u in range(len(R)))


def forcing(G,h,r,cuts,F=None):
    Hs=[set(H) for j in range(h) for H in combinations(range(len(G.adj)),j)]
    if F is None:F=negs(cuts,h)
    F=set(F);rounds=0
    while True:
        R=binary_formula(G,h,cuts,F,Hs)
        if not sat(R):return None,R,rounds
        Fnew=F|{u for u in range(len(R)) if R[u]>>(u^1)&1}
        if Fnew==F:return F,R,rounds
        F=Fnew;rounds+=1


def proj_map(base,up,n):
    bl={S:u for u,S in enumerate(literal_shores(base))};full=(1<<n)-1
    return [bl[S&full] for S in literal_shores(up)]


def ext(R,required):return all(not (R[u]>>(v^1)&1) for u in required for v in required)


def subdivision_checks():
    rng=random.Random(45122026);cases=variants=pair_eq=rounds=explicit_hitters=0
    jobs=[]
    # Path, star, triangle, cycle and heavy parallel graph.
    for n,es in [(3,[(0,1,1),(1,2,1)]),(4,[(0,1,1),(0,2,1),(0,3,1)]),(3,[(0,1,1),(1,2,1),(2,0,1)]),(4,[(0,1,1),(1,2,1),(2,3,1),(3,0,1)]),(2,[(0,1,4)])]:
        G=Graph();G.adj=[[] for _ in range(n)]
        for a,b,w in es:G.edge(a,b,w)
        for h,r in [(3,3),(4,3),(4,4)]:jobs.append((G,h,r,set(range(sum(w for a,b,w in es)))))
    # Genuine YES/nonrejecting cases, including free bridge orientations
    # and a long low-connectivity appendage requiring forced-sign pruning.
    for n,es,which in [
        (3,[(0,1,2),(1,2,2),(0,2,2)],{0,2,4}),
        (4,[(u,v,1) for u,v in combinations(range(4),2)],set(range(6))),
        (6,[(0,1,2),(1,2,2),(0,2,2),(3,4,2),(4,5,2),(3,5,2),(2,3,1)],{0,6,12}),
        (6,[(0,1,2),(1,2,2),(0,2,2),(2,3,1),(3,4,1),(4,5,1)],{6,8}),
        (7,[(0,1,2),(1,2,2),(0,2,2),(2,3,1),(3,4,1),(4,5,1),(5,6,1)],{7}),
    ]:
        G=Graph();G.adj=[[] for _ in range(n)]
        for a,b,w in es:G.edge(a,b,w)
        jobs.append((G,3,3,which))
    for _ in range(36):
        n=rng.randrange(2,5);G=Graph();G.adj=[[] for _ in range(n)]
        for i in range(1,n):G.edge(i,rng.randrange(i),rng.randrange(1,3))
        if n>=3 and rng.randrange(2)==0:G.edge(0,n-1,1)
        N=sum(w for a,b,w in G.edges);which={j for j in range(N) if rng.randrange(2)}
        if not which:which={0}
        jobs.append((G,rng.randrange(3,5),3,which))
    for G,h,r,which in jobs:
        T,sub=subdivide(G,which);base=all_cuts(G,r);up=all_cuts(T,r);n=len(G.adj)
        if len(up)>70 or len(T.adj)>10:continue
        pm=proj_map(base,up,n);F0=negs(base,h);F0p=negs(up,h);F0lift={u for u,v in enumerate(pm) if v in F0}
        assert F0p<=F0lift
        Hs=[set(H) for j in range(h) for H in combinations(range(len(T.adj)),j)]
        R0=binary_formula(T,h,up,F0p,Hs)
        # Direct pair equality in the initial implication relation, even before
        # all small projected shores become explicit units.
        if sat(R0):assert all(R0[u]>>(u^1)&1 for u in F0lift)
        for u,v in combinations(range(len(pm)),2):
            if pm[u]!=pm[v]:continue
            assert R0[u]>>v&1 and R0[v]>>u&1
            # Independently build explicit small equality hitter.
            A,B=literal_shores(up)[u],literal_shores(up)[v];S=A&((1<<n)-1)
            H={w for w,a,b in sub if bool(S>>a&1)!=bool(S>>b&1) or bool(A>>w&1)!=bool(S>>a&1) or bool(B>>w&1)!=bool(S>>a&1)}
            for a,b,w in T.edges:
                if a<n and b<n and bool(S>>a&1)!=bool(S>>b&1):H.add(a)
            assert len(H)<h
            assert all(not(C&A and C&(((1<<len(T.adj))-1)^B)) for C in T.components(H))
            explicit_hitters+=1
        F,R,a=forcing(G,h,r,base);Fp,Rp,b=forcing(T,h,r,up)
        assert (F is None)==(Fp is None)
        assert a<=b<=a+1
        if F is not None:
            assert Fp=={u for u,v in enumerate(pm) if v in F}
            canonical={v:pm.index(v) for v in range(len(R))}
            for u in range(len(R)):
                for v in range(len(R)):
                    assert ext(R,[u,v])==ext(Rp,[canonical[u],canonical[v]]);pair_eq+=1
        # Exact binary family correspondence for a random projected forced set.
        # It is valid even if the added signs make the ambient inconsistent.
        F=F0|set(rng.sample(range(2*len(base)),rng.randrange(min(3,2*len(base))+1)))
        Fp={u for u,v in enumerate(pm) if v in F}
        H0=[set(H) for j in range(h) for H in combinations(range(n),j)]
        R=binary_formula(G,h,base,F,H0);Rp=binary_formula(T,h,up,Fp,Hs)
        assert sat(R)==sat(Rp)
        if sat(R):
            ca={v:pm.index(v) for v in range(len(R))}
            for u in range(len(R)):
                for v in range(len(R)):
                    assert ext(R,[u,v])==ext(Rp,[ca[u],ca[v]]);pair_eq+=1
        cases+=1;variants+=len(up);rounds+=a+b
    assert pair_eq>0 and rounds>0
    print('subdivision:',cases,'complete forcing comparisons;',variants,'cheap lifted splits;',explicit_hitters,'explicit equality hitters;',pair_eq,'semantic pair comparisons;',rounds,'strict rounds')


def simple_chain_checks():
    rng=random.Random(46122026);tests=variants=0
    for m in (1,2,4):
        G,info,masks,cuts,models,_=chain(m,3);T,sub=subdivide(G,set(range(sum(w for a,b,w in G.edges))))
        n=len(G.adj);full=(1<<len(T.adj))-1
        def lift(S,mode):
            z=S
            for w,a,b in sub:
                A,B=bool(S>>a&1),bool(S>>b&1)
                if (A and B) or (A!=B and mode=='random' and rng.randrange(2)):z|=1<<w
            return z
        for i in range(m):
            for x in range(8):
                H=special_H(info,i,x);Cs=G.components(H);Csp=T.components(H)
                projected=[C&((1<<n)-1) for C in Csp if C&((1<<n)-1)]
                assert set(projected)==set(Cs) and len(projected)==len(Cs)
                for y in range(8):
                    P=positives(cuts,models[i,y]);U=[lift(S,'conservative') for S in P]
                    U2=[lift(S,'random') for S in P]
                    # Reject empty-projection components using their forced
                    # singleton complements. For nonempty components the
                    # conservative positives are exact; every random lift is
                    # automatically met if the base positive is met.
                    for C in Csp:
                        D=C&((1<<n)-1)
                        if not D:continue
                        e=all(D&S for S in P)
                        assert e==all(C&S for S in U)
                        if e:
                            assert all(C&S for S in U2)
                            assert all(not(C>>w&1) for w,a,b in sub if a<n and b<n and any(bool(M>>a&1)!=bool(M>>b&1) for M in masks))
                        tests+=1
                    variants+=len(U)+len(U2)
        print('simple chain',m,'vertices',len(T.adj))
    print('simple chains:',tests,'component/projection tests;',variants,'conservative/random lifts')


if __name__=='__main__':
    local_checks();subdivision_checks();simple_chain_checks();print('PASS')
