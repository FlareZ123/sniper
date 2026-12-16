#!/usr/bin/env python3
"""Exact seeded regression for the marked-cycle / long-connector inverse.
No external libraries; the theorem is analytic, not inferred from these tests.
"""
from collections import Counter, deque
from random import Random
from itertools import combinations
R = Random(9307)

def graph(n, edges=()):
    g=[set() for _ in range(n)]
    for a,b in edges: g[a].add(b); g[b].add(a)
    return g

def edges(g): return [(a,b) for a,ns in enumerate(g) for b in ns if a<b]

def bfs(g,r):
    d={r:0}; par={r:-1}; q=deque([r])
    while q:
        a=q.popleft()
        for b in g[a]:
            if b not in d: d[b]=d[a]+1; par[b]=a; q.append(b)
    return d,par

def bearing(g,r):
    d,pa=bfs(g,r)
    assert len(d)==len(g)
    assert all(sum(d[b]==d[a]-1 for b in g[a])==1 for a in range(len(g)) if a!=r)
    return graph(len(g),[(a,b) for a,b in pa.items() if b!=-1])

def code(g,r,par=-1,marker=-1,blocked=frozenset()):
    return (r==marker,tuple(sorted(code(g,b,r,marker,blocked) for b in g[r] if b!=par and b not in blocked)))

def path(g,a,b):
    _,pa=bfs(g,a); out=[b]
    while out[-1]!=a: out.append(pa[out[-1]])
    return out[::-1]

def cycle_core(g):
    deg=list(map(len,g)); q=deque(i for i,d in enumerate(deg) if d==1)
    while q:
        a=q.popleft(); deg[a]=0
        for b in g[a]:
            if deg[b]:
                deg[b]-=1
                if deg[b]==1:q.append(b)
    return {i for i,d in enumerate(deg) if d}

def ucode(g,p):
    c=cycle_core(g); assert p in c
    def orient(v):
        seq=[p,v]
        while True:
            w=next(x for x in g[seq[-1]] if x in c and x!=seq[-2])
            if w==p:break
            seq.append(w)
        return tuple(code(g,a,blocked=c-{a}) for a in seq)
    return min(orient(v) for v in g[p] if v in c)

def side(h):
    n=2*h+1; g=graph(n,[(i,(i+1)%n) for i in range(n)])
    for v in range(1,n):
        if R.randrange(3)==0:
            a=len(g); g.append({v});g[v].add(a); pool=[a]
            for _ in range(R.randrange(5)):
                x=R.choice(pool);b=len(g);g.append({x});g[x].add(b);pool.append(b)
                if len(g[x])==3:pool.remove(x)
    return g

def cut(g,a,b):
    h=[set(x) for x in g];h[a].remove(b);h[b].remove(a);return h

def add(g,a,b):
    h=[set(x) for x in g];h[a].add(b);h[b].add(a);return h

def recover(H,T,r,p):
    assert len(T[p])==1
    u=next(iter(T[p]));Q=cut(T,p,u)
    h=bfs(T,p)[0][r]; d,pa=bfs(Q,u);assert d[r]==h-1
    AB=tuple(sorted(code(H,v,p) for v in H[p])); assert len(AB)==2
    answers=set()
    for w in Q[r]:
        if w==pa[r]:continue
        F=cut(Q,r,w); A=code(F,u)
        if A not in AB:continue
        B=AB[1-AB.index(A)]
        for v,dist in bfs(F,w)[0].items():
            if dist==h-1 and code(F,v)==B:
                G=add(add(Q,p,u),p,v)
                answers.add(ucode(G,p))
    return answers

def segments(t):
    out=[]
    for a,ns in enumerate(t):
        if len(ns)==2:continue
        for b in ns:
            p=[a,b]
            while len(t[p[-1]])==2:p.append(next(x for x in t[p[-1]] if x!=p[-2]))
            if a<p[-1]:out.append(p)
    return out

def longseg(t):
    ps=segments(t);L=max(map(len,ps));best=[p for p in ps if len(p)==L]
    return L-1,best

def attach(g,k,h):
    # join g and h at their marker 0 by k-edge attachment-free path.
    a=len(g); b=len(h); shift=a+k-1
    return graph(a+b+k-1,edges(g)+[(x+shift,y+shift) for x,y in edges(h)] + list(zip([0]+list(range(a,shift)),list(range(a,shift))+[shift]))),shift

