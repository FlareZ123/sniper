#!/usr/bin/env python3
"""Literal NCI winners for arbitrary finite simplicial complexes of dim <=2 and chi=1.
No bound on triangle incidence, connectivity or purity. Standard library only;
run beside nci_multiplier_cut_agent3.py and nci_two_complex_agent3.py.
"""
from itertools import combinations, permutations
import random
from nci_multiplier_cut_agent3 import le, rowsort, coeff, columns, replay
from nci_two_complex_agent3 import face_lattice, graph_components, torus


def all_two_complex_word(F,order=None):
    F=set(F); U=max(F,key=int.bit_count); P=F-{0,U}; c=coeff(F)
    assert P and c[U]==0 and all(c[s]==(-1)**(s.bit_count()+1) for s in P)
    assert all(1<=s.bit_count()<=3 for s in P)
    allv={s for s in P if s.bit_count()==1}; alle={s for s in P if s.bit_count()==2}
    triangles={s for s in P if s.bit_count()==3}
    B={s for s in P if not any(t!=s and le(s,t) for t in P)}; m=len(B)
    V=allv-B; E=alle-B
    inc={e:{f for f in B if le(e,f)} for e in E}
    k={e:len(inc[e])-1 for e in E}
    assert all(q>=0 for q in k.values())
    assert all(k[e]+k[f]<=m-1 for e,f in combinations(E,2))
    inc.update({v:{f for f in B if le(v,f)} for v in V})
    dv={v:len(inc[v]) for v in V}
    w={v:1-dv[v]+sum(k[e] for e in E if le(v,e)) for v in V}
    assert sum(k.values())-sum(w.values())==m-1
    order=sorted(V) if order is None else list(order)
    assert len(order)==len(V) and set(order)==V
    endpoints={e:(e&-e,e^(e&-e)) for e in E}
    def inside(e,S):
        a,b=endpoints[e]; return a in S and b in S
    def cross(e,S,T):
        a,b=endpoints[e]; return (a in S and b in T) or (b in S and a in T)
    def deficit(S): return sum(w[x] for x in S)-sum(k[e] for e in E if inside(e,S))
    C=columns(F); idx={t:i for i,t in enumerate(rowsort(F-{0}))}; state=0; word=[]
    def present(s): return bool(state>>idx[s]&1)
    def balance(): return sum(k[e] for e in E if present(e))-sum(w[v] for v in V if present(v))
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
    S=set(); nonmonotone=0
    for v in order:
        T=V-S-{v}; C0={e for e in E if cross(e,S,T)}; cap=sum(k[e] for e in C0)
        DS,DT=deficit(S),deficit(T); M=m-dv[v]
        # Cut inequalities and exact width, independent of any prior edge state.
        assert DS<=cap and DT<=cap and DS+DT==cap-M
        assert all(k[e]<=M for e in C0)
        absent=set(); r=0
        for e in sorted(C0):
            if r>=max(0,DT): break
            absent.add(e); r+=k[e]
        assert max(0,DT)<=r<=cap-DS
        desired=C0-absent
        # All edges with unprocessed endpoint v must be absent; edges inside S full.
        current={e for e in E if cross(e,S,T|{v}) and present(e)}
        remove=current-desired; add=desired-current
        assert M+DT-r==balance()+sum(k[e] for e in add)-sum(k[e] for e in remove)
        assert 0<=M+DT-r<=M
        while remove or add:
            t=balance(); assert 0<=t<=m-1
            candidates=[(-1,e) for e in remove if k[e]<=t]+[(1,e) for e in add if t+k[e]<=m-1]
            assert candidates, (v,t,remove,add,m)
            sg,e=min(candidates)
            if sg==-1: remove.remove(e)
            else: add.remove(e); nonmonotone+=1
            prepare(sg,inc[e]); move(sg,e)
        assert balance()==M+DT-r and not any(present(e) for e in E if le(v,e))
        prepare(1,inc[v]); move(1,v); S.add(v)
        assert all(present(e) for e in E if inside(e,S))
        assert not any(present(e) for e in E if inside(e,V-S))
    assert balance()==m-1
    if not present(U): move(1,min(B-{f for f in B if present(f)}))
    replay(F,word)
    assert [s for sg,s in word if sg==1 and s in V]==order
    assert all(s in B or s in E or (s in V and sg==1) for sg,s in word)
    assert len(word)<=2*len(V)+2*sum(dv.values())+len(V)*sum(2+2*len(inc[e]) for e in E)+1
    return word,nonmonotone


