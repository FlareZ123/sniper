#!/usr/bin/env python3
"""Certify universal tail capacities from the 67 rank-five signature cores.
Input: prepare_moment_rank5_agent45.py output or rank/term/cycle extended format.
"""
import collections, itertools, math, sys

def load(path):
    with open(path) as f:
        hdr=list(map(int,f.readline().split())); extended=len(hdr)==2
        n=hdr[-1]; assert n==67 and (not extended or hdr[0]==5)
        for i in range(n):
            c,p,a,*rest=map(int,f.readline().split()); assert c==i
            S=tuple(map(int,f.readline().split())); assert len(S)==p and len(set(S))==p
            for _ in range(a+(rest[0]+1 if extended else 0)):f.readline()
            yield S

def activities(S,v):
    p=len(S); order=[v]+[i for i in range(p) if i!=v]; pos={i:j for j,i in enumerate(order)}
    cnt=collections.Counter()
    for other in itertools.combinations([i for i in range(p) if i!=v],4):
        B=(v,)+other; X={0:0}
        for j,i in enumerate(B):
            if S[i] in X:break
            X.update({a^S[i]:b|(1<<j) for a,b in list(X.items())})
        if len(X)!=32:continue
        I=[True]*5; E=0
        for i in range(p):
            if i in B:continue
            mask=X[S[i]]; assert mask
            if all(pos[i]<pos[B[j]] for j in range(5) if mask>>j&1):E+=1
            for j in range(5):
                if mask>>j&1 and pos[i]<pos[B[j]]:I[j]=False
        assert I[0]
        cnt[E+sum(I)-1]+=1
    return cnt

def cap_from(cnt,k):return sum(c*math.comb(k-a+3,3) for a,c in cnt.items() if a<=k)

if __name__=='__main__':
    R=list(load(sys.argv[1])); assert collections.Counter(map(len,R))=={5:1,6:4,7:8,8:13,9:15,10:15,11:7,12:4}
    target=dict(enumerate([12,53,70,30,3])); actual=[0]*51; count=0; max_basis=0
    for S in R:
        for v in range(len(S)):
            cnt=activities(S,v);count+=1; max_basis=max(max_basis,sum(cnt.values()))
            for k in range(51):actual[k]=max(actual[k],cap_from(cnt,k))
    assert actual==[cap_from(target,k) for k in range(51)]
    print('PASS',len(R),'cores;',count,'selected classes; max basis',max_basis,'; capacities',actual)
