#!/usr/bin/env python3
"""Exact reserve-pattern certificate for n=2t. Python 3, stdlib only."""
from itertools import combinations_with_replacement, product
from functools import lru_cache

@lru_cache(None)
def badprofile(t, profile):
    mask=(1<<t)-1; ob=1<<t
    scores=[0]*t; opts=[]; u=0
    for col in profile:
        f=[x&mask for x in col if x&ob and x&mask]
        if f:
            u+=1
            for i in range(t): scores[i]+=bool(f[0]&(1<<i))
        else: opts.append([x&mask for x in col if x&mask])
    if u*t<len(profile) or max(scores)>u: return False
    opts.sort(key=len)
    def rec(k):
        if k==len(opts): return True
        if sum(u-v for v in scores)<len(opts)-k: return False
        for m in opts[k]:
            if any(scores[i]>=u for i in range(t) if m&(1<<i)): continue
            for i in range(t): scores[i]+=bool(m&(1<<i))
            ok=rec(k+1)
            for i in range(t): scores[i]-=bool(m&(1<<i))
            if ok: return True
        return False
    return rec(0)

def bad(words):
    t=len(words)-1; cols=[]
    for c in zip(*words):
        d={}
        for i,v in enumerate(c): d[v]=d.get(v,0)|(1<<i)
        cols.append(tuple(sorted(d.values())))
    return badprofile(t,tuple(sorted(cols)))

def literal_witness(words):
    """Independent literal verification of each found equality-profile failure."""
    t=len(words)-1; x=words[-1]; opts=[]
    for j in range(len(x)):
        labels=sorted({w[j] for w in words[:-1]})
        opts.append([x[j]] if x[j] in labels else labels)
    for z in product(*opts):
        s=[sum(a==b for a,b in zip(w,z)) for w in words]
        if max(s[:-1])<=s[-1]: return z
    raise AssertionError(('profile false positive',words))

def witness(kernels,t):
    for tt in range(2,t+1):
        for types in combinations_with_replacement(range(len(kernels)),tt+1):
            ws=[tuple(v if v>=0 else 100+i for v in kernels[j])
                for i,j in enumerate(types)]
            for j in range(tt+1):
                if j and types[j]==types[j-1]: continue
                words=[ws[i] for i in range(tt+1) if i!=j]+[ws[j]]
                if bad(words):
                    assert len(set(words))==len(words)
                    z=literal_witness(words)
                    assert all(z[i] in {w[i] for w in words[:-1]} for i in range(len(z)))
                    return True
    return False

def k(n, support, labels=None):
    d=dict(zip(support, labels if labels is not None else [0]*len(support)))
    return tuple(d.get(i,-1) for i in range(n))

def main():
    n=8; t=4
    F=[k(n,[0,1,2])]+[k(n,[0,3,i]) for i in range(4,n)]
    count=0
    for z in [0,2,3]:
        for labels in product(range(2),repeat=3):
            K=k(n,[1,4,z],labels)
            assert witness(F+[K],t), ('type I',z,labels)
            count+=1
    assert count==24
    print('Type I:',count,'excluded',flush=True)
    for t in (4,5):
        n=2*t
        F=[k(n,[0,1,i]) for i in range(5,n)]+[k(n,[0,3,4])]
        count=0
        for wi,wj in [(0,0),(0,1),(1,1)]:
            for a,c,d in product(range(2),repeat=3):
                for b,e in product(range(3),repeat=2):
                    A=k(n,[3,2,wi],[a,0,b])
                    B=k(n,[4,2,wj],[c,d,e])
                    assert witness(F+[A,B],t), ('type II',t,wi,wj,a,b,c,d,e)
                    count+=1
        assert count==216
        print('Type II t='+str(t)+':',count,'excluded',flush=True)
    print('PASS: 456 patterns, each with a literal bad-descendant witness')

if __name__=='__main__': main()