def exhaustive():
    counts=[]; replayn=0; maxlen=0; maxextra=0; high=0
    for n in range(1,6):
        E=[sum(1<<i for i in a) for a in combinations(range(n),2)]
        T=[sum(1<<i for i in a) for a in combinations(range(n),3)]
        count=0
        for bits in range(1<<len(T)):
            tri=[t for i,t in enumerate(T) if bits>>i&1]
            d={e:sum(le(e,t) for t in tri) for e in E}
            free=[e for e in E if d[e]==0]; q=n+len(tri)-1-(len(E)-len(free))
            if not 0<=q<=len(free): continue
            for extra in combinations(free,q):
                F=face_lattice(n,tri,extra); count+=1; U=max(F)
                high+=max(d.values(),default=0)>2
                V=[s for s in F-{0,U} if s.bit_count()==1 and any(s!=t and le(s,t) for t in F-{0,U})]
                orders=list(permutations(V)) if n<=4 else [sorted(V),sorted(V,reverse=True)]
                for order in orders:
                    word,extra=all_two_complex_word(F,order); replayn+=1; maxlen=max(maxlen,len(word)); maxextra=max(maxextra,extra)
        counts.append(count)
    print('exhaustive n=1..5 arbitrary-degree chi1 complexes:',counts,'total',sum(counts),'high degree',high)
    print('exhaustive guard replays:',replayn,'max length',maxlen,'max extra +edges',maxextra)


def chi_adjust(n,tri,extra=()):
    # Add isolated vertices (raise chi) or fresh vertices with maximal edges (lower chi).
    E={e for e in extra}; E|={sum(1<<i for i in a) for t in tri for a in combinations([i for i in range(n) if t>>i&1],2)}
    chi=n-len(E)+len(tri); ex=set(extra)
    if chi<1: n+=1-chi; chi=1
    while chi>1:
        d=min(n,chi); v=1<<n
        for j in range(d): ex.add(v|(1<<j))
        n+=1; chi+=1-d
    return face_lattice(n,tri,ex)


def random_tests():
    rng=random.Random(741625); count=high=pluscases=0; maxlen=maxextra=maxdeg=0; maxorder=0
    for _ in range(1000):
        n=rng.randrange(5,13); T=[sum(1<<i for i in a) for a in combinations(range(n),3)]
        rng.shuffle(T); tri=T[:rng.randrange(len(T)+1)]
        F=chi_adjust(n,tri); U=max(F)
        if len(F)>220: continue
        deg=max((sum(le(e,t) for t in tri) for e in F if e.bit_count()==2),default=0)
        V=[s for s in F-{0,U} if s.bit_count()==1 and any(s!=t and le(s,t) for t in F-{0,U})]
        rng.shuffle(V); word,extra=all_two_complex_word(F,V); count+=1; high+=deg>2; pluscases+=extra>0
        maxlen=max(maxlen,len(word)); maxextra=max(maxextra,extra); maxdeg=max(maxdeg,deg); maxorder=max(maxorder,len(F))
    print('random adjusted chi1 complexes:',count,'high degree',high,'edge re-add cases',pluscases,'max degree',maxdeg,'max order',maxorder,'max length',maxlen,'max extra +edges',maxextra)


def examples():
    rng=random.Random(741626)
    for n in (5,6,7,8,9):
        tri=[sum(1<<i for i in a) for a in combinations(range(n),3)]
        F=chi_adjust(n,tri); U=max(F)
        V=[s for s in F-{0,U} if s.bit_count()==1 and any(s!=t and le(s,t) for t in F-{0,U})]
        maxlen=maxextra=0
        for _ in range(10):
            rng.shuffle(V); word,extra=all_two_complex_word(F,V); maxlen=max(maxlen,len(word)); maxextra=max(maxextra,extra)
        print('complete 2-skeleton on',n,'vertices + chi adjustment, order',len(F),'max word',maxlen,'max extra +edges',maxextra)

if __name__=='__main__':
    exhaustive(); random_tests(); examples()
