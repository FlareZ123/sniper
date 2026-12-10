#!/usr/bin/env python3
"""Exact variable-horizon chains and literal simultaneous mark orbits."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, product, permutations
from random import Random
from renewal_nonuniform51 import (mul, add_scaled, trimmed, walk, carry, phase,
                                  stirling, types_of, row, ZERO, ONE)


def params(d):
    P=[F(i+2049,d+2049) for i in range(d+1)]
    es=[1-P[j]/P[j+1] for j in range(d)]
    theta=F(1,(d+1)**2); Ls=[]
    for e in es:
        l=1
        while (4*e)**l>theta: l+=1
        Ls.append(l)
    Hs=[2*l-1 for l in Ls]
    return P,es,theta,Hs


def polys(es,Hs,theta):
    B,prod=[],[ONE]
    for e,H in reversed(list(zip(es,Hs))):
        s,r=walk(e,H); S=s[:H]; D=[theta*x for x in r];D[H]+=s[H]
        add_scaled(B,mul(prod,[ZERO]+[e*x for x in D]))
        prod=mul(prod,[ONE]+[e*x for x in S])
    prod[0]-=1
    return trimmed(B),trimmed(prod)


def literal_chain(es,Hs,theta):
    states={(j,1,0):e for j,e in enumerate(es)}
    B,C=[ZERO,ZERO],[ZERO]
    while states:
        C.append(sum(states.values()));nxt=defaultdict(F);done=ZERO
        for (j,h,t),w in states.items():
            for k in range(j):nxt[k,1,0]+=w*es[k]
            e=es[j]
            for hh,p in ((h+1,e),(h-1,1-e)):
                if hh==0:done+=w*p*theta
                elif t==Hs[j]-1:done+=w*p
                else:nxt[j,hh,t+1]+=w*p
        B.append(done);states=nxt
    return trimmed(B),trimmed(C)


def get_marks(types,d,Hs):
    c=(0,)*d;p=None;marks=[]
    for t,(l,r) in enumerate(types):
        cc=carry(c,(l,r))
        if l!=r:p=None
        elif l<phase(c):
            assert p is None or l<p[0]
            p=(l,t,0)
        elif p is not None:
            j,a,age=p
            assert phase(c)==j and c[j]>0
            if cc[j]==0:
                assert t-a+1<=Hs[j]+1
                assert all(x==y and x>=j for x,y in types[a:t+1])
                pattern=tuple(i-a for i in range(a,t+1) if types[i][0]==j)
                assert 2*len(pattern)==t-a+1
                assert not marks or marks[-1][2]<a
                marks.append((j,a,t,pattern));p=None
            elif age==Hs[j]-1:p=None
            else:p=(j,a,age+1)
        c=cc
    return tuple(marks)


def forest(w,bandwidth,types):
    n=len(w)//2;stack=[];seen=set();bad=set(); hp=hq=0
    for k in w:
        if k not in seen:
            seen.add(k)
            if stack:
                assert stack[-1]<k
                if (stack[-1]-1)//bandwidth==(k-1)//bandwidth:
                    bad.update((stack[-1],k))
                    if types[k-1][0]==types[k-1][1]:hp+=1
                    else:hq+=1
            stack.append(k)
        else:
            assert stack.pop()==k
    assert not stack and len(seen)==n
    pure={k for k in bad if types[k-1][0]==types[k-1][1]}
    assert len(pure)<=2*hp+hq
    return pure


def parking(w):
    n=len(w)//2;occ=set();out=[]
    for k in w:
        a=k
        while a in occ:a+=1
        assert a<=2*n
        occ.add(a);out.append(a-k)
    return tuple(out)


def groups(w,types,marks,b):
    bad=forest(w,b,types);G=defaultdict(list);discard=0;n=len(types)
    for j,a,t,pat in marks:
        assert a<=t
        labels=[a+i+1 for i in pat]
        if a//b!=t//b or any(k in bad for k in labels):discard+=1;continue
        G[j,a//b,t-a+1,pat].append(a)
    assert discard<=(n+b-1)//b-1+len(bad)
    return [(g,starts) for g,starts in G.items() if len(starts)>1]


def exchange(w,groups,choices):
    mapping={}
    for ((j,band,l,pat),starts),order in zip(groups,choices):
        for a,b in zip(starts,order):
            for i in pat:
                assert a+i+1 not in mapping
                mapping[a+i+1]=b+i+1
    assert set(mapping)==set(mapping.values())
    return tuple(mapping.get(k,k) for k in w)


def check(w,cuts,Hs,b,rng,exhaustive=False):
    d=len(cuts);types=types_of(w,cuts);marks=get_marks(types,d,Hs)
    G=groups(w,types,marks,b)
    if not G:return len(marks),0,0,0
    disp=parking(w);out=set();trials=0
    if exhaustive:
        options=product(*(permutations(starts) for _,starts in G))
    else:
        options=(tuple(rng.sample(starts,len(starts)) for _,starts in G) for _ in range(5))
    for opt in options:
        v=exchange(w,G,opt)
        assert types_of(v,cuts)==types
        assert get_marks(types_of(v,cuts),d,Hs)==marks
        assert forest(v,b,types)==forest(w,b,types)
        assert parking(v)==disp
        if exhaustive:assert v not in out
        out.add(v);trials+=1
    return len(marks),len(G),len({g[0][0] for g in G}),trials


def main():
    chain_count=0; rng=Random(20261210)
    for d in range(1,9):
        P,es,theta,Hs=params(d)
        for hs in (Hs,[1+2*(j%3) for j in range(d)],[1+2*((d-j)%4) for j in range(d)]):
            B,C=polys(es,hs,theta)
            assert (B,C)==literal_chain(es,hs,theta)
            if hs==Hs:assert sum(B)<=2*theta*sum(C)
            chain_count+=1
    # Two independent nontrivial groups at DIFFERENT cuts; all four combinations.
    w=(5,5,7,7,1,1,3,3,6,6,8,8,2,2,4,4)
    assert check(w,(4,12),[5,5],8,rng,True)==(4,2,2,4)
    cases=marked=nontrivial=multicut=swaps=0
    for n in range(2,7):
        for w in stirling(n):
            for d in range(1,min(n-1,2)+1):
                for cuts in combinations(range(2,2*n,2),d):
                    m,g,k,t=check(w,cuts,[5]*d,n,rng,True)
                    cases+=1;marked+=m;nontrivial+=g>0;multicut+=k>1;swaps+=t
    for _ in range(5000):
        n=rng.randrange(8,81);d=rng.randrange(1,min(n,7));w=[]
        if rng.randrange(3)==0:
            labels=rng.sample(range(1,n+1),n);w=[k for j in labels for k in (j,j)]
        else:
            for k in range(1,n+1):
                i=rng.randrange(len(w)+1);w[i:i]=[k,k]
        cuts=sorted(rng.sample(range(2,2*n,2),d));b=rng.randrange(2,n+1)
        Hs=[1+2*rng.randrange(1,6) for _ in range(d)]
        m,g,k,t=check(tuple(w),cuts,Hs,b,rng)
        marked+=m;nontrivial+=g>0;multicut+=k>1;swaps+=t
    print(f'PASS chains={chain_count} exhaustive_word_cuts={cases} random_words=5000 marks={marked} nontrivial_cases={nontrivial} multicuts={multicut} orbit_checks={swaps} explicit_multicut=4')

if __name__=='__main__':main()
