#!/usr/bin/env python3
"""Construct literal NCI words for chi=1 simplicial 2-complexes, edge degree <=2.
The new greatest element has an extra sentinel bit, so even a simplex is legal.
Run beside nci_multiplier_cut_agent3.py (standard library only).
"""
from itertools import combinations, permutations
import random
from nci_multiplier_cut_agent3 import le, rowsort, coeff, columns, replay


def face_lattice(n, triangles, edges=()):
    F={0}|{1<<i for i in range(n)}|set(edges)
    for t in triangles:
        assert t.bit_count()==3 and t < 1<<n
        x=t
        while x: F.add(x); x=(x-1)&t
    F.add((1<<(n+1))-1)
    return F


def graph_components(V,E):
    left=set(V)
    while left:
        a=min(left); S={a}; queue=[a]; left.remove(a)
        for v in queue:
            for w in sorted(left):
                if v|w in E: S.add(w); left.remove(w); queue.append(w)
        yield S


def two_complex_word(F,order=None):
    F=set(F); U=max(F,key=int.bit_count); P=F-{0,U}; c=coeff(F)
    assert P and c[U]==0 and all(c[s]==(-1)**(s.bit_count()+1) for s in P)
    assert all(1<=s.bit_count()<=3 for s in P)
    allv={s for s in P if s.bit_count()==1}; alle={s for s in P if s.bit_count()==2}
    triangles={s for s in P if s.bit_count()==3}
    edeg={e:sum(le(e,t) for t in triangles) for e in alle}
    assert all(d<=2 for d in edeg.values())
    B={s for s in P if not any(t!=s and le(s,t) for t in P)}; m=len(B)
    V=allv-B; E=alle-B; E2={e for e in E if edeg[e]==2}
    assert all(edeg[e] in (1,2) for e in E)
    dv={v:sum(le(v,f) for f in B) for v in V}
    d2={v:sum(le(v,e) for e in E2) for v in V}
    w={v:1-dv[v]+d2[v] for v in V}
    assert all(w[v]<=1 and (w[v]!=1 or d2[v]>=3) for v in V)
    assert len(E2)-sum(w.values())==m-1
    order=sorted(V) if order is None else list(order)
    assert len(order)==len(V) and set(order)==V
    C=columns(F); idx={t:i for i,t in enumerate(rowsort(F-{0}))}; state=0; word=[]
    def present(s): return bool(state>>idx[s]&1)
    def balance(): return sum(present(e) for e in E2)-sum(w[v] for v in V if present(v))
    def move(sg,s):
        nonlocal state
        mask=C[s]; assert c[s] and state&mask==(0 if sg==1 else mask)
        state^=mask; word.append((sg,s))
        assert int(present(U))==sum(present(f) for f in B)-balance()
    def prepare(sg,required):
        want=sg==-1; active={f for f in B if present(f)}
        if present(U)!=want:
            if want:
                f=min(B-active); move(1,f); active.add(f)
            else:
                f=min(active); move(-1,f); active.remove(f)
        assert len(active)>=len(required) if want else len(active)+len(required)<=m
        while True:
            bad=required-active if want else required&active
            if not bad: break
            x=min(bad)
            if want:
                y=min(active-required); move(-1,y); move(1,x); active.remove(y); active.add(x)
            else:
                y=min(B-active-required); move(1,y); move(-1,x); active.add(y); active.remove(x)
    endpoints={e:(e&-e,e^(e&-e)) for e in E}
    def inside(e,S):
        a,b=endpoints[e]; return a in S and b in S
    def boundary(e,S,T):
        a,b=endpoints[e]; return (a in S and b in T) or (b in S and a in T)
    def deficient(C): return all(w[v]==1 for v in C) and sum(inside(e,C) for e in E2)==len(C)-1
    S=set(); cleared=set(); earlymax=0
    assert not any(deficient(K) for K in graph_components(V,E2))
    for v in order:
        T=V-S-{v}; comps=list(graph_components(T,E2)); plan={e for e in E if le(v,e) and present(e)}
        a=sum(deficient(K) for K in graph_components(S,E2)); b=sum(deficient(K) for K in comps)
        early=set()
        for K in comps:
            inherited={e for e in cleared if e in E2 and boundary(e,S,K)}
            if deficient(K):
                assert len(inherited)<=1
                cross={e for e in E2 if boundary(e,S,K)}; assert len(cross)>=2
                if not inherited:
                    e=min(cross); assert present(e) and e not in plan; plan.add(e); inherited={e}
                early|=inherited
            else: assert not inherited
        assert len(early)==b
        cross=sum(boundary(e,S,T) for e in E2); assert cross>=a+b
        final=balance()-len(plan&E2)
        assert 0<=final<=m-dv[v]
        assert final==m-dv[v]+sum(w[x] for x in T)-sum(inside(e,T) for e in E2)-b
        for e in sorted(plan):
            t=balance(); assert 0<=t<=m-1 and (edeg[e]==1 or t>=1)
            prepare(-1,{f for f in B if le(e,f)}); move(-1,e); cleared.add(e)
        assert balance()==final and not any(present(e) for e in E if le(v,e))
        prepare(1,{f for f in B if le(v,f)}); move(1,v); S.add(v)
        assert all(present(e) for e in E if inside(e,S))
        assert {e for e in E if boundary(e,S,T) and not present(e)}==early
        earlymax=max(earlymax,len(early))
    assert cleared==E and balance()==m-1
    if not present(U): move(1,min(B-{f for f in B if present(f)}))
    replay(F,word)
    assert [s for sg,s in word if sg==1 and s in V]==order
    assert sorted(s for sg,s in word if sg==-1 and s in E)==sorted(E)
    assert all(s in B or (s in V and sg==1) or (s in E and sg==-1) for sg,s in word)
    assert len(word)<=2*len(V)+6*len(E)+6*m+1<=6*len(F)-11
    return word,earlymax


