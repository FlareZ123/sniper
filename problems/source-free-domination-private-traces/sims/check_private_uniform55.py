#!/usr/bin/env python3
"""Exact small-graph test of all pruning/rotation claims, not a proof premise."""
from itertools import combinations
import random


def check(pred, rng):
    n = len(pred)
    V = set(range(n))
    if any(not p for p in pred): return 0
    assert all(v not in pred[v] for v in V)
    def arc(x,y): return x in pred[y]
    def info(S):
        I={v for v in S if pred[v]&S}
        P=set().union(*(pred[v]&S for v in V-S if len(pred[v]&S)==1))
        B=S-P
        W={x:{v for v in I if pred[v]&S=={x}} for x in B}
        return I,P,B,W
    for g in range(n+1):
        dom=[set(ss) for ss in combinations(range(n),g) if all(v in ss or pred[v].intersection(ss) for v in V)]
        if dom: break
    q=max(len(info(S)[1]) for S in dom)
    i=max(len(info(S)[0]) for S in dom)
    s=2*q-g; alpha=q-i; beta=i+q-g
    assert s>=0 and alpha>=0 and beta>=0 and s==alpha+beta
    opts=[S for S in dom if len(info(S)[0])==i]
    tau=sum(1 for T in combinations(V,3) if all(len(pred[v])==1 and pred[v]<=set(T) for v in T))
    # With no loops, a 3-element closed indegree-one set may consist only of a
    # 2-cycle and a third vertex with a predecessor on that cycle. Require
    # outdegree one within the triple as well.
    tau=sum(1 for T in combinations(V,3) if all(len(pred[v])==1 and pred[v]<=set(T) for v in T) and set.union(*(pred[v] for v in T))==set(T))
    assert 69*g<=137*q+tau
    D=16*s+6*beta
    for S in opts:
        I,P,B,W=info(S)
        assert I<=P and all(W[x] for x in B)
        assert len({v for v in S-I if len(pred[v])>1})<=D
        C={b:next(iter(W[b])) for b in B if len(W[b])==1}
        M=set(C); m=len(M); Y={b:pred[b] for b in M}
        assert m>=g-q-beta and i-m<=2*beta
        for b in M:
            assert Y[b] and not Y[b]&S
            assert all(not arc(y,C[b]) for y in Y[b])
            assert all(not (Y[b]&Y[c]) for c in M-{b})
        def fixed(orig, f):
            O=orig.copy(); OI=info(O)[0]; R=set(f)
            assert R<=O-OI and all(arc(y,x) and y not in O for x,y in f.items())
            T=O.copy(); done=[]
            while True:
                TI,TP,TB,TW=info(T)
                possible=[x for x in R&T if x in TB and len(TW[x])==1]
                if not possible: break
                x=rng.choice(possible); y=f[x]
                assert y not in T and (T in opts)
                z=next(iter(TW[x])); assert not arc(y,z)
                T=(T-{x})|{y}; done.append(x)
                assert T in opts and z not in info(T)[0]
                assert O-R<=T and (O-OI)&T<=T-info(T)[0]
            assert len(R&T)<=s and T==(O-set(done))|{f[x] for x in done}
            assert len({f[x] for x in done})==len(done)
            return T,set(done)
        def matching(active, edge):
            # Greedy maximal matching with oriented/witness-labelled edges.
            edges=[(a,b,w) for a,b in combinations(sorted(active),2) if (w:=edge(a,b)) is not None]
            rng.shuffle(edges); out=[]; used=set()
            for a,b,w in edges:
                if a not in used and b not in used:
                    out.append((a,b,w)); used.update((a,b))
            assert all(a in used or b in used for a,b,w in edges)
            return out, used
        def cross_yc(a,b):
            for x,z in [(a,b),(b,a)]:
                for y in Y[x]:
                    if arc(y,C[z]): return x,z,y
        E,U=matching(M,cross_yc)
        T,J=fixed(S,{x:y for a,b,(x,z,y) in E})
        multi={C[z] for a,b,(x,z,y) in E if x in J}
        assert all(len(pred[v]&T)>1 for v in multi) and len(multi)<=beta
        assert len(E)<=s+beta
        M1=M-U
        assert all(not arc(y,C[z]) for x in M1 for y in Y[x] for z in M1)
        L0=alpha+i-m
        def good(T,J,f):
            TI,TP,TB,TW=info(T)
            assert all(C[x] not in TI for x in J)
            assert all(f[x] in TI for x in J)
            cg={C[x] for x in J}&TB
            assert len(cg)>=len(J)-alpha
            G={x for x in J if len(pred[f[x]]&T)==1 and (pred[f[x]]&T)<=cg}
            assert len(J-G)<=L0
            return G
        def cross_old(a,b):
            for x,z in [(a,b),(b,a)]:
                for y in Y[x]:
                    if pred[y]&{z,C[z]}: return x,z,y
        E,U=matching(M1,cross_old)
        f={x:y for a,b,(x,z,y) in E};T,J=fixed(S,f);G=good(T,J,f)
        assert not G and len(E)<=s+L0
        M2=M1-U
        assert all(not (pred[y]&{z,C[z]}) for x in M2 for y in Y[x] for z in M2-{x})
        pairs=M2|{C[x] for x in M2}; outside=S-pairs
        f={x:next(y for y in Y[x] if pred[y]&outside) for x in M2 if any(pred[y]&outside for y in Y[x])}
        T,J=fixed(S,f);G=good(T,J,f)
        assert not G and len(f)<=s+L0
        M3=M2-set(f)
        assert all(C[x] in pred[y]&S and pred[y]&S<={x,C[x]} for x in M3 for y in Y[x])
        def cross_yy(a,b):
            for y in Y[a]:
                for z in Y[b]:
                    if arc(y,z) or arc(z,y): return y,z
        E,U=matching(M3,cross_yy)
        f={x:y for a,b,(u,v) in E for x,y in [(a,u),(b,v)]}
        T,J=fixed(S,f)
        assert len(E)<=s+beta
        M4=M3-U
        assert all(not arc(y,z) and not arc(z,y) for a,b in combinations(M4,2) for y in Y[a] for z in Y[b])
        f={x:next(y for y in Y[x] if arc(x,y)) for x in M4 if any(arc(x,y) for y in Y[x])}
        T,J=fixed(S,f); good(T,J,f)
        T2,J2=fixed(T,{C[x]:x for x in J})
        assert not J2 and len(f)<=2*s
        M5=M4-set(f)
        f={x:min(Y[x]) for x in M5 if len(Y[x])>=2}
        alt={x:min(Y[x]-{y}) for x,y in f.items()}
        T,J=fixed(S,f); T2,J2=fixed(T,{C[x]:x for x in J})
        II,PP,BB,WW=info(T2)
        for x in J:
            if C[x] in J2:
                y=f[x]; z=alt[x]
                assert y in PP-II and z not in T2 and pred[z]&T2=={y}
        assert len(f)<=2*s+alpha
        M6=M5-set(f); r=m-len(M6)
        assert r<=15*s+6*beta
        f={x:next(iter(Y[x])) for x in M6}; T,J=fixed(S,f); T2,J2=fixed(T,{C[x]:x for x in J})
        assert all(C[x] not in info(T)[0] for x in J)
        assert all(f[x] not in info(T2)[0] for x in J if C[x] in J2)
        triples=[{x,C[x],f[x]} for x in J if C[x] in J2 and len(pred[C[x]])==1 and len(pred[f[x]])==1]
        assert all(len(pred[v])==1 and pred[v]<=t for t in triples for v in t)
        assert len(triples)>=m-r-2*s-2*D
    return len(opts)


