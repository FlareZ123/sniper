#!/usr/bin/env python3
"""Independent exact guard replay for arbitrary-separator join-tree synchronization."""
from collections import deque
from random import Random

def subsets(F,I):
    return {S for S in F if S & I == S}

def coeff(F):
    c={0:-1}
    for S in sorted(F-{0}):
        c[S]=-sum(v for T,v in c.items() if T&S==T)
    return c

def closure(F):
    F=set(F)
    while True:
        G=F|{S&T for S in F for T in F}
        if G==F:return F
        F=G

def replay(V,w,c):
    A=set()
    for S,d in w:
        assert S in V and c[S] and d in (-1,1)
        D={T for T in V if T&S==S}
        if d==1:
            assert not A&D,(S,d,A,D)
            A|=D
        else:
            assert D<=A,(S,d,A,D)
            A-=D
    assert A==V,(A,V)

def solve(F,rng):
    V=F-{0};c=coeff(F);rows=sorted(V);full=(1<<len(rows))-1
    g=[(S,sum(1<<j for j,T in enumerate(rows) if S&T==S)) for S in rows if c[S]]
    rng.shuffle(g)
    prev={0:None};Q=deque([0])
    while Q:
        A=Q.popleft()
        if A==full:break
        for S,D in g:
            h=A&D
            if h and h!=D:continue
            B=A^D
            if B not in prev:prev[B]=(A,S,-1 if h else 1);Q.append(B)
    assert full in prev
    A=full;w=[]
    while A:
        A,S,d=prev[A];w.append((S,d))
    w=w[::-1];replay(V,w,c);return w

def inverse(w):return [(S,-d) for S,d in reversed(w)]
def alternating(w):return all(d==1-2*(i%2) for i,(S,d) in enumerate(w)) and len(w)%2==1

def merge(V1,w1,V2,w2,W,c):
    assert V1&V2==W
    # The common subdomain has a greatest contained element in every global T.
    for T in V1|V2:
        U=0
        for S in W:
            if S&T==S:U|=S
        assert U==0 or U in W
    a=[x for x in w1 if x[0] in W];b=[x for x in w2 if x[0] in W]
    if W:
        replay(W,a,c);replay(W,b,c)
    A=b+inverse(b)+w1;B=w2+inverse(b)+a
    replay(V1,A,c);replay(V2,B,c)
    out=[];i=j=0
    while i<len(A) or j<len(B):
        while i<len(A) and A[i][0] not in W:out.append(A[i]);i+=1
        while j<len(B) and B[j][0] not in W:out.append(B[j]);j+=1
        if i==len(A) or j==len(B):assert i==len(A) and j==len(B);break
        assert A[i]==B[j];out.append(A[i]);i+=1;j+=1
    assert [x for x in out if x[0] in V1]==A
    assert [x for x in out if x[0] in V2]==B
    replay(V1|V2,out,c)
    if W and max(W,key=int.bit_count) in W and all(S&max(W,key=int.bit_count)==S for S in W) and alternating(w1) and alternating(w2):assert alternating(out)
    return out

def lift_bottom(V,w,full,c):
    if not c[full]:
        assert alternating(w);replay(V|{full},w,c);return w
    out=[];b=0
    for S,d in w:
        need=(d==-1)
        if b!=need:out.append((full,1 if not b else -1));b^=1
        out.append((S,d));b^=1
    if not b:out.append((full,1))
    replay(V|{full},out,c);return out

def explicit(rng):
    # I={1,2,4}; I contains precisely pairs 3,6, hence its c is zero.
    I=7;A=15;B=23;full=31
    FI={0,1,2,4,3,6,I}
    FA=FI|{8,9,10,12,A};FB=FI|{16,B}
    F=FA|FB|{full};assert closure(F)==F
    c=coeff(F);assert c[I]==0 and c[full]==0
    # Yang's coatom-bag tree would need all three edges 1-2,1-8,2-8.
    assert {3,9,10}<=F
    w1=solve(FA,rng);w2=solve(FB,rng)
    w=merge(FA-{0},w1,FB-{0},w2,FI-{0},c)
    w=lift_bottom(F-{0,full},w,full,c)
    print('zero separator example',len(F),'elements, local lengths',len(w1),len(w2),'global',len(w))
    return F,w

def random_case(rng):
    # Bags are grown by attaching a local closure family along a closed subset of an older bag.
    bags=[];local=[];old=set();k=0;empty_edges=0
    for i in range(rng.randint(2,7)):
        I=0 if i==0 else rng.choice(sorted(local[rng.randrange(i)]))
        if i and not I:empty_edges+=1
        FI=subsets(old,I) if i else {0}
        new=[1<<(k+j) for j in range(rng.randint(1,3))];k+=len(new)
        if i==0 and len(new)==1:new.append(1<<k);k+=1
        U=I|sum(new)
        # Avoid oversized local state spaces; retain every old separator face.
        if U.bit_count()>7 or len(FI)>10:return None
        cand=[];T=U
        while True:
            if T&I in FI and T&~I:cand.append(T)
            if not T:break
            T=(T-1)&U
        G=closure(FI|set(new)|{U}|set(rng.sample(cand,min(len(cand),rng.randrange(7)))))
        assert subsets(G,I)==FI
        if len(G)>15:return None
        if i and any(U&V==U or U&V==V for V in bags):return None
        bags.append(U);local.append(G);old|=G
    full=(1<<k)-1
    if full in old:return None
    F=old|{full};assert closure(F)==F
    c=coeff(F);assert c[full]==-empty_edges
    V=local[0]-{0};w=solve(local[0],rng)
    for G in local[1:]:
        W=V&(G-{0});a=0
        for S in W:a|=S
        assert W==subsets(F,a)-{0}
        w=merge(V,w,G-{0},solve(G,rng),W,c);V|=G-{0}
    assert V==F-{0,full}
    return len(F),len(lift_bottom(V,w,full,c)),empty_edges

if __name__=='__main__':
    rng=Random(20261204);explicit(rng)
    cases=[]
    for _ in range(1500):
        v=random_case(rng)
        if v:cases.append(v)
    assert len(cases)>100
    print('random exact replay',len(cases),'cases; max order',max(x[0] for x in cases),'max word',max(x[1] for x in cases),'zero bottoms',sum(not x[2] for x in cases))
