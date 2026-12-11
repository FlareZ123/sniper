#!/usr/bin/env python3
"""Finite checks for the layered annealed count identities.
The large-degree existence, repair bound and concentration are analytic.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from math import comb, factorial, prod


def fall(n, j):
    assert 0 <= j <= n
    return prod(range(n-j+1, n+1))


def weight(k, Ns, Ds, bs, ms):
    r = k-1
    t = len(Ds)
    v = k*(k+1)//2
    C = Ns[-1]//v
    assert Ns[-1] == C*v
    assert all(r*Ns[i]*Ds[i] == Ns[i+1]*bs[i+1] for i in range(t))
    us = [Ns[i] - (r*ms[i-1] if i else 0) - ms[i] for i in range(t)]
    us += [Ns[t]-r*ms[t-1]-k*ms[t]]
    if min(us)<0 or not 0<=ms[t]<=C or min(ms)<0:
        return Q(0), us
    W = Q(comb(C,ms[t])*(k+1)**ms[t]*factorial(Ns[t]-k*ms[t]),factorial(us[t]))
    for i in range(t):
        W *= Q(Ds[i]**ms[i]*bs[i+1]**(r*ms[i])*factorial(Ns[i]),
               factorial(ms[i])*fall(r*Ns[i]*Ds[i],r*ms[i])*factorial(us[i]))
    return W,us


def all_ratios(k,Ns,Ds,bs):
    t=len(Ds); r=k-1; C=Ns[t]//(k*(k+1)//2); num=0
    for ms in product(*(range(Ns[i]+1) for i in range(t)),range(C+1)):
        W,us=weight(k,Ns,Ds,bs,ms)
        if W==0: continue
        for i in range(t+1):
            mp=list(ms);mp[i]+=1
            WP,_=weight(k,Ns,Ds,bs,mp)
            if WP==0: continue
            if i<t:
                R=Q(Ds[i]*bs[i+1]**r*us[i]*fall(us[i+1],r),
                    (ms[i]+1)*fall(r*(Ns[i]*Ds[i]-ms[i]),r))
            else:
                R=Q((k+1)*(C-ms[t])*fall(us[t],k),
                    (ms[t]+1)*fall(Ns[t]-k*ms[t],k))
            assert WP==W*R,(ms,i,WP,W*R)
            num+=1
    return num


def exact_one_layer():
    # k=3,d=3: one parent, 3 slots, 6 bottom vertices with one stub,
    # one terminal K4 clique motif on the 6 unordered pairs.
    pairs=list(combinations(range(4),2)); motif=[{i for i,p in enumerate(pairs) if j in p} for j in range(4)]
    counts=Counter(); linear_counts=Counter(); nconf=0; nlinear=0
    for perm in permutations(range(6)):
        nconf+=1
        edges=[{perm[2*i],perm[2*i+1]} for i in range(3)]
        linear=all(len(e&f)<=1 for e in edges for f in motif)
        nlinear+=linear
        for a,b in product([None,*range(3)],[None,*range(4)]):
            if a is not None and b is not None and edges[a]&motif[b]: continue
            key=(int(a is not None),int(b is not None))
            counts[key]+=1
            if linear: linear_counts[key]+=1
    for ms,n in counts.items():
        W,_=weight(3,[1,6],[3],[0,1],ms)
        assert Q(n,nconf)==W,(ms,n,nconf,W)
    assert nconf==720 and nlinear==48
    print('one-layer:',nconf,'configurations,',nlinear,'linear; pair counts',sorted(counts.items()))
    print('linear marked counts',sorted(linear_counts.items()))


if __name__=='__main__':
    exact_one_layer()
    # Two regular-layer examples; counts are exact combinatorial factors.
    total=all_ratios(3,[1,6,24],[3,2],[0,1,1])
    total+=all_ratios(3,[3,12],[4],[0,2])
    # Additional k=4 regular example with N_t divisible by binom(5,2)=10.
    total+=all_ratios(4,[5,30],[4],[0,2])
    print('PASS:',total,'exact positive consecutive count ratios')
