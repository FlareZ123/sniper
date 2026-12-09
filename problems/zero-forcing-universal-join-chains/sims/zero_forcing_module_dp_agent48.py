#!/usr/bin/env python3
"""Exact capped closure states and one-deletion augmentation for minimal ZF."""
from collections import defaultdict, Counter
from itertools import product
import random

CAP=lambda x:min(x,2)
WHITE=(1,1,False)
BLUE=(0,0,True)

def phi(adj, states):
    """adj: tuple of quotient neighbor bitmasks, nonempty child modules."""
    k=len(states)
    w=[x[0] for x in states]
    r=[x[1] for x in states]
    b=[x[2] for x in states]
    w0=CAP(sum(w))
    b0=any(b[i] and not any(w[j] for j in range(k) if adj[i]>>j&1) for i in range(k))
    closed=[False]*k
    while True:
        changed=False
        for i in range(k):
            nbr=[j for j in range(k) if adj[i]>>j&1 and w[j]]
            ext=CAP(sum(w[j] for j in nbr))
            if ext==0 and not closed[i]:
                # Externally completed children have w=0 and stay full.
                if w[i]!=0:
                    w[i]=r[i]
                closed[i]=True
                changed=True
            elif ext==1 and (w[i]==0 or b[i]):
                j=nbr[0]
                assert w[j]==1
                w[j]=0
                changed=True
        if not changed: break
    return (w0,CAP(sum(w)),b0)

UNION=(0,0)
JOIN=(2,1)

def extend(adj, deco):
    states=[x[0] for x in deco]
    base=phi(adj,states)
    d=set()
    for i,(_,drops) in enumerate(deco):
        for s in drops:
            y=states.copy(); y[i]=s
            d.add(phi(adj,y))
    return base,frozenset(d)

def closure(leaves, op):
    # exact commutative binary closure
    states=list(leaves); seen=set(states);i=0
    while i<len(states):
        a=states[i]
        for b in states[:i+1]:
            for k in (0,1):
                c=op(k,a,b)
                if c not in seen:seen.add(c);states.append(c)
        i+=1
    return states

def refine(states, op, output):
    idx={a:i for i,a in enumerate(states)};n=len(states)
    T=[[[idx[op(k,a,b)] for b in states] for a in states] for k in (0,1)]
    def cls(vals):
        m={};return [m.setdefault(v,len(m)) for v in vals]
    c=cls([output(a) for a in states]); counts=[len(set(c))]
    while True:
        d=cls([(c[i],tuple(c[T[k][i][j]] for k in (0,1) for j in range(n))) for i in range(n)])
        if d==c:break
        c=d;counts.append(len(set(c)))
    m=max(c)+1;rep=[c.index(i) for i in range(m)]
    U=[[[c[T[k][i][j]] for j in rep] for i in rep] for k in (0,1)]
    for k in (0,1):
        for i in range(n):
            for j in range(n):assert U[k][c[i]][c[j]]==c[T[k][i][j]]
    return {a:c[i] for i,a in enumerate(states)},U,[output(states[i]) for i in rep],counts

def automate():
    bop=lambda k,a,b:phi((UNION,JOIN)[k],(a,b))
    S=closure([WHITE,BLUE],bop)
    q,T,O,steps=refine(S,bop,lambda x:x[1]==0)
    print('cograph base exact states',len(S),sorted(S),'min',len(O),'refinement',steps)
    def op(k,a,b):
        s,d=a;t,e=b
        return T[k][s][t],frozenset([T[k][x][t] for x in d]+[T[k][s][x] for x in e])
    L=[(q[WHITE],frozenset()),(q[BLUE],frozenset([q[WHITE]]))]
    C=closure(L,op)
    out=lambda a:(O[a[0]], O[a[0]] and not any(O[x] for x in a[1]))
    M,V,P,levels=refine(C,op,out)
    print('decorated states',len(C),'joint min',len(P),'refinement',levels)
    N,W,R,levels2=refine(C,op,lambda a:out(a)[1]);print('minimal-only min',len(R),'refinement',levels2)
    return [M[a] for a in L],V,P

def hist(expr):
    if expr is None:return {(WHITE,frozenset()):Counter({0:1}),(BLUE,frozenset([WHITE])):Counter({1:1})}
    adj,children=expr
    z=defaultdict(Counter)
    for tup in product(*(hist(ch).items() for ch in children)):
        d=extend(adj,[a for a,_ in tup]); h=Counter({0:1})
        for _,p in tup:
            r=Counter()
            for i,a in h.items():
                for j,b in p.items():r[i+j]+=a*b
            h=r
        z[d].update(h)
    return z

def expand(expr):
    if expr is None:return [0]
    q,ch=expr; blocks=[expand(c) for c in ch];a=[];offset=[0]
    for b in blocks:offset.append(offset[-1]+len(b))
    for i,b in enumerate(blocks):
        ext=sum(((1<<len(blocks[j]))-1)<<offset[j] for j in range(len(blocks)) if q[i]>>j&1)
        a.extend([(v<<offset[i])|ext for v in b])
    return a

