"""Exact cubic-jet obstruction diagnostics for A129. No floating-point tests.
Synthetic Farey paths, actual sampled cutoff cells, and complete Euler lists.
Nondivisibility witnesses certify only the particular tested frozen list;
counts of samples are NOT a uniform theorem.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb
from random import Random
from ear_transfer34 import sample, minimum_fan, terms, dot

def add(u,v): return tuple(a+b for a,b in zip(u,v))
def mul(s,u): return tuple(s*a for a in u)
def moment(terms,d):
    # ascending powers of X, with Y=1
    return [sum(s*comb(d,i)*a**i*b**(d-i) for s,(a,b) in terms)
            for i in range(d+1)]

def trim(p):
    p=list(p)
    while p and not p[-1]: p.pop()
    return p

def divides(f,g):
    f=list(map(Fraction,trim(f)))
    g=list(map(Fraction,trim(g)))
    if not f: return False
    # homogeneous quotient must have degree <= 2 after dehomogenizing
    if len(g)-len(f)>2: return False
    while g and len(g)>=len(f):
        i=len(g)-len(f); q=g[-1]/f[-1]
        for j,c in enumerate(f): g[i+j]-=q*c
        g=trim(g)
    return not g

def paired_paths():
    counts=Counter()
    for length in range(1,9):
        for word in product((0,1),repeat=length):
            p,q=(1,0),(0,1)
            for step in word:
                if step==0: p=add(p,q)
                else: q=add(p,q)
            for s,t in product((-1,1),repeat=2):
                T=[(s,(1,-1)),(-s,(1,0)),(s,(0,1)),
                   (t,add(p,q)),(-t,p),(-t,q)]
                assert moment(T,1)==[0,0]
                f,g=moment(T,3),moment(T,5)
                if len(set(word))==2:
                    assert trim(f) and not divides(f,g), (word,s,t)
                    counts["both_moved_nondivisibility"]+=1
                else:
                    counts["one_endpoint_"+str(divides(f,g))]+=1
    print("synthetic paths",dict(counts),flush=True)

def chart(v):
    return tuple(v[i]-v[i%2] for i in range(2,len(v)))

def choose_dir(rng,d,S1):
    v=[rng.randrange(-5,6) for _ in range(d)]
    if not any(S1):return tuple(v)
    j=next(i for i,s in enumerate(S1) if s)
    a=dot(S1,v); v=[S1[j]*x for x in v]; v[j]-=a
    assert dot(S1,v)==0
    return tuple(v)

def witness(terms0,rng,trials=12):
    T=[(s,chart(v)) for s,a,v in terms0]
    d=len(T[0][1])
    S1=tuple(sum(s*v[i] for s,v in T) for i in range(d))
    seen_nonzero=False
    for _ in range(trials):
        u=choose_dir(rng,d,S1); v=choose_dir(rng,d,S1)
        R=[(s,(dot(w,u),dot(w,v))) for s,w in T]
        assert not any(moment(R,1))
        f,g=moment(R,3),moment(R,5)
        if trim(f):
            seen_nonzero=True
            if not divides(f,g):return ("obstruction",not any(S1))
    return ("no_witness_nonzero" if seen_nonzero else "no_witness_zero",not any(S1))

def actual():
    rng=Random(129121503); total=Counter()
    for k in (6,8,10):
        stats=Counter()
        for attempt in range(45000):
            h=rng.randrange(18,150); s=sample(k,h,rng)
            if s is None:continue
            z,P=s; F=minimum_fan(P,0)
            if len(F)<4:continue
            T=terms(F,z,h); full=terms(F,z,10**40)
            assert len(full)==4*len(F)-7
            outcome,zero=witness(full,rng)
            assert zero,("full S1",z,F)
            # A finite collection of random planes is a diagnostic only.
            stats["virtual_full_"+outcome]+=1
            if len(T)<len(full):
                outcome,zero=witness(T,rng)
                stats["incomplete_"+outcome+"_S1zero"+str(zero)]+=1
                if outcome!="obstruction" and stats["unresolved_examples"]<3:
                    print("unresolved",{"k":k,"h":h,"z":z,"fan":F,
                          "included":len(T),"full":len(full),"outcome":outcome,"S1zero":zero},flush=True)
                    stats["unresolved_examples"]+=1
            else:
                stats["actual_complete"]+=1
            stats["profiles"]+=1
            stats["max_fan"]=max(stats["max_fan"],len(F))
            if stats["profiles"]>=150:break
        print("actual sampled k",k,dict(stats),flush=True)
        total.update(stats)
    print("TOTAL",dict(total),flush=True)

if __name__=="__main__":
    paired_paths(); actual()
