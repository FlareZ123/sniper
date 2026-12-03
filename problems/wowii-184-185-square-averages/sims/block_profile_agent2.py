#!/usr/bin/env python3
"""Independent small radius-two block-graph replay and all-order arithmetic envelope."""
from functools import lru_cache
from itertools import combinations
from fractions import Fraction

@lru_cache(None)
def partitions(n, least=1):
    if n == 0:
        return ((),)
    return tuple((i,)+p for i in range(least, n+1) for p in partitions(n-i,i))

def weighted_multisets(objects, n, start=0):
    if n == 0:
        yield ()
        return
    for i in range(start,len(objects)):
        w,obj=objects[i]
        if w>n:
            break
        for tail in weighted_multisets(objects,n-w,i):
            yield (obj,)+tail

def construct(branches):
    adj=[0]; blocks=[]; cut=set()
    def new():
        adj.append(0); return len(adj)-1
    def clique(vs):
        blocks.append(tuple(vs))
        for i,j in combinations(vs,2):
            adj[i]|=1<<j; adj[j]|=1<<i
    for branch in branches:
        anchors=[new() for _ in branch]
        clique([0]+anchors)
        for v,leafsizes in zip(anchors,branch):
            if leafsizes: cut.add(v)
            for k in leafsizes:
                clique([v]+[new() for _ in range(k)])
    if len(branches)>1:cut.add(0)
    return adj,blocks,cut

def connected(adj,S):
    if not S:return False
    seen=S&-S; todo=seen
    while todo:
        bit=todo&-todo;todo^=bit; i=bit.bit_length()-1
        nxt=adj[i]&S&~seen;seen|=nxt;todo|=nxt
    return seen==S

def exact(adj):
    n=len(adj); full=(1<<n)-1
    gamma=n; b=0
    for S in range(1,1<<n):
        k=S.bit_count()
        if k<gamma and connected(adj,S):
            covered=S
            for i in range(n):
                if S>>i&1:covered|=adj[i]
            if covered==full:gamma=k
        if k>b:
            un=S; good=True
            while un and good:
                root=un&-un; c=[root,0];front=root; parity=0
                while front:
                    nxt=0
                    f=front
                    while f:
                        bit=f&-f;f^=bit;i=bit.bit_length()-1
                        nxt|=adj[i]&S
                    if nxt&c[parity]:good=False;break
                    nxt&=~(c[0]|c[1]);parity^=1;c[parity]|=nxt;front=nxt
                un&=~(c[0]|c[1])
            if good:b=k
    far=[]
    for i in range(n):
        sq=(1<<i)|adj[i]
        for j in range(n):
            if adj[i]>>j&1:sq|=adj[j]
        far.append(full^sq)
    return gamma,b,sum(x.bit_count() for x in far)//2,sum(bool(x) for x in far),far

def predicted(branches):
    delta=int(len(branches)>1)
    C=sum(bool(x) for B in branches for x in B)
    L0=sum(len(x)+sum(k>=2 for k in x) for B in branches for x in B)
    P=[sum(not any(k>=2 for k in x) for x in B) for B in branches]
    gamma=max(1,C+delta)
    b=L0+max(sum(min(2,p) for p in P),1+sum(min(1,p) for p in P))
    return gamma,b

def classify_h2(branches):
    # Return structural alternatives: coronal core, paired deep arms, or one deep arm.
    if len(branches)==1:
        B=branches[0]
        if all(x in ((),(1,)) for x in B):return 'corona'
        assert len(B)==1 and len(B[0])==1 and B[0][0]>=2
        return 'diameter2'
    assert len(branches)==2
    if all(len(B)==1 and len(B[0])==1 and B[0][0]>=2 for B in branches):return 'two-deep'
    for i in range(2):
        X,Y=branches[i],branches[1-i]
        if len(X)==1 and len(X[0])<=1 and all(y in ((),(1,)) for y in Y):
            return (sum(X[0]),sum(y==(1,) for y in Y),sum(y==() for y in Y))
    raise AssertionError(branches)

def main():
    anchors=sorted((1+w,p) for w in range(10) for p in partitions(w))
    branch_types=sorted((w,B) for w in range(1,10) for B in weighted_multisets(anchors,w))
    counts={}; h2counts={}; perclass={}
    for n in range(2,11):
        cnt=h2=0
        for branches in weighted_multisets(branch_types,n-1):
            adj,blocks,cut=construct(branches)
            g,b,e,M,far=exact(adj);assert len(adj)==n
            assert (g,b)==predicted(branches),(branches,g,b,predicted(branches))
            assert g==max(1,len(cut));cnt+=1
            if b-g==2:
                h2+=1;typ=classify_h2(branches)
                key='one-arm' if isinstance(typ,tuple) else typ;perclass[key]=perclass.get(key,0)+1
                if isinstance(typ,tuple):
                    a,s,u=typ;assert n==a+2*s+u+2
                    assert e==a*(2*s+u)+s*(s+1)//2,(branches,typ,e)
                    if a>=1 and s>=2:assert M==n-1
            if M:assert 4*e<=M*(n-1) or b-g>=3
            if n>2:assert b>=g+1
        counts[n]=cnt;h2counts[n]=h2
    print('rooted block graphs:',counts,'total',sum(counts.values()))
    print('h=2:',h2counts,'classes:',perclass)
    first=[None,None]
    for n in range(7,501):
        q=n-2
        # All t, optimal s=floor(t/2), compared to every even candidate.
        mx=max((q-t)*t+(t//2)*(t//2+1)//2 for t in range(4,q))
        candidates=[((4*q+1)*s-7*s*s)//2 for s in range(2,(q-1)//2+1)]
        assert mx==max(candidates)
        assert 56*mx <= (4*n-7)**2
        for k,den in enumerate(((n-1)**2,n*(n-1))):
            if 4*mx>den and first[k] is None:first[k]=n
            if 4*mx>den:assert Fraction(4*mx,den)-1 < Fraction(1,7)
        if n in (13,14,15,19,20,21,22):print('n, max e, strict #184, #185:',n,mx,4*mx>(n-1)**2,4*mx>n*(n-1))
    assert first==[15,22]
    print('first positive:',first,'PASS')
if __name__=='__main__':main()
