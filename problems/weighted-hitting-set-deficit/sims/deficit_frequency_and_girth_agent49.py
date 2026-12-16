#!/usr/bin/env python3
"""Exact diagnostics for frequency cutoff and short-cycle adjunction; no sampled premise."""
from attachment_gluing_agent49 import Q,W,minima,wt,exp_neg_lower
from random import Random
from itertools import combinations
from collections import defaultdict,Counter
from functools import reduce
from operator import mul

P=Q(632121,10**6)
def prod(a):return reduce(mul,a,Q(1))
def subsets(a):
    a=sorted(a)
    for i in range(len(a)+1):yield from map(frozenset,combinations(a,i))
def tau(A):return min(map(len,minima(A)))
def scalar_checks():
    assert 1-exp_neg_lower(Q(1))<P
    assert 6*P**4<1 and 5*P**4<1 and P*Q(7,6)<1
    def half(c):
        left=[c[0]];right=[c[-1]]
        while len(c)>1:
            c=[(x+y)/2 for x,y in zip(c,c[1:])];left.append(c[0]);right.append(c[-1])
        return left,right[::-1]
    for k in (3,4):
        n=k+1;a=P**(k-2);b=P**(k-1)
        c=[Q(i,n)-b+(a if i==0 else 0) for i in range(n+1)]
        l,r=half(c);assert min(l)>0 and min(r)>0
        print('K',k,'r>=2 Bernstein half minima',min(l),min(r))
    for k,r,x in [(3,0,Q(1,100)),(3,1,Q(5,16)),(4,1,Q(1,8)),(2,0,Q(1,5)),(2,1,Q(3,5))]:
        assert x+(1-x)**(k+1)*P**(k-r)>P**(k-min(r,1))
    assert Q(3,4)>P
    print('All exact frequency-cutoff scalar comparisons PASS')

def split_trials(n=1000):
    rng=Random(49713);counts=Counter()
    for _ in range(n):
        x=Q(rng.randrange(1,10),10);k=rng.randrange(2,8);m=rng.randrange(k,k+5);w={j:Q(rng.randrange(1,6),10) for j in range(7)};A=[]
        for i in range(m):
            target=1-(x if i<k else 0);r=set()
            for j in rng.sample(range(7),7):
                if sum(w[v] for v in r|{j})<=target and rng.randrange(3)==0:r.add(j)
            if sum(w[v] for v in r)<target:
                c=len(w);w[c]=target-sum(w[v] for v in r);r.add(c)
            assert r;A.append(frozenset(r))
        c=len(w);w[c]=x
        merged=[r|{c} if i<k else r for i,r in enumerate(A)]
        split=[]
        for i,r in enumerate(A):
            if i<k:w[c+1+i]=x;split.append(r|{c+1+i})
            else:split.append(r)
        a=W(A,w);b=W(A[k:],w);s=W(split,w);M=W(merged,w);t0=tau(A[k:]);t1=tau(split);r=t1-t0
        assert 0<=r<=k and tau(merged)==t0+min(r,1) and tau(A)==t1
        assert a>=(1-x)**k*s and M>=x*b+(1-x)*a and M>=x*b+(1-x)**(k+1)*s
        assert M>=(x+(1-x)**k)*s
        counts[k,r]+=1
    print(n,'exact frequency split/deletion tests PASS;',len(counts),'(frequency,gap) profiles')

def mark_groups(A,D):
    group={};pairs=set()
    for r in A:
        marks=r&D;assert len(marks)<=1
        if marks:
            a=next(iter(marks))
            for u in r-D:
                assert u not in group or group[u]==a;group[u]=a
    for r in A:
        if r&D:continue
        hits=sorted({group[u] for u in r if u in group})
        pairs.update(combinations(hits,2))
    degrees=Counter(a for pair in pairs for a in pair)
    assert all(v<=1 for v in degrees.values())
    return group,pairs

