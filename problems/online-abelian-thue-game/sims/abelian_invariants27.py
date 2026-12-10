#!/usr/bin/env python3
"""Independent exact marked-union verifier for bounded online abelian squares.
No discovery automaton, SAT, or hashes of words.  Equality patterns are
literal tuples, and all injections of the actually used labels are enumerated.
"""
from itertools import permutations, product
from functools import lru_cache
from collections import Counter
import argparse

def canon(w):
    m={};return tuple(m.setdefault(a,len(m)) for a in w)
def sqs(A,p):
    return {canon(t+u) for h in range(1,p+1) for t in product(A,repeat=h)
            if canon(t)==t for u in set(permutations(t))}
def minimize(P):
    kept=[]
    for w in sorted(set(P),key=lambda w:(len(w),w)):
        if not any(canon(w[i:i+len(p)])==p for p in kept for i in range(len(w)-len(p)+1)):
            kept.append(w)
    return tuple(kept)
def verify(q,p,extra):
    A=tuple(range(q));E=[tuple(map(int,w)) for w in extra];P=minimize(sqs(A,p)|{canon(w) for w in E}|{canon(w[::-1]) for w in E})
    @lru_cache(maxsize=300_000)
    def good(w):
        # Every forbidden factor is a contiguous occurrence, up to renaming.
        for i in range(len(w)):
            m={};sig=[]
            for x in w[i:i+L]:
                sig.append(m.setdefault(x,len(m)))
                if tuple(sig) in pset:return False
        return True
    pset=set(P);L=max(map(len,P));assert good(()) and all(good((a,)) for a in A)
    cov=0
    for h in range(1,p+1):
        for t in product(A,repeat=h):
            for u in set(permutations(t)):
                assert not good(canon(t+u)),(t,u)
                cov+=1
    near={(canon(w[:i]+w[i+1:]),i) for w in P for i in range(len(w)) if good(canon(w[:i]+w[i+1:]))}
    images={}
    for b,j in near:
        images[b]=tuple(tuple(pm[x] for x in b) for pm in permutations(A,max(b)+1))
    contexts=set();adm=set();raw=0;bad=[]
    for a,i in sorted(near):
        for b,j in sorted(near):
            if i<j or len(a)-i>len(b)-j:continue
            overlap=len(a)-i+j
            for b2 in images[b]:
                if a[i-j:]!=b2[:overlap]:continue
                raw+=1;w=canon(a+b2[overlap:]);key=(w,i)
                if key in contexts:continue
                contexts.add(key)
                if not good(w):continue
                adm.add(key)
                if not any(good(canon(w[:i]+(x,)+w[i:])) for x in A):bad.append(key)
    print('q',q,'p',p,'patterns',len(P),'maxlen',L,'coverage',cov,'near',len(near),'compatible',raw,'canonical unions',len(contexts),'admissible',len(adm),'dead',len(bad),flush=True)
    print('patterns:',','.join(''.join(map(str,w)) for w in P),flush=True)
    assert not bad,bad[:10]
    return P
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('q',type=int);a.add_argument('p',type=int);a.add_argument('--extra',nargs='*',default=[]);x=a.parse_args();verify(x.q,x.p,x.extra)
