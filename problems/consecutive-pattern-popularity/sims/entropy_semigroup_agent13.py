#!/usr/bin/env python3
"""Exact factorial-entropy / frequency-face algorithm for consecutive patterns.
Ranks are zero-based; k is the unreachable sentinel. No third-party libraries.
"""
from collections import defaultdict, deque
from fractions import Fraction
from itertools import permutations, combinations
import random


def standardize(p):
    ranks = {x:i for i,x in enumerate(sorted(p))}
    return tuple(ranks[x] for x in p)


def letter(p):
    k=len(p)-1
    a,b=standardize(p[:-1]),standardize(p[1:])
    fs=[]; rs=[]
    for sign in (1,-1):
        x=sorted(sign*v for v in p[:-1]); y=sorted(sign*v for v in p[1:])
        fs.append(tuple(next((j for j,v in enumerate(y) if v>=u),k) for u in x)+(k,))
        rs.append(y.index(sign*p[-1]))
    return (a,b,*fs),tuple(rs)


def identity(a):
    f=tuple(range(len(a)+1))
    return a,a,f,f


def mul(p,q):
    if p[1]!=q[0]: return None
    return p[0],q[1],tuple(q[2][i] for i in p[2]),tuple(q[3][i] for i in p[3])


def closure(patterns):
    letters={p:letter(p) for p in patterns}
    bystart=defaultdict(list)
    for p,(e,r) in letters.items(): bystart[e[0]].append((p,e,r))
    states={s for e,_ in letters.values() for s in e[:2]}
    semigroup={identity(s) for s in states}
    todo=deque(semigroup)
    while todo:
        x=todo.popleft()
        for p,e,r in bystart[x[1]]:
            y=mul(x,e)
            if y not in semigroup:
                semigroup.add(y);todo.append(y)
    return letters,bystart,semigroup


def is_free(e,prefix,suffix,ranks):
    for si,r in enumerate(ranks,2):
        L=max((i for i,x in enumerate(prefix[si][:-1]) if x<=r), default=-1)
        R=suffix[si][r]
        if e[si][R]<=L:return False
    return True


def automata(patterns):
    letters,bystart,S=closure(patterns)
    div={p:defaultdict(list) for p in letters}
    for p,(e,r) in letters.items():
        for s in S:
            if e[1]==s[0]:div[p][mul(e,s)].append(s)
    graphs=[]
    for e in sorted(S):
        if mul(e,e)!=e: continue
        start=(identity(e[0]),e); end=(e,identity(e[1]))
        reach={start};todo=deque([start]);edges=[]
        while todo:
            p,s=todo.popleft()
            for lab,a,r in bystart[p[1]]:
                pp=mul(p,a)
                for ss in div[lab].get(s,[]):
                    node=(pp,ss)
                    assert mul(pp,ss)==e
                    edges.append(((p,s),node,int(is_free(e,pp,ss,r)),lab))
                    if node not in reach:
                        reach.add(node);todo.append(node)
        if end not in reach:continue
        incoming=defaultdict(list)
        for a,b,*_ in edges:incoming[b].append(a)
        coreach={end};todo=deque([end])
        while todo:
            for a in incoming[todo.popleft()]:
                if a not in coreach:coreach.add(a);todo.append(a)
        ids={v:i for i,v in enumerate(sorted(coreach))}
        E=[(ids[a],ids[b],w,lab) for a,b,w,lab in edges if a in ids and b in ids]
        if E:graphs.append((len(ids),ids[start],ids[end],E,e))
    return graphs,len(S)


def sccs(N, E):
    g=[[] for _ in range(N)];r=[[] for _ in range(N)]
    for a,b,w in E:g[a].append(b);r[b].append(a)
    seen=set();order=[]
    for root in range(N):
        if root in seen:continue
        seen.add(root);stack=[(root,0)]
        while stack:
            v,i=stack[-1]
            if i==len(g[v]):order.append(v);stack.pop();continue
            stack[-1]=(v,i+1);u=g[v][i]
            if u not in seen:seen.add(u);stack.append((u,0))
    seen=set();groups=[]
    for root in reversed(order):
        if root in seen:continue
        comp=[];todo=[root];seen.add(root)
        while todo:
            v=todo.pop();comp.append(v)
            for u in r[v]:
                if u not in seen:seen.add(u);todo.append(u)
        groups.append(comp)
    return groups


def max_mean_graph(graph,weight):
    N,s,t,edges,_=graph
    E=[(a,b,weight(f,p)) for a,b,f,p in edges]
    best=None
    val=[None]*N;val[s]=0
    for L in range(1,N+1):
        v=[None]*N
        for a,b,w in E:
            if val[a] is not None:
                z=val[a]+w
                if v[b] is None or z>v[b]:v[b]=z
        val=v
        if val[t] is not None:
            z=Fraction(val[t],L)
            if best is None or z>best:best=z
        if not any(x is not None for x in val):break
    for comp in sccs(N,E):
        inds={v:i for i,v in enumerate(comp)};n=len(comp)
        ee=[(inds[a],inds[b],w) for a,b,w in E if a in inds and b in inds]
        if not ee:continue
        # Karp's maximum cycle mean formula on a strongly connected component.
        val=[None]*n;val[0]=0;dp=[val]
        for L in range(1,n+1):
            v=[None]*n
            for a,b,w in ee:
                if val[a] is not None:
                    z=val[a]+w
                    if v[b] is None or z>v[b]:v[b]=z
            val=v;dp.append(v)
        for v in range(n):
            if dp[n][v] is None:continue
            z=min(Fraction(dp[n][v]-dp[l][v],n-l) for l in range(n) if dp[l][v] is not None)
            if best is None or z>best:best=z
    return best