def actual(adj):
    n=len(adj);full=(1<<n)-1; states=[]
    for s in range(1<<n):
        u=s
        while True:
            v=u
            for i,a in enumerate(adj):
                if u>>i&1:
                    m=a&~u
                    if m and m&(m-1)==0:v|=m
            if v==u:break
            u=v
        states.append((CAP(n-s.bit_count()), CAP(n-u.bit_count()), any(s>>i&1 and a&~s==0 for i,a in enumerate(adj))))
    z=defaultdict(Counter)
    for s,x in enumerate(states):
        d=frozenset(states[s^(1<<i)] for i in range(n) if s>>i&1)
        z[(x,d)][s.bit_count()]+=1
    return z

def random_expr(n,rng,w=5):
    if n==1:return None
    k=rng.randint(2,min(w,n)); cuts=[0]+sorted(rng.sample(range(1,n),k-1))+[n]; q=[0]*k
    for i in range(k):
        for j in range(i):
            if rng.randrange(2):q[i]|=1<<j;q[j]|=1<<i
    return tuple(q),[random_expr(cuts[i+1]-cuts[i],rng,w) for i in range(k)]

def cograph_expr(g):
    import networkx as nx
    if len(g)==1:return None
    if not nx.is_connected(g):
        op=UNION;comps=list(nx.connected_components(g))
    else:
        op=JOIN;comps=list(nx.connected_components(nx.complement(g)))
        if len(comps)==1:raise ValueError('not cograph')
    z=[cograph_expr(g.subgraph(c)) for c in comps]
    while len(z)>1:z.append((op,[z.pop(),z.pop()]))
    return z[0]

def minhist(x):
    h=Counter()
    for (s,d),p in x.items():
        if s[1]==0 and all(y[1]!=0 for y in d):h.update(p)
    return h

def test():
    import networkx as nx
    rng=random.Random(48121204);cases=0;seeds=0
    for g in nx.graph_atlas_g():
        if not len(g):continue
        try:e=cograph_expr(g)
        except ValueError:continue
        a=expand(e);h=hist(e);j=actual(a);assert h==j,(e,h,j)
        cases+=1;seeds+=1<<len(a)
    print('atlas cographs',cases,'subsets',seeds)
    for i in range(500):
        n=rng.randrange(1,13);e=random_expr(n,rng);a=expand(e)
        assert hist(e)==actual(a),e
        cases+=1;seeds+=1<<n
    print('all',cases,'subsets',seeds,'PASS')

def join_power_formula(adj,t):
    from math import comb
    n=len(adj);full=(1<<n)-1
    def F(s):
        u=s
        while True:
            v=u
            for i,a in enumerate(adj):
                if u>>i&1:
                    w=a&~u
                    if w and w&(w-1)==0:v|=w
            if v==u:return n-u.bit_count()<=1
            u=v
    def B(s):return F(s) and any(s>>i&1 and not(a&~s) for i,a in enumerate(adj))
    f=[F(s) for s in range(1<<n)];b=[B(s) for s in range(1<<n)]
    noncomplete=any(a.bit_count()<n-1 for a in adj)
    A=Counter();L=Counter();c=d=0
    for s in range(1<<n):
        k=s.bit_count();fm=f[s] and all(not f[s^(1<<i)] for i in range(n) if s>>i&1);bm=b[s] and all(not b[s^(1<<i)] for i in range(n) if s>>i&1)
        if fm and not b[s] and not(noncomplete and k==n-1):A[k]+=1
        if bm and k<=n-2:L[k]+=1
        if k==n-1:
            if bm:c+=1
            if not b[s]:d+=1
    out=Counter()
    for k,v in A.items():out[(t-1)*n+k]+=t*v
    for k,v in L.items():out[(t-1)*n-1+k]+=comb(t,2)*2*n*v
    if c:out[t*n-2]+=comb(t,2)*(c*c+2*c*d)
    return out

def test_powers():
    import networkx as nx
    cases=seeds=0
    for g in nx.graph_atlas_g():
        n=len(g)
        if not 1<=n<=6:continue
        a=[sum(1<<j for j in g[i]) for i in range(n)]
        for t in range(2,min(5,15//n)+1):
            b=[(v<<(n*i))|(((1<<(n*t))-1)^(((1<<n)-1)<<(n*i))) for i in range(t) for v in a]
            h=minhist(actual(b));j=join_power_formula(a,t)
            assert h==j,(nx.to_graph6_bytes(g,header=False),t,h,j)
            cases+=1;seeds+=1<<(n*t)
    print('join powers',cases,seeds,'PASS')

if __name__=='__main__':
    automate();test();test_powers()
