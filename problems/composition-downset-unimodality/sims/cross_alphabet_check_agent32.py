#!/usr/bin/env python3
"""Exact small run-multiset census for fixed-maximum cross-alphabet equivalence."""
from itertools import combinations_with_replacement
from collections import defaultdict
from math import gcd


def mul(A,B):
    out=[0]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        if a:
            for j,b in enumerate(B):
                out[i+j]+=a*b
    return tuple(out)


def add(A,B):
    out=[0]*max(len(A),len(B))
    for i,a in enumerate(A):out[i]+=a
    for i,b in enumerate(B):out[i]+=b
    return tuple(out)


def defects(m,r,a_max):
    A=(0,)+(1,)*r; C=(0,)*(r+1)+(1,)*(m-r)
    P=H=(1,); out=[]
    for _ in range(a_max+1):
        P=mul(P,A)
        out.append(add(P,mul(C,H)))
        H=add(H,P)
    return out


def key(m,r,profile):
    """Theorem normal form, includes same-alphabet classifications."""
    if r==1:
        Z=profile.count(0)+2*profile.count(m)
        return ('flat',tuple(a for a in profile if a not in (0,m)),Z)
    if all(a<=1 for a in profile):
        return ('flat',(r,)*profile.count(1),profile.count(0))
    if r==m-1 and all(a<=2 for a in profile):
        return ('flat',(m-2,)*profile.count(2)+(m-1,)*profile.count(1),profile.count(0)+profile.count(2))
    return ('nonflat',r,profile)


def greedy_rank(host):
    F=[(1,)]
    for i in range(len(host)-1,-1,-1):
        out=[0]*(1+sum(host[i:]));out[0]=1
        for a in range(1,max(host[i:])+1):
            j=next(j for j in range(i,len(host)) if host[j]>=a)
            for h,c in enumerate(F[len(host)-1-j]):out[a+h]+=c
        F.append(tuple(out))
    return F[-1]


def run(mmax=12,Kmax=5,Amax=8,weight_max=90):
    total=greedy=classes=crossclasses=0
    for m in range(2,mmax+1):
        forward={};reverse={};alphabets=defaultdict(set)
        for r in range(1,m):
            B=defects(m,r,Amax)
            for K in range(1,Kmax+1):
                for p in combinations_with_replacement(range(Amax+1),K):
                    # at least one maximum, with constant hosts permitted
                    if r*sum(p)+m*(K-1)>weight_max:continue
                    if K==1:continue
                    val=(1,)
                    for a in p:val=mul(val,B[a])
                    invariant=key(m,r,p)
                    if invariant in forward:assert forward[invariant]==val,(m,r,p,'sufficiency')
                    else:forward[invariant]=val
                    if val in reverse:assert reverse[val]==invariant,(m,r,p,reverse[val],invariant)
                    else:reverse[val]=invariant
                    alphabets[val].add(r)
                    total+=1
                    if sum(p)+K-1<=7:
                        host=tuple(x for i,a in enumerate(p) for x in ((r,)*a+((m,) if i<K-1 else ())))
                        F=greedy_rank(host);D=(1,)+(-1,)*m
                        B_from_F=tuple(1-v if i==0 else -v for i,v in enumerate(mul(D,F)))
                        assert B_from_F==val,(m,r,p)
                        greedy+=1
        classes+=len(reverse);crossclasses+=sum(len(s)>1 for s in alphabets.values())
        print('m',m,'classes',len(reverse),'cross classes',sum(len(s)>1 for s in alphabets.values()),flush=True)
    print('PASS profiles',total,'classes',classes,'cross-classes',crossclasses,'greedy',greedy)

if __name__=='__main__':run()
