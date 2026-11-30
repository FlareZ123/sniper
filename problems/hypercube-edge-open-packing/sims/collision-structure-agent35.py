#!/usr/bin/env python3
"""Finite corroboration, not a proof, of collision excess classification."""
from collections import Counter
import random

def neighbors(x,n): return [x^(1<<i) for i in range(n)]
def halves(n):return [x for x in range(1<<n) if x.bit_count()%2==0]
def cube(z,mask):
    out=set();v=mask
    while True:
        out.add(z^v)
        if v==0:return out
        v=(v-1)&mask

def classify(C,B,n):
    s=len(B)-len(C)
    if s not in (0,1):return
    U=C|B
    z=next(iter(C));M=0
    for x in U:M|=x^z
    if s==0:
        assert U==cube(z,M) and M.bit_count()>=2
        return 'cube'
    Q=cube(z,M)
    if len(Q)==len(U)+1 and U<Q:
        p=next(iter(Q-U));assert p.bit_count()%2==0 and M.bit_count()>=3
        return 'punctured'
    for z in C:
        dirs=[i for i in range(n) if z^(1<<i) in B]
        if len(dirs)<4:continue
        I={dirs[0]}|{j for j in dirs[1:] if z^(1<<dirs[0])^(1<<j) in C}
        J=set(dirs)-I
        if len(I)<2 or len(J)<2:continue
        A=sum(1<<i for i in I);D=sum(1<<i for i in J)
        if U==cube(z,A)|cube(z,D):return 'wedge'
    raise AssertionError(('unclassified',n,sorted(C),sorted(B)))

def check(S,n):
    ns={x:neighbors(x,n) for x in S};k=Counter(y for x in S for y in ns[x]);bad={y for y,v in k.items() if v>=2}
    active={x for x in S if set(ns[x])&bad}
    assert len(active)<=len(bad)
    U=active|bad;stats=Counter()
    while U:
        z=U.pop();comp={z};stack=[z]
        while stack:
            x=stack.pop()
            for y in neighbors(x,n):
                if y in U:U.remove(y);comp.add(y);stack.append(y)
        C=comp&active;B=comp&bad
        assert len(B)>=len(C)
        typ=classify(C,B,n)
        if typ:stats[typ]+=1
    return stats

def main():
    total=Counter()
    for n in range(2,6):
        A=halves(n);stats=Counter()
        for mask in range(1<<len(A)):
            S={x for i,x in enumerate(A) if mask>>i&1}
            stats.update(check(S,n))
        print(n,1<<len(A),dict(stats),flush=True);total.update(stats)
    rng=random.Random(3506)
    for n in range(6,11):
        A=halves(n);stats=Counter()
        for j in range(3000):
            S=set(rng.sample(A,rng.randrange(len(A)+1)))
            stats.update(check(S,n))
        for r in range(3,n+1):
            M=(1<<r)-1;S={x for x in cube(0,M) if x.bit_count()%2==0}-{0};stats.update(check(S,n))
        for a in range(2,n-1):
            for b in range(2,n-a+1):
                S={x for x in cube(0,(1<<a)-1)|cube(0,((1<<b)-1)<<a) if x.bit_count()%2==0};stats.update(check(S,n))
        print(n,3000,dict(stats),flush=True);total.update(stats)
    print('Totals',dict(total))

def arithmetic():
    n=9;N=1<<n
    seq=sorted(range(N),key=lambda x:(x.bit_count(),tuple(i for i in range(n) if x>>i&1)))
    W=set();bounds=[]
    for a,x in enumerate(seq[:N//2],1):
        W.update([x]+neighbors(x,n))
        if a>=4:bounds.append(len(W)-a)
    assert min(bounds)==27
    n=10;N=1<<(n-1);cols=list(range(1,8))+[0,0]
    C=[]
    for x in range(N):
        synd=0
        for i,col in enumerate(cols):
            if x>>i&1:synd^=col
        if synd==0:C.append(x)
    counts=Counter(y for x in C for y in [x]+neighbors(x,n-1))
    assert sum(k==1 for k in counts.values())==448
    print('Harper minimum boundary for 4..256 = 27; Q10 syndrome = 448')
if __name__=='__main__':
    arithmetic();main()
