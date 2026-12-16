#!/usr/bin/env python3
"""Solver-free exact replay of small exceptional bipartite profiles."""
from functools import lru_cache, reduce
from math import gcd
from collections import Counter

WEIGHTS = {
 (3,2):(2,-3),
 (5,6,2):(2,0,-5),
 (5,7,2):(12,-10,5),
 (5,7,3):(3,0,-5),
 (5,8,4):(4,0,-5),
 (6,11,7,2):(24,-20,18,-25),
 (7,12,8,2):(2,0,0,-7),
 (7,13,9,2):(2,0,0,-7),
 (7,14,9,2):(24,-12,-2,9),
 (7,14,10,2):(2,0,0,-7),
 (7,14,11,3):(3,0,0,-7),
 (7,15,10,2):(3,-1,-1,2),
 (7,15,11,2):(4,-2,0,1),
 (7,15,12,3):(3,0,0,-7),
 (7,15,13,4):(4,0,0,-7),
 (7,16,13,2):(4,0,-2,-1),
 (7,16,13,3):(8,-1,-4,4),
 (7,16,14,4):(8,4,-14,19),
 (7,16,15,5):(5,0,0,-7),
 (7,16,16,7,1):(1,-1,3,-8,17),
 (7,16,16,9,2):(12,-10,9,0,-34),
 (7,17,16,4):(16,-4,-4,5),
 (7,17,17,6):(6,0,0,-7),
 (7,18,20,8):(8,0,0,-7),
}

def check_small():
    seen=set();counts=Counter();profiles=set();weights_checked=0
    for n in range(2,8):
        for a in range(n//2+1):
            edges=[(i,j) for i in range(a) for j in range(a,n)]
            for mask in range(1<<len(edges)):
                adj=[0]*n
                for k,(i,j) in enumerate(edges):
                    if mask>>k&1:adj[i]|=1<<j;adj[j]|=1<<i
                rem=(1<<n)-1;sides=[]
                while rem:
                    c=rem&-rem;front=c
                    while front:
                        nxt=0
                        for i in range(n):
                            if front>>i&1:nxt|=adj[i]
                        front=nxt&~c;c|=front
                    rem^=c
                    u=(c&((1<<a)-1)).bit_count();v=c.bit_count()-u
                    sides.append((max(u,v),min(u,v)))
                if len(sides)<2 or sum(u!=v for u,v in sides)!=1:continue
                @lru_cache(None)
                def I(s):
                    if not s:return (1,)
                    bit=s&-s;v=bit.bit_length()-1
                    p=I(s^bit);q=(0,)+I((s^bit)&~adj[v])
                    return tuple((p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0) for i in range(max(len(p),len(q))))
                e=I((1<<n)-1)[1:];d=len(e);w=WEIGHTS[e]
                assert reduce(gcd,e)==1
                seen.add(e);counts[n]+=1
                P={I(s)[1:]+(0,)*(d+1-len(I(s))) for s in range(1<<n)}
                profiles.add((e,frozenset(P)))
                for p in P:
                    L=sum(x*y for x,y in zip(p,w))
                    assert L==0 if p in ((0,)*d,e) else L>0,(n,sides,e,w,p,L)
                    weights_checked+=1
    assert seen==set(WEIGHTS)
    assert counts=={3:2,5:27,6:8,7:1388}
    assert len(profiles)==27
    print('small cases:',sum(counts.values()),'labelled matrices,',len(profiles),'profile supports,',len(seen),'full vectors,',weights_checked,'exact weights')

def check_arithmetic():
    count=0
    for a in range(2,51):
        for b in range(1,a):
            for s in range(1,51):
                if a+b+2*s<=7:continue
                A=a+s;B=b+s
                if a>=4:
                    x=0;y=next(y for y in range(1,a) if y not in (b,a-b))
                elif a==3:
                    assert s>=2
                    x=1;y=0 if b==1 else 1
                else:
                    assert (a,b)==(2,1) and s>=3
                    x=2;y=0
                assert 0<=x<s and 0<=y<a
                blocks=(b+x,s+y,A-x-y)
                assert sum(blocks)==A+B and min(blocks)>0
                assert not any(z in (A,B) for z in blocks)
                count+=1
    families=0
    for p in range(3,102,2):
        if any(p%d==0 for d in range(2,p)):continue
        k=(p-1)//2
        for t in range(1,21):
            if t%p==0:continue
            a=t*k*(k+1)
            Ck=2*k*(a//k);Cl=2*(k+1)*(a//(k+1))
            Dk=k*(2*a//k);Dl=(k+1)*(2*a//(k+1))
            assert Ck==Cl==Dk==Dl==2*a
            assert gcd(4*a,p)==1
            families+=1
    print('arithmetic:',count,'three-block constructions;',families,'p-packing families')

if __name__=='__main__':
    check_small();check_arithmetic()
