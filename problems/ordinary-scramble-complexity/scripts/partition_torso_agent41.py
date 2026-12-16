#!/usr/bin/env python3
"""Finite diagnostics for partition-dominating torsos and 1--3 port classification.
Run next to check_heavy_port_agent41.py (no external packages).
The finite tests supplement, not replace, the mathematical proof.
"""
from itertools import combinations
from random import Random
from check_heavy_port_agent41 import adj, components, cut, cover_size, masks, exact

def states(n, edges, P):
    a=adj(n,edges); U=(1<<n)-1; pm=sum(1<<v for v in P)
    for j in range(len(P)):
        for D in masks(n,j):
            yield j,D,pm&D,tuple(sorted(C&pm for C in components(a,U^D) if C&pm))

def dominates(src, tgt):
    j,_,L,blocks=src; k,_,M,parts=tgt
    return j<=k and M&~L==0 and all(any(B&~C==0 for C in parts) for B in blocks)

def partitions(S):
    if not S:
        yield (); return
    v=S&-S
    for p in partitions(S^v):
        yield tuple(sorted(p+(v,)))
        for i in range(len(p)):
            yield tuple(sorted(p[:i]+(p[i]|v,)+p[i+1:]))

def torso(n, edges, P, r):
    st=list(states(n,edges,P)); pm=sum(1<<v for v in P); U=pm
    for j in range(len(P)):
        for D in masks(n,j):
            if D&~pm: continue
            for p in partitions(pm^D):
                found=next((x for x in st if x[2]==D and all(any(B&~C==0 for C in p) for B in x[3])),None)
                if found is not None: U|=found[1]
    a=adj(n,edges); ee={tuple(sorted((u,v))) for u,v,w in edges if U>>u&1 and U>>v&1}
    for C in components(a,((1<<n)-1)^U):
        N=0; D=C
        while D:
            v=D&-D;D^=v;N|=a[v.bit_length()-1]&U
        ee.update(combinations([v for v in range(n) if N>>v&1],2))
    vs=[v for v in range(n) if U>>v&1]; mp={v:i for i,v in enumerate(vs)}
    return len(vs),[(mp[u],mp[v],r) for u,v in sorted(ee)]

def small_rep(n,edges,P,r):
    q=len(P); assert list(P)==list(range(q)) and q<=3
    if q<=2: return q,[(u,v,r) for u,v in combinations(P,2)],'clique'
    st=list(states(n,edges,P))
    if all(any(B.bit_count()>=2 for B in bs) for j,D,L,bs in st if j==1):
        return 3,[(u,v,r) for u,v in combinations(P,2)],'triangle'
    if any(j==1 and not L and all(B.bit_count()==1 for B in bs) for j,D,L,bs in st):
        return 4,[(u,3,r) for u in P],'star'
    i=next(L.bit_length()-1 for j,D,L,bs in st if j==1 and L and len(bs)==2)
    return 3,[(i,v,r) for v in P if v!=i],'path'

def compare_states(n,e,m,f,P):
    a=list(states(n,e,P)); b=list(states(m,f,P))
    assert all(any(dominates(x,y) for x in a) for y in b),(n,e,m,f,'forward')
    assert all(any(dominates(y,x) for y in b) for x in a),(n,e,m,f,'reverse')

def pc(nA,nB,ea,eb,att,h,r):
    anchors=set(u for u,v,w in att); p=len(anchors)
    A=(1<<nA)-1; T=sum(1<<u for u in anchors)
    for S in range(1,1<<(nA+nB),2):
        if cut(ea+eb+att,S)>=r: continue
        f0=any((S>>u&1) and (S>>v&1) for u,v,w in att)
        f1=any(not(S>>u&1) and not(S>>v&1) for u,v,w in att)
        c=cut(ea,S)
        if f0 and c+sum(w for u,v,w in att if not S>>u&1)>=r: return False
        if f1 and c+sum(w for u,v,w in att if S>>u&1)>=r: return False
        if f0 and f1 and p+cover_size(ea,S,T,A)>=h: return False
    return True

def joined(nA,nB,ea,eb,at):
    return ea+[(nA+u,nA+v,w) for u,v,w in eb]+[(u,nA+v,w) for u,v,w in at]

def check_context(nA,n,ea,e,at,h,r,reps):
    a=joined(nA,n,ea,e,at); A=(1<<nA)-1
    x=exact(nA+n,a,A,h,r)
    passed=pc(nA,n,ea,[(nA+u,nA+v,w) for u,v,w in e],[(u,nA+v,w) for u,v,w in at],h,r)
    for m,f in reps:
        y=exact(nA+m,joined(nA,m,ea,f,at),A,h,r)
        assert not x or y,(nA,n,ea,e,at,h,r,m,f,'projection')
        if passed: assert x==y,(nA,n,ea,e,at,h,r,m,f,'reverse')
    return passed,x

def main():
    rng=Random(4103); shape={}; contexts=good=good_yes=0
    for t in range(240):
        q=rng.randrange(1,5);n=rng.randrange(q,min(9,q+5));P=list(range(q));r=rng.randrange(2,7)
        e=[]
        for i in range(1,n):e.append((i,rng.randrange(i),rng.choice([1,2,r,r])))
        for i,j in combinations(range(n),2):
            if rng.random()<.17:e.append((i,j,rng.choice([1,2,r])))
        m,f=torso(n,e,P,r);compare_states(n,e,m,f,P);reps=[(m,f)]
        if q<=3:
            s,g,typ=small_rep(n,e,P,r);shape[typ]=shape.get(typ,0)+1
            compare_states(n,e,s,g,P);reps.append((s,g))
        if n>7 or (m>8): continue
        nA=rng.randrange(2,6);h=rng.randrange(2,min(nA+2,7));ea=[]
        for i,j in combinations(range(nA),2):
            if rng.random()<.6:ea.append((i,j,rng.choice([0,1,2,r])))
        at=[(rng.randrange(nA),i,rng.choice([1,1,2])) for i in P]
        if rng.random()<.3: at.append((rng.randrange(nA),rng.randrange(q),1))
        passed,x=check_context(nA,n,ea,e,at,h,r,reps);contexts+=1;good+=passed;good_yes+=passed and x
    nA=6;r=h=5;ea=[(u,v,r) for u,v in combinations(range(3,6),2)]+[(i,3,2) for i in range(3)]
    e=[(i,3,r) for i in range(3)];at=[(i,i,1) for i in range(3)]
    assert not exact(nA+4,joined(nA,4,ea,e,at),63,5,5)
    assert exact(nA+3,joined(nA,3,ea,[(u,v,5) for u,v in combinations(range(3),2)],at),63,5,5)
    assert check_context(nA,4,ea,e,at,5,5,[torso(4,e,list(range(3)),5),small_rep(4,e,list(range(3)),5)[:2]])==(True,False)
    print('240 mutual-domination checks; small representatives',shape)
    print('context comparisons',contexts,'PC-qualified',good,'qualified YES',good_yes,'plus sharp star regression')

if __name__=='__main__': main()