def analyze(patterns,face=True):
    patterns=tuple(patterns)
    graphs,S=automata(patterns)
    if not graphs:return None,{},S,0
    def mean(w):
        vals=[x for g in graphs if (x:=max_mean_graph(g,w)) is not None]
        return max(vals) if vals else None
    alpha=mean(lambda f,p:f)
    N=max(g[0] for g in graphs)
    if alpha is None:return None,{},S,N
    result={}
    if face:
        M=2*N*N+1
        for p in patterns:
            hi=mean(lambda f,q:M*f+(q==p))-M*alpha
            lo=M*alpha-mean(lambda f,q:M*f-(q==p))
            assert 0<=lo<=hi<=1,(alpha,p,lo,hi)
            result[p]=(lo,hi)
    return alpha,result,S,N


def free_count_quotient(word):
    L=len(word);m=len(word[0]);adj=[set() for _ in word]
    for i,w in enumerate(word):
        for a,b in combinations(range(m),2):
            u,v=((i+a)%L,(i+b)%L) if w[a]<w[b] else ((i+b)%L,(i+a)%L)
            adj[u].add(v)
    rigid=0
    for v in range(L):
        seen=set();todo=list(adj[v])
        while todo:
            u=todo.pop()
            if u not in seen:seen.add(u);todo.extend(adj[u]-seen)
        rigid+=v in seen
    return L-rigid


def idempotent_word(word):
    els=[letter(p)[0] for p in word];x=identity(els[0][0])
    for e in els:x=mul(x,e)
    assert x is not None and x[0]==x[1]
    y=x;r=1
    while mul(y,y)!=y:
        y=mul(y,x);r+=1
        assert r<=10000
    return word*r,y


def free_count_types(word,e):
    ls=[letter(p) for p in word]
    suff=[None]*(len(word)+1);suff[-1]=identity(e[1])
    for i in range(len(word)-1,-1,-1):suff[i]=mul(ls[i][0],suff[i+1])
    p=identity(e[0]);cnt=0
    for i,(a,r) in enumerate(ls):
        p=mul(p,a);cnt+=is_free(e,p,suff[i+1],r)
    assert p==e
    return cnt


def random_closed_words(m,trials,rng):
    patterns=list(permutations(range(m)))
    outgoing=defaultdict(list)
    for p in patterns:outgoing[standardize(p[:-1])].append(p)
    checked=0
    for _ in range(trials):
        start=rng.choice(list(outgoing));a=start;word=[]
        for j in range(rng.randint(1,30)):
            p=rng.choice(outgoing[a]);word.append(p);a=standardize(p[1:])
        # Return by a bounded arbitrary graph path.
        q=deque([(a,[])]);seen={a}
        while q:
            b,path=q.popleft()
            if b==start:word+=path;break
            for p in outgoing[b]:
                c=standardize(p[1:])
                if c not in seen:seen.add(c);q.append((c,path+[p]))
        expanded,e=idempotent_word(word)
        f=free_count_types(expanded,e)
        assert f==free_count_quotient(expanded),(m,word,expanded,e,f)
        assert f*len(word)==free_count_quotient(word)*len(expanded)
        checked+=1
    return checked


if __name__=='__main__':
    rng=random.Random(1337)
    tests=sum(random_closed_words(m,250,rng) for m in range(2,7))
    print('periodic type checks',tests,flush=True)
    ps=list(permutations(range(3)));hist=defaultdict(int);singleton=0
    for mask in range(1<<len(ps)):
        S=tuple(p for i,p in enumerate(ps) if mask>>i&1)
        a,face,ss,N=analyze(S,False)
        if a is not None and a<1:a,face,ss,N=analyze(S,True)
        hist[str(a)]+=1
        singleton+=bool(face) and all(x==y for x,y in face.values())
    print('all 64 m=3 entropy distribution',dict(hist),'singleton face',singleton,flush=True)
    S=((1,0,2),(1,2,0),(2,1,0))
    a,face,ss,N=analyze(S)
    print('Class10',a,face,'semigroup',ss,'automaton',N,flush=True)
    assert a==Fraction(1,2)
    assert face=={S[0]:(Fraction(1,2),)*2,S[1]:(Fraction(1,2),)*2,S[2]:(Fraction(0),)*2}
    for m in range(2,5):
        S=[p for p in permutations(range(m)) if p[-1]!=0 and (p[0]!=0 or p[-1]==1)]
        a,face,ss,N=analyze(S,False)
        assert a==Fraction(m-2,m-1),(m,a)
        print('anchor',m,a,ss,N,flush=True)
    print('PASS',flush=True)