def parse(t,r,d):
    L,ss=longseg(t);assert L>=d and len(ss)==1
    S=ss[0]; a,b=S[0],S[-1]
    if L>d:
        dr=bfs(t,r)[0]
        if dr[a]<dr[b]:S=S[::-1]
        assert dr[S[0]]>=d>dr[S[-1]]
        q,p=S[0],S[d]
    else:
        if r in S[1:-1]:return None
        left=bfs(cut(t,S[0],S[1]),S[0])[0]
        if r in left:S=S[::-1]
        q,p=S[0],S[-1]
    # Separate both side pieces by their first connector edges.
    F=cut(t,q,S[1]); F=cut(F,p,S[d-1]);
    return code(F,q),code(F,r,marker=p),p,q

def deck(g,p):return Counter(code(bearing(g,r),r,marker=p) for r in range(len(g)))

def pair_orbit_tests():
    k=0
    for n in range(2,26):
        for _ in range(20):
            g=graph(n,[(i,R.randrange(i)) for i in range(1,n)]); cs=[code(g,i) for i in range(n)];seen={}
            for a in range(n):
                d,_=bfs(g,a)
                for b in range(n):
                    key=cs[a],cs[b],d[b];val=code(g,a,marker=b)
                    assert seen.setdefault(key,val)==val;k+=1
    return k

def central_completions(T,r,d):
    ds,_=bfs(T,r);pairs=[]
    for a,b in combinations(range(len(T)),2):
        if len(T[a])<3 and len(T[b])<3 and ds[a]==ds[b]:
            P=path(T,a,b);pairs.append((a,b,set(P)))
    checked=0
    for (a,b,P),(c,e,Q) in combinations(pairs,2):
        if P&Q or (r not in P and r not in Q):continue
        x=a if r in P else c
        g=add(add(T,a,b),c,e)
        L,_=longseg(bearing(g,x));assert L<d
        checked+=1
    return checked

def run():
    print('pair orbit ordered cases',pair_orbit_tests())
    one=full=central=equal=concentrated=0
    for trial in range(150):
        X=side(R.randrange(1,6));Y=side(R.randrange(1,6))
        if trial%3==0:
            # Different unicyclic completions of the very same marker-root tree.
            H=bearing(X,0);dist,_=bfs(H,0);opts=[]
            for a,b in combinations(range(1,len(H)),2):
                if len(H[a])<3 and len(H[b])<3 and dist[a]==dist[b] and 0 in path(H,a,b):opts.append((a,b))
            Y=add(H,*R.choice(opts));assert code(bearing(Y,0),0)==code(H,0);equal+=1
        for g in [X,Y]:
            H=bearing(g,0);h=(len(cycle_core(g))-1)//2
            for r in range(len(g)):
                T=bearing(g,r)
                if len(T[0])==1 and bfs(T,0)[0][r]==h:
                    assert recover(H,T,r,0)=={ucode(g,0)};one+=1
        d=len(X)+len(Y)-2+R.randrange(3);G,shift=attach(X,d,Y)
        got=Counter();want=Counter()
        for H1,H2 in [(X,Y),(Y,X)]:
            for c,m in deck(H1,0).items():want[code(bearing(H2,0),0),c]+=m
        for r in range(len(G)):
            z=parse(bearing(G,r),r,d)
            if z is not None:got[z[0],z[1]]+=1
            full+=1
        assert got==want
        if trial<12:
            r=path(G,0,shift)[d//2];T=bearing(G,r)
            central+=central_completions(T,r,d)
        # Attach a second pendant odd cycle to a non-marker free port.
        free=[a for a in range(1,len(X)) if len(X[a])<=2]
        if free:
            a=R.choice(free);n=len(X); W=graph(n+3,edges(X)+[(a,n),(n,n+1),(n+1,n+2),(n+2,n)])
            H=bearing(W,0);U=cut(W,n+1,n+2)
            dropW=[];dropU=[]
            for r in range(len(W)):
                for g,out in [(W,dropW),(U,dropU)]:
                    T=bearing(g,r)
                    if len(T[0])==1:out.append(bfs(T,0)[0][r])
            assert Counter(dropW)==Counter(dropU)
            h=min(dropW)
            for r in range(len(W)):
                T=bearing(W,r)
                if len(T[0])==1 and bfs(T,0)[0][r]==h:
                    assert recover(H,T,r,0)=={ucode(U,0)}
            concentrated+=1
    print('opposite-card inverses',one,'parsed full cards',full,'central-cycle completions',central,'equal-fixed-side cases',equal,'concentrated drop reductions',concentrated)

if __name__=='__main__':run()
