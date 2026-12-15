#!/usr/bin/env python3
"""Exact finite replays of the terminal-overload optimum; no dependencies."""
from collections import Counter
from itertools import combinations
from math import comb

BASE = [(i,j) for i,js in ((0,(0,1,7,13,14)),(3,(0,2,4,6)),
                           (8,(0,2,4,6)),(11,(0,1,2))) for j in js]
H = Counter(i+j for i,j in BASE)
assert H[0] == H[1] == 1 and max(H.values()) == 2

def params(r,K,c):
    n=sum(c.values()); U=sum(x for k,x in c.items() if k<K)
    E=n-comb(K,r)
    L=sum(2**(r-j)*comb(K,j) for j in range(r))
    Q=comb(K-1,r)-U
    B=2*n-sum((2**(r-j+1)-1)*comb(K,j) for j in range(r+1))
    J=min(2**(r-j+1)+2**(j+1)-2 for j in range(r+1))
    s=r//2
    assert J==2**(r-s+1)+2**(s+1)-2
    return n,E,L,Q,B,J

def typed_profile(r,M):
    K=16*M+r-2
    c=Counter()
    for i,j in BASE:
        for t in range(M):
            a=comb(t+r-2,r-2)
            for d in range(M):
                c[r+M*(i+j)+d+t]+=a
    for t in range(M,K-r+1):
        c[K]+=(K-r-t+1)*comb(t+r-2,r-2)
    return K,c

def check_profile(r,M):
    K,c=typed_profile(r,M)
    n,E,L,Q,B,J=params(r,K,c)
    assert E==(r-1)*comb(M+r-2,r)+comb(M+r-2,r-1)
    assert sum(c.values())==comb(K,r)+E
    assert all(c[k]<=comb(k-1,r-1) for k in range(r,K))
    assert Q>=comb(K-1,r)-16*M*comb(M+r-2,r-1)
    if E>=L and Q>=2*E:
        for s in range(r):
            rest=E-L+2**(r-s)
            assert 0<=rest<=E
            # At K choose all low ranks except one rank-s root.
            short=sum(comb(K,j) for j in range(r+1))-1+2*rest
            assert short==B+2**(r-s+1)-1
            assert short+2**(s+1)-1>=B+J
        return 1
    return 0

def words(k,r,end=False):
    if end:
        for pos in combinations(range(k-1),r-1):
            v=['a']*k
            for i in pos: v[i]='b'
            v[-1]='b'
            yield ''.join(v)
    else:
        for pos in combinations(range(k),r):
            v=['a']*k
            for i in pos: v[i]='b'
            yield ''.join(v)

def construct(r,K,c,mode):
    n,E,L,Q,B,J=params(r,K,c)
    assert E>=L and Q>=2*E
    early=[]
    for k in range(r,K):
        early.extend(w for _,w in zip(range(c[k]),words(k,r,True)))
    eset=set(early)
    def free(w):
        return all(w[:k] not in eset for k in range(r,K))
    s=None if mode=='short' else (0 if mode=='axis' else r//2)
    low=[]
    for j in range(r+1):
        low.extend(w for w in words(K,j) if free(w))
    reserve=None
    if s is not None:
        reserve=next(w for w in low if w.count('b')==s)
        low.remove(reserve)
    rest=E-L+(0 if s is None else 2**(r-s))
    high=[]
    for w in words(K,r+1,True):
        if free(w):
            high.append(w)
            if len(high)==2*rest: break
    if rest==0: high=[]
    assert len(high)==2*rest
    out=early+low+high
    target=Counter({k:x*2**(k-r) for k,x in c.items() if x})
    if s is not None:
        gap=max(1,2**(s+1)-2)
        N=K+gap
        out.append(reserve+'a'*gap)
        for t in range(2**(s+1)-2):
            out.append(reserve+'a'*t+'b'+'a'*(gap-t-1))
        target[N]=2**N
    want=B if mode=='short' else B+(2**(r+1) if mode=='axis' else J)
    assert len(out)==want
    assert max(w.count('b') for w in out)<=r+1
    if mode=='axis': assert 'a'*(K+1) in out
    ordered=sorted(out)
    assert not any(y.startswith(x) for x,y in zip(ordered,ordered[1:]))
    actual=Counter()
    for w in out: actual[len(w)]+=2**w.count('a')
    assert actual==target
    return want

def main():
    grid=0
    for r in range(1,11):
        for h in range(r+1):
            g=2**(r-h+1)-1; t=2**h
            for f in range(1,2*t+3):
                assert g*f+max(t,2*t-f)>=g+2*t-1
                grid+=1
    checked=applicable=0
    for r in range(2,9):
        for M in list(range(1,21))+[32,64,100]:
            applicable+=check_profile(r,M);checked+=1
    for M in [64,65,100,256]:
        K,c=typed_profile(2,M)
        n,E,L,Q,B,J=params(2,K,c)
        assert E>L and Q>=2*E
        assert B==n+E-3*K-7 and B+J==n+E-3*K-1
        if M==64:
            assert (n,E,K,B,B+J,B+8)==(525856,2080,1024,524857,524863,524865)
            print('M=64: n=%d short_opt=%d joint_opt=%d literal_axis_opt=%d'%(n,B,B+J,B+8))
    # Synthetic profiles test the construction itself, independently of UD.
    explicit=0
    for r,K in [(1,13),(2,18),(3,28),(4,40)]:
        for offset in [0,1]:
            c=Counter({k:1 for k in range(r+offset,min(K,r+offset+3))})
            L=sum(2**(r-j)*comb(K,j) for j in range(r))
            E=L+1+offset
            c[K]=comb(K,r)+E-sum(c.values())
            n,E,L,Q,B,J=params(r,K,c)
            assert E>L and Q>=2*E
            for mode in ['short','joint','axis']:
                construct(r,K,c,mode); explicit+=1
    print('PASS: %d penalty inequalities, %d general typed profiles (%d applicable), %d explicit optimal prefix realizations'%(grid,checked,applicable,explicit))

if __name__=='__main__':
    main()