def swap_check(A,D,w):
    group,pairs=mark_groups(A,D);ms=minima(A);weights={T:wt(T,w) for T in ms};F=sum(weights.values(),Q(0));t=sum(w[c] for c in D)
    budget=defaultdict(Q);loss=Q(0);conflicts=0;bad_inputs=0;allocations=0
    for T in ms:
        if T&D or not weights[T]:continue
        bad={}
        for a in D:
            if w[a]==0:continue
            if any(not any(r&(T|{a})=={u} for r in A) for u in T):
                choices=[V for V in ms if a in V and V<=T|{a}]
                assert choices
                V=min(choices,key=lambda V:(len(V),tuple(sorted(V))));X=T-V;assert X
                assert all(group[u]==a for u in X);bad[a]=X
        bad_inputs+=bool(bad)
        conflict=set();removed={u:a for a,X in bad.items() for u in X}
        for r in A:
            if r&D:continue
            hits=r&T
            if hits and all(u in removed for u in hits):
                E=frozenset(removed[u] for u in hits);assert len(E)>=2;conflict.add(E)
        assert all(not e&f for e,f in combinations(conflict,2));conflicts+=bool(conflict)
        g=Q(0)
        for S in subsets(bad):
            if any(E<=S for E in conflict):continue
            R=T-frozenset(u for a in S for u in bad[a]);U=R|S
            assert U in ms and U&D==S
            mult=prod(w[a]/(1-w[a]) for a in S);budget[U]+=weights[T]*mult;g+=mult;allocations+=1
            for a in S:
                residual=[r-D for r in A if a in r and not r&R]
                assert residual and bad[a] in minima(residual)
                assert W(residual,w)<=1-w[a]
        expected=prod((1-prod(w[a] for a in E))/prod(1-w[a] for a in E) for E in conflict)
        expected*=prod(1/(1-w[a]) for a in bad if not any(a in E for E in conflict));assert expected==g
        y=sum((w[a] for a in bad),Q(0));assert g*exp_neg_lower(y)>=1 or g==1 and y==0
        loss+=weights[T]*(1-t+y)
    assert all(budget[U]<=weights[U] for U in budget)
    assert F-W(A+[D],w)==loss and loss<=F*exp_neg_lower(t)
    return bad_inputs,conflicts,allocations

def make_trial(rng,matching):
    w={};rows=[];marks=[];group_raw=[]
    def color(m):
        c=len(w);w[c]=m;return c
    n=rng.randrange(2,4)
    for i in range(n):
        a=color(Q(rng.randrange(1,4),12));marks.append(a);raw=[]
        for _ in range(rng.randrange(1,3)):
            u=color(Q(rng.randrange(1,5),12));raw.append(u);rows.append({a,u})
        group_raw.append(raw)
    if matching:
        u=group_raw[0][0];v=group_raw[1][0];z=color(Q(1,12));rows.append({u,v,z})
        indices=range(2,n)
    else:indices=range(n)
    remote=[]
    for i in indices:
        z=color(Q(rng.randrange(1,4),12));remote.append(z);rows.append(set(group_raw[i])|{z})
    if remote:rows.append(set(remote)|{color(Q(1,12))})
    for r in rows:
        rem=1-sum(w[c] for c in r);assert rem>=0
        if rem:r.add(color(rem*Q(rng.randrange(1,5),4)))
    D=set(marks);rem=1-sum(w[c] for c in D)
    if rem:D.add(color(rem*Q(rng.randrange(0,5),4)))
    return [frozenset(r) for r in rows],frozenset(D),w

def girth_trials(n=240):
    rng=Random(49491);counts=[0,0,0]
    for i in range(n):
        vals=swap_check(*make_trial(rng,i%2==0));counts=[a+b for a,b in zip(counts,vals)]
    print(n,'arbitrary-frequency local cycle/conflict tests PASS;',counts,'bad inputs, conflict inputs, allocations')

if __name__=='__main__':
    scalar_checks();split_trials();girth_trials()
