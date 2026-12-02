"""Exact certificate regression for the virtual-clique separator argument.
Small graphs only. NetworkX 3.6.1. No probabilistic inference in the proof.
"""
from functools import lru_cache
from collections import Counter
from itertools import combinations
import random
import networkx as nx


def optimum(g, targets):
    X=tuple(sorted(targets,key=repr)); n=len(X); full=(1<<n)-1
    vs=tuple(g); masks=[]
    for v in vs:
        m=sum(1<<j for j,x in enumerate(X) if x==v or g.has_edge(v,x))
        masks.append(m)
    opts=[[(v,m) for v,m in zip(vs,masks) if m>>j&1] for j in range(n)]
    conf=[0]*n
    for j in range(n):
        for v,m in opts[j]:conf[j]|=m
    @lru_cache(None)
    def cover(m):
        if not m:return frozenset()
        j=(m&-m).bit_length()-1
        return min((cover(m&~c)|{v} for v,c in opts[j]),key=len)
    @lru_cache(None)
    def pack(m):
        if not m:return frozenset()
        j=(m&-m).bit_length()-1
        return max(pack(m&~(1<<j)),pack(m&~conf[j])|{X[j]},key=len)
    return cover(full),pack(full)


def cover(g,X):return optimum(g,X)[0]
def pack(g,X):return optimum(g,X)[1]
def rho(g,X):return len(pack(g,X))
def covered(g,D):return set(D)|{x for v in D for x in g[v]}
def ball2(g,s):return set(nx.single_source_shortest_path_length(g,s,cutoff=2))
def complete(h,S):
    j=h.copy();j.add_edges_from(combinations(S,2));return j


def proof_certificate(H1,H2,S,T1,T2,B):
    S=set(S);B=set(B);T1=set(T1);T2=set(T2);T=[T1,T2];H=[H1,H2]
    assert T1 and T2 and not T1&T2 and B<=S
    g=nx.compose(H1,H2);X=T1|T2|B;r=rho(g,X)
    F=[{x for x in t if not S.intersection(h[x])} for h,t in zip(H,T)]
    q=[rho(h,f) for h,f in zip(H,F)];Q=sum(q)
    def small(h,Y,p=None):
        D,P=optimum(h,Y)
        if p is not None:assert len(P)==p,(Y,P,p)
        assert len(D)<=4*len(P)-(bool(Y)),(h.edges,Y,D,P)
        return set(D)
    def result(tag,D):
        assert X<=covered(g,D),(tag,X-covered(g,D),g.edges,D)
        assert len(D)<=4*r-1,(tag,len(D),r,g.edges,D)
        return tag
    if r>=Q+1:
        return result('slack',S|small(H1,F[0],q[0])|small(H2,F[1],q[1]))
    p=[rho(h,t) for h,t in zip(H,T)]
    assert r==Q and p==q and all(p)
    strict=[small(h,t,v) for h,t,v in zip(H,T,p)]
    GB=cover(g,B); b=len(GB)
    if b<=1:return result('one-center',strict[0]|strict[1]|GB)
    A=[{s for s in B if rho(h,t|{s})==v} for h,t,v in zip(H,T,p)]
    C=[{s for s in B if rho(h,f-ball2(h,s))<v} for h,f,v in zip(H,F,p)]
    assert all(a<=c for a,c in zip(A,C))
    assert B-(A[0]|A[1])<=C[0]&C[1]
    Hp=[complete(h,S) for h in H]
    def aug(i,Z):
        assert Z<=C[i] and Z
        return small(Hp[i],T[i]|Z,p[i])
    def assign(i,Z):return small(H[i],T[i]|Z,p[i])
    def finish(tag,D):
        return result(tag,D|cover(g,B-covered(g,D)))
    if b==2:
        crit={s for s in B if len(cover(g,B-{s}))<=1};assert crit
        for i in range(2):
            if crit&A[i]:
                s=next(iter(crit&A[i]));return finish('critical-assignment',assign(i,{s})|strict[1-i])
        assert crit<=C[0]&C[1]
        D=[aug(i,crit) for i in range(2)];U=D[0]|D[1];real=B&covered(g,U)
        if real&crit:return finish('critical-real',U)
        assert all(d&S for d in D)
        if D[0]&D[1]&S:return finish('critical-duplicate',U)
        assert len(real)>=2
        return finish('critical-two',U)
    assert b==3 and B==S and len(S)==3
    for s in A[0]:
        for t in A[1]-{s}:return finish('distinct-assignment',assign(0,{s})|assign(1,{t}))
    for i in range(2):
        for Z in combinations(B,2):
            if rho(H[i],T[i]|set(Z))==p[i]:return finish('pair-assignment',assign(i,set(Z))|strict[1-i])
    if A[1] and not A[0]:
        H.reverse();T.reverse();p.reverse();F.reverse();A.reverse();C.reverse();Hp.reverse();strict.reverse()
    assert C[0]==B
    if len(A[0])>=2 and C[1]:
        d=aug(1,C[1]);real=B&covered(g,d);assert real
        s=next(iter(A[0]-{next(iter(real))}));return finish('assignment-plus-aug',d|assign(0,{s}))
    if C[1]:
        assert len(C[1])>=2
        D=[aug(0,B),aug(1,C[1])];U=D[0]|D[1];real=B&covered(g,U)
        if len(real)>=2:return finish('double-aug-two',U)
        assert len(real)==1 and D[0]&D[1]&S
        return finish('double-aug-duplicate',U)
    assert A[0]==B and not A[1]
    for s,t in combinations(B,2):
        assert rho(H[0],T[0]|{s,t})==p[0]+1
        assert rho(H[1],F[1]-ball2(H[1],s)-ball2(H[1],t))<p[1]
    s,t,u=sorted(S,key=repr);w=('contracted',s,t)
    h=nx.contracted_nodes(Hp[1],s,t,self_loops=False);h=nx.relabel_nodes(h,{s:w})
    d=small(h,T[1]|{w},p[1]);D=d-{w}
    if w in d:
        D|={s,t};return finish('contract-selected',D|assign(0,{u}))
    real=B&covered(g,D);assert real
    a=next(iter(B-real)) if real!=B else s
    return finish('contract-not-selected',D|assign(0,{a}))


