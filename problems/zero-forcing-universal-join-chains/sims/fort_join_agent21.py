#!/usr/bin/env python3
"""Independent exact tests for universal joins and twin substitution."""
from collections import Counter
from itertools import combinations, product
from math import comb


def masks(n):
    return range(1 << n)


def bits(s):
    while s:
        b=s & -s
        yield b.bit_length()-1
        s ^= b


def graph(n, e):
    a=[0]*n
    for i,j in e:
        a[i] |= 1<<j
        a[j] |= 1<<i
    return a


def atlas_labeled(n):
    E=list(combinations(range(n),2))
    for mask in masks(len(E)):
        yield graph(n,[E[i] for i in bits(mask)])


def closure(a, blue):
    full=(1<<len(a))-1
    while True:
        white=full ^ blue
        added=0
        for i in bits(blue):
            v=a[i]&white
            if v and not v&(v-1):
                added |= v
        if not added:
            return blue
        blue |= added


def forcing_and_forts(a):
    n=len(a); full=(1<<n)-1
    win=[closure(a,full^w)==full for w in masks(n)]
    maxwhite=[w for w in masks(n) if win[w] and all(not win[w|(1<<i)] for i in bits(full^w))]
    # Inclusion-minimal unsuccessful whites are precisely the minimal forts.
    forts=[w for w in range(1,full+1) if not win[w] and all(win[w^(1<<i)] for i in bits(w))]
    return Counter(n-w.bit_count() for w in maxwhite),Counter(w.bit_count() for w in forts)


def base_polys(a):
    n=len(a); full=(1<<n)-1
    f0=[(full^closure(a,s)).bit_count()<=1 for s in masks(n)]
    f1=[f0[s] and any(not(a[i] & (full^s)) for i in bits(s)) for s in masks(n)]
    A=Counter(s.bit_count() for s in masks(n) if f0[s] and not f1[s] and all(not f0[s^(1<<i)] for i in bits(s)))
    B=Counter(s.bit_count() for s in masks(n) if f1[s] and all(not f1[s^(1<<i)] for i in bits(s)))
    # F>=2 from literal outside-neighbor fort test, not the closure oracle.
    F=[w for w in masks(n) if w.bit_count()>=2 and all((a[i]&w).bit_count()!=1 for i in bits(full^w))]
    F.sort(key=int.bit_count); fm=[]
    for w in F:
        if not any(w & u == u for u in fm): fm.append(w)
    D=[w for w in masks(n) if all(a[i]&w for i in bits(full^w))]
    D.sort(key=int.bit_count); dm=[]
    for w in D:
        if not any(w & u == u for u in dm): dm.append(w)
    Dstar=[w for w in dm if not any(w & u == u for u in fm)]
    return A,B,Counter(w.bit_count() for w in fm),Counter(w.bit_count() for w in Dstar)


def poly_shift(c,s,k=1):
    return Counter({j+s:k*v for j,v in c.items() if k*v})


def join_univ(a,t):
    n=len(a); m=n+t; full=(1<<m)-1; T=full^((1<<n)-1)
    return [v|T for v in a]+[full^(1<<i) for i in range(n,m)]


def twin_classes(a):
    n=len(a); C=[]; rest=set(range(n))
    while rest:
        v=min(rest)
        X={w for w in rest if (a[v]^a[w]) & ~((1<<v)|(1<<w))==0}
        C.append(X); rest-=X
    return C


def check_wellfailed(a,forts):
    n=len(a); C=twin_classes(a); full=(1<<n)-1
    if not any(a):
        assert len(forts)<=1 and (not forts or list(forts)==[1]); return
    if 0 in a:
        assert len(forts)>1; return
    if all(len(c)==1 for c in C): return
    W=sum(1<<min(c) for c in C)
    ok=closure(a,full^W)==full
    assert ok == (set(forts)=={2})
    if ok:
        M,F=forcing_and_forts(a)
        count=1
        for c in C: count*=len(c)
        assert M==Counter({n-len(C):count})
        assert F==Counter({2:sum(comb(len(c),2) for c in C)})


def inflate(a,t,loop):
    m=len(a); start=[0]
    for s in t: start.append(start[-1]+s)
    blocks=[((1<<t[i])-1)<<start[i] for i in range(m)]
    A=[]
    for i in range(m):
        ext=sum(blocks[j] for j in bits(a[i]))
        for v in range(start[i],start[i+1]):
            A.append(ext|(blocks[i]^(1<<v) if loop[i] else 0))
    return A


def quotient(a,t,loop):
    m=len(a); full=(1<<m)-1
    def peel(w):
        while w:
            nextw=w
            for i in range(m):
                if t[i]==1 and w&(1<<i): continue
                q=w&(a[i]|((1<<i) if loop[i] else 0))
                if q and not q&(q-1): nextw &= ~q
            if nextw==w: return False
            w=nextw
        return True
    win=[peel(w) for w in masks(m)]
    def lift(w):
        z=1
        for i in bits(w): z*=t[i]
        return z
    M=Counter(); F=Counter()
    for w in masks(m):
        if win[w] and all(not win[w|(1<<i)] for i in bits(full^w)):
            M[sum(t)-w.bit_count()]+=lift(w)
        if w and not win[w] and all(win[w^(1<<i)] for i in bits(w)):
            F[w.bit_count()]+=lift(w)
    for i in range(m):
        if t[i]>=2 and (loop[i] or a[i]): F[2]+=comb(t[i],2)
    return +M,+F


def main():
    base=joins=seeds=wf=0
    for n in range(1,6):
        for a in atlas_labeled(n):
            base+=1
            A,B,F,D=base_polys(a)
            for t in (1,2,3):
                G=join_univ(a,t)
                M0,F0=forcing_and_forts(G)
                M=poly_shift(A,t)+poly_shift(B,t-1,t)
                FF=F+poly_shift(D,1,t)+Counter({2:comb(t,2)})
                assert M0==M and F0==+FF, (a,t,M0,M,F0,FF)
                check_wellfailed(G,F0)
                joins+=1; seeds+=1<<len(G)
            M0,F0=forcing_and_forts(a)
            check_wellfailed(a,F0); wf+=1
    print('all labeled bases',base,'joins',joins,'join seeds',seeds,'base well-failed checks',wf)
    cnt=0; ns=0
    for n in range(1,5):
        for a in atlas_labeled(n):
            for state in product(range(5),repeat=n):
                # 0 singleton, 1/2 independent sizes 2/3, 3/4 clique sizes 2/3.
                t=tuple((1,2,3,2,3)[s] for s in state)
                loop=tuple(s>=3 for s in state)
                if sum(t)>9: continue
                G=inflate(a,t,loop)
                got=forcing_and_forts(G); expected=quotient(a,t,loop)
                assert got==expected,(a,t,loop,got,expected)
                cnt+=1; ns+=1<<len(G)
    print('heterogeneous twin inflations',cnt,'literal seeds',ns)
    C5=graph(5,[(i,(i+1)%5) for i in range(5)])
    print('C5 fort spectrum',forcing_and_forts(C5)[1], 'cone',forcing_and_forts(join_univ(C5,1))[1], 'double cone',forcing_and_forts(join_univ(C5,2))[1])

if __name__=='__main__': main()