def exhaustive():
    counts=[]; replayn=0; maxlen=0; maxearly=0
    for n in range(1,6):
        E=[sum(1<<i for i in a) for a in combinations(range(n),2)]
        T=[sum(1<<i for i in a) for a in combinations(range(n),3)]
        c=0
        for bits in range(1<<len(T)):
            tri=[t for i,t in enumerate(T) if bits>>i&1]
            d={e:sum(le(e,t) for t in tri) for e in E}
            if max(d.values(),default=0)>2: continue
            free=[e for e in E if d[e]==0]; forced=len(E)-len(free)
            q=n+len(tri)-1-forced
            if not 0<=q<=len(free): continue
            for extra in combinations(free,q):
                F=face_lattice(n,tri,extra); c+=1; U=max(F)
                V=[s for s in F-{0,U} if s.bit_count()==1 and any(s!=t and le(s,t) for t in F-{0,U})]
                orders=list(permutations(V)) if n<=4 else [sorted(V),sorted(V,reverse=True)]
                for order in orders:
                    word,early=two_complex_word(F,order); replayn+=1; maxlen=max(maxlen,len(word)); maxearly=max(maxearly,early)
        counts.append(c)
    print('exhaustive n=1..5 chi1 complexes:',counts,'total',sum(counts))
    print('exhaustive order/word guard replays:',replayn,'max length',maxlen,'max early',maxearly)


def random_tests():
    rng=random.Random(741623); count=0; maxlen=0; maxearly=0; disconnected=0; nonpure=0
    for _ in range(2500):
        n=rng.randrange(6,23); E=[sum(1<<i for i in a) for a in combinations(range(n),2)]
        T=[sum(1<<i for i in a) for a in combinations(range(n),3)]; rng.shuffle(T)
        tri=[]; d={e:0 for e in E}
        goal=rng.randrange(0,n+2)
        for t in T:
            if len(tri)==goal: break
            es=[e for e in E if le(e,t)]
            if any(d[e]>=2 for e in es): continue
            tri.append(t)
            for e in es: d[e]+=1
        free=[e for e in E if d[e]==0]; q=n+len(tri)-1-(len(E)-len(free))
        if not 0<=q<=len(free): continue
        extra=rng.sample(free,q); F=face_lattice(n,tri,extra); U=max(F)
        V=[s for s in F-{0,U} if s.bit_count()==1 and any(s!=t and le(s,t) for t in F-{0,U})]
        rng.shuffle(V); word,early=two_complex_word(F,V); count+=1; maxlen=max(maxlen,len(word)); maxearly=max(maxearly,early)
        disconnected+=len(list(graph_components({1<<i for i in range(n)},{e for e in F if e.bit_count()==2})))>1
        nonpure+=bool(extra) and bool(tri)
    print('random larger chi1 exact words:',count,'disconnected',disconnected,'nonpure',nonpure,'max length',maxlen,'max early',maxearly)


def torus(offset=0,k=3):
    def v(i,j): return 1<<(offset+(i%k)*k+j%k)
    return [t for i in range(k) for j in range(k) for t in (v(i,j)|v(i+1,j)|v(i+1,j+1),v(i,j)|v(i,j+1)|v(i+1,j+1))]


def examples():
    rng=random.Random(741624); sphere=[(1<<x)|(1<<y)|(1<<z) for x in (0,1) for y in (2,3) for z in (4,5)]
    # Wedge sphere (chi 2) and torus (chi 0), sharing vertex 5: pure closed, cut vertex, chi 1.
    F1=face_lattice(14,sphere+torus(5))
    # Disjoint RP2 and torus: pure closed, disconnected, chi 1.
    rp=[sum(1<<i for i in t) for t in [(0,1,2),(0,1,3),(0,2,4),(0,3,5),(0,4,5),(1,2,5),(1,3,4),(1,4,5),(2,3,4),(2,3,5)]]
    F2=face_lattice(15,rp+torus(6))
    # Sphere wedged with an 8-cycle: nonpure, closed triangular core, chi 1.
    cyc=[5]+list(range(6,13)); ee=[(1<<cyc[i])|(1<<cyc[(i+1)%len(cyc)]) for i in range(len(cyc))]
    F3=face_lattice(13,sphere,ee)
    # RP2 plus 8 disjoint tori: several simultaneous early-cleared components.
    F4=face_lattice(6+9*8,rp+[t for j in range(8) for t in torus(6+9*j)])
    for name,F in [('wedge sphere+torus',F1),('disjoint RP2+torus',F2),('sphere+cycle',F3),('RP2+8 tori',F4)]:
        U=max(F); V=[s for s in F-{0,U} if s.bit_count()==1 and any(s!=t and le(s,t) for t in F-{0,U})]
        maxlen=maxearly=0
        for _ in range(30):
            rng.shuffle(V); word,early=two_complex_word(F,V); maxlen=max(maxlen,len(word)); maxearly=max(maxearly,early)
        print(name,'order',len(F),'30 arbitrary orders, max word',maxlen,'max early',maxearly)

if __name__=='__main__':
    exhaustive(); random_tests(); examples()
