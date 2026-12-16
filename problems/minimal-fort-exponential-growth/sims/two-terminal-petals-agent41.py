#!/usr/bin/env python3
"""Exact local and full-graph replay for the two-terminal fort construction."""
from collections import Counter
H = [46,1749,1475,193,1250,1809,1822,1822,228,226,246]
ZERO, ONE, TWO = 226,1817,4
R1, R2 = ONE | TWO, TWO

def verify_graph(H):
    n=len(H); full=(1<<n)-1
    assert all(0<=H[v]<=full and not (H[v]>>v&1) for v in range(n))
    assert all(bool(H[u]>>v&1)==bool(H[v]>>u&1) for u in range(n) for v in range(n))
    reached=1
    while True:
        nxt=reached
        for v in range(n):
            if reached>>v&1:nxt|=H[v]
        if nxt==reached:break
        reached=nxt
    assert reached==full

def is_fort(H,S):
    return bool(S) and all((H[v]&S).bit_count()!=1 for v in range(len(H)) if not S>>v&1)

def minimal_sets(H, predicate):
    out=[]
    for S in range(1<<len(H)):
        if any(T&S==T for T in out):continue
        if predicate(S):out.append(S)
    return out

def local(H, selected_root_masks):
    counts=[sum(bool(R>>v&1) for R in selected_root_masks) for v in range(len(H))]
    return minimal_sets(H,lambda S:all((H[v]&S).bit_count()+counts[v]!=1 for v in range(len(H)) if not S>>v&1))

def contained_forts(H):
    return [S for S in range(1,1<<len(H)) if is_fort(H,S)]

def clean_sets(H, roots):
    fs=contained_forts(H)
    ms=local(H,roots)
    return ms,[S for S in ms if not any(T&S==T for T in fs)]

def build_graph(k=1, a=0, c=0):
    oldC=[0]*6
    for u,v in [(0,1),(1,2),(3,4),(4,5)]:oldC[u]|=1<<v;oldC[v]|=1<<u
    oldH=[63^(1<<v)^oldC[v] for v in range(6)]
    petals=[(H,R1,R2)]*k+[(oldH,63,0)]*a+[([2,1],1,0)]*c
    G=[0]*(3+sum(len(h) for h,_,_ in petals));r1,r2,w=0,1,2
    def edge(u,v):G[u]|=1<<v;G[v]|=1<<u
    edge(r1,w);edge(r2,w)
    offset=3
    for h,R,S in petals:
        for u in range(len(h)):
            if R>>u&1:edge(r1,offset+u)
            if S>>u&1:edge(r2,offset+u)
            for v in range(u+1,len(h)):
                if h[u]>>v&1:edge(offset+u,offset+v)
        offset+=len(h)
    return G,oldH

def main():
    verify_graph(H);assert not (ZERO&ONE or ZERO&TWO or ONE&TWO)
    assert ZERO|ONE|TWO==(1<<len(H))-1
    fs=contained_forts(H);assert len(fs)==1088
    bins=Counter();sizes=Counter();dirty={}
    for S in local(H,[R1,R2]):
        sig={( (T&R1).bit_count(),(T&R2).bit_count()) for T in fs if T&S==T}
        if not sig:tag='clean';sizes[S.bit_count()]+=1
        elif any(x!=1 and y==0 for x,y in sig):tag='forbidden'
        elif sig=={(1,0)}:tag='A'
        elif sig=={(1,1)}:tag='B'
        else:raise AssertionError((S,sig))
        bins[tag]+=1
        if tag!='clean':dirty[S]=(tag,sorted(sig))
    assert bins=={'clean':147,'forbidden':10,'A':4,'B':1}
    assert sizes=={3:10,4:137}
    print('both terminals',dict(bins),'clean sizes',dict(sizes))
    print('dirty sets',dirty)
    for R,expected in [(R1,(161,146)),(R2,(54,8))]:
        m,e=clean_sets(H,[R]);assert (len(m),len(e))==expected
        print('one terminal',R,'minimal',len(m),'clean',len(e))
    G,oldH=build_graph();verify_graph(G)
    assert tuple(map(len,clean_sets(oldH,[63])))==(13,13)
    assert tuple(map(len,clean_sets([2,1],[1])))==(1,1)
    direct=minimal_sets(G,lambda S:is_fort(G,S));states=Counter(S&7 for S in direct)
    assert states=={3:152,5:49,4:32,6:13,0:60}
    print('full 14-vertex petal minimal forts by root/witness mask',dict(states),'total',len(direct))
    C=[164,152,105,86,202,133,28,51];H4=[255^(1<<v)^C[v] for v in range(8)]
    verify_graph(H4);assert max(x.bit_count() for x in C)==4
    m,e=clean_sets(H4,[255]);assert (len(m),len(e))==(36,34)
    print('degree-four universal petal minimal',len(m),'clean',len(e))
    assert 147>146 and 34**6>13**8 and 34**11<146**8
    print('all exact certificates PASS')

if __name__=='__main__':main()