def main():
    rng=random.Random(550713); count=opts=0
    for n in range(1,5):
        arcs=[(x,y) for x in range(n) for y in range(n) if x!=y]
        for m in range(1<<len(arcs)):
            p=[set() for _ in range(n)]
            for k,(x,y) in enumerate(arcs):
                if m>>k&1:p[y].add(x)
            if not all(p):continue
            opts+=check(p,rng);count+=1
    for n in range(5,13):
        for _ in range(80):
            density=rng.uniform(.06,.7)
            p=[{x for x in range(n) if x!=y and rng.random()<density} for y in range(n)]
            for y in range(n):
                if not p[y]:p[y].add(rng.choice([x for x in range(n) if x!=y]))
            opts+=check(p,rng);count+=1
    # Near-equality stress tests: disjoint source triangles with perturbations
    # including strong links, extra exterior vertices and random added arcs.
    for k in range(1,5):
        for _ in range(30):
            n=3*k; p=[{3*(v//3)+(v+2)%3} for v in range(n)]
            for _ in range(rng.randrange(k+2)):
                x,y=rng.sample(range(n),2);p[y].add(x)
            opts+=check(p,rng);count+=1
    print('PASS',count,'source-free digraphs;',opts,'max-I minimum sets; actual six-stage pruning and fixed-choice rotations')
if __name__=='__main__':main()