def last_pattern():
    S={0,1,2};H1=nx.Graph();H2=nx.Graph();H1.add_nodes_from(S);H2.add_nodes_from(S)
    T1={'z'}|{('x',s) for s in S};T2={('pair',s,t) for s,t in combinations(sorted(S),2)}
    for s in S:
        x=('x',s);b=('b',s);c=('c',s)
        H1.add_edges_from([('a',x),(x,b),(b,s),(s,c),(c,'z')])
        v=('v',s);H2.add_edge(s,v)
        for x in T2:
            if s in x[1:]:H2.add_edge(v,x)
    assert nx.check_planarity(complete(H1,S))[0] and nx.check_planarity(complete(H2,S))[0]
    assert rho(nx.compose(H1,H2),T1|T2|S)==3
    tag=proof_certificate(H1,H2,S,T1,T2,S);assert tag.startswith('contract-'),tag
    return tag


def random_glues(seed=3114502,trials=24000):
    rng=random.Random(seed);stats=Counter();accepted=0
    for _ in range(trials):
        nS=rng.choice([1,2,3,3,3]);S=set(range(nS));B={s for s in S if rng.random()<.78}
        H=[];T=[]
        for i in range(2):
            m=rng.randrange(1,7);W=[(i,j) for j in range(m)];g=nx.Graph();g.add_nodes_from(sorted(S)+W)
            den=rng.uniform(.10,.60)
            for x,y in combinations(list(g),2):
                if rng.random()<den:g.add_edge(x,y)
            if not nx.check_planarity(complete(g,S))[0]:break
            H.append(g);t={x for x in W if rng.random()<.8};T.append(t or {W[0]})
        if len(H)!=2:continue
        stats[proof_certificate(*H,S,*T,B)]+=1;accepted+=1
    print('random',accepted,sorted(stats.items()),flush=True)


def signatures(seed=3114503,trials=10000):
    rng=random.Random(seed);stats=Counter();S={0,1,2};accepted=0
    for _ in range(trials):
        H=[];T=[]
        for i in range(2):
            g=nx.Graph();g.add_nodes_from(S);m=rng.randrange(1,7);W=[(i,'x',j) for j in range(m)];g.add_nodes_from(W)
            for x in W:
                for s in S:
                    r=rng.random()
                    if r<.13:g.add_edge(x,s)
                    elif r<.52:g.add_edges_from([(x,(i,'b',s)),((i,'b',s),s)])
            for x,y in combinations(W,2):
                if rng.random()<.2:g.add_edge(x,y)
            if not nx.check_planarity(complete(g,S))[0]:break
            H.append(g);T.append(set(W))
        if len(H)!=2:continue
        g=nx.compose(*H)
        if any(t in ball2(g,s) for s,t in combinations(S,2)):continue
        stats[proof_certificate(*H,S,*T,S)]+=1;accepted+=1
    print('signature glues',accepted,sorted(stats.items()),flush=True)


if __name__=='__main__':
    print('explicit residual:',last_pattern(),flush=True)
    random_glues();signatures()
