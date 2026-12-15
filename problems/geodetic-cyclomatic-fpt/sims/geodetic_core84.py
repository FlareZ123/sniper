"""Independent exact regression for the core-site geodetic covering lemma."""
from itertools import combinations
from heapq import heappush, heappop
from collections import defaultdict
from random import Random
from math import inf


def distances(n, E, skip=-1):
    A = [[] for _ in range(n)]
    for i, (u, v, w) in enumerate(E):
        if i != skip:
            A[u].append((v, w)); A[v].append((u, w))
    D = []
    for s in range(n):
        d = [inf]*n; d[s] = 0; q = [(0,s)]
        while q:
            a,u = heappop(q)
            if a != d[u]: continue
            for v,w in A[u]:
                b = a+w
                if b < d[v]: d[v] = b; heappush(q,(b,v))
        D.append(d)
    return D


def literal(n,E):
    D=distances(n,E); deletions=[distances(n,E,i) for i in range(len(E))]
    out={}
    for s in range(n):
        for t in range(s,n):
            d=D[s][t]
            if d==inf: continue
            U={i for i,(u,v,w) in enumerate(E) if min(D[s][u]+w+D[v][t], D[s][v]+w+D[u][t])==d}
            I={i for i,X in enumerate(deletions) if X[s][t]>d}
            V={v for v in range(n) if D[s][v]+D[v][t]==d}
            out[s,t]=(d,U,I,V)
    return D,out


def core(n,E):
    A=[[] for _ in range(n)]
    for i,(u,v,w) in enumerate(E): A[u].append((v,i)); A[v].append((u,i))
    alive=set(range(n)); deg=list(map(len,A)); q=[u for u in alive if deg[u]<2]
    while q:
        u=q.pop()
        if u not in alive: continue
        alive.remove(u)
        for v,_ in A[u]:
            if v in alive:
                deg[v]-=1
                if deg[v]<2:q.append(v)
    if not alive:return None
    V=sorted(alive); p={u:i for i,u in enumerate(V)}
    H=[(p[u],p[v],w) for u,v,w in E if u in alive and v in alive]
    root={u:u for u in V}; stack=V[:]
    while stack:
        u=stack.pop()
        for v,_ in A[u]:
            if v not in root:root[v]=root[u];stack.append(v)
    return V,H,{u:p[v] for u,v in root.items()},[u for u in range(n) if len(A[u])==1]


def threads(n,E):
    A=[[] for _ in range(n)]
    for i,(u,v,w) in enumerate(E): A[u].append((v,i,w));A[v].append((u,i,w))
    B={u for u in range(n) if len(A[u])!=2}
    if not B:B={0}
    used=set(); T=[]; loc={}
    for a in sorted(B):
        for v,e,w in A[a]:
            if e in used:continue
            path=[a,v]; ids=[e]; xs=[0,w];used.add(e)
            while v not in B:
                z,f,h=next(t for t in A[v] if t[1]!=e)
                assert f not in used
                used.add(f);path.append(z);ids.append(f);xs.append(xs[-1]+h);v,e=z,f
            j=len(T);T.append((path,ids,xs))
            for i,u in enumerate(path[1:-1],1):loc[u]=(j,i)
    assert len(used)==len(E)
    return B,T,loc


def compressed(S,B,T):
    R=set(S)&B
    for path,ids,xs in T:
        L=xs[-1]; cuts={0,len(path)-1}
        for k in (1,2,3):
            cuts.add(max(i for i,x in enumerate(xs) if 4*x<=k*L))
            cuts.add(min(i for i,x in enumerate(xs) if 4*x>=k*L))
        cs=sorted(cuts)
        for a,b in zip(cs,cs[1:]):
            marks=[path[i] for i in range(a,b+1) if path[i] in S]
            if marks:R.update([marks[0],marks[-1]])
    return R


def routes(s,t,B,T,loc,P):
    def tails(v):
        if v in B:return [(v,0,set(),{v})]
        j,i=loc[v];p,e,x=T[j]
        return [(p[0],x[i],set(e[:i]),set(p[:i+1])),(p[-1],x[-1]-x[i],set(e[i:]),set(p[i:]))]
    C=[]
    for a,da,ea,va in tails(s):
        for b,db,eb,vb in tails(t):
            d,U,I,V=P[tuple(sorted((a,b)))];C.append((da+d+db,U|ea|eb,I|ea|eb,V|va|vb))
    if s in loc and t in loc and loc[s][0]==loc[t][0]:
        j,i=loc[s];k,h=loc[t];a,b=sorted((i,h));p,e,x=T[j]
        C.append((x[b]-x[a],set(e[a:b]),set(e[a:b]),set(p[a:b+1])))
    d=min(z[0] for z in C); Z=[z for z in C if z[0]==d]
    return d,set.union(*(z[1] for z in Z)),set.intersection(*(z[2] for z in Z)),set.union(*(z[3] for z in Z))


def coverage(S,P):
    U=set();I=set();V=set(S)
    for s,t in combinations(sorted(S),2):
        d,u,i,v=P[s,t];U|=u;I|=i;V|=v
    return U,I,V


def test(n,E,rng,counts):
    if inf in distances(n,E)[0]:return
    Z=core(n,E)
    if Z is None:return
    V,H,root,leaves=Z;m=len(V);B,T,loc=threads(m,H);D,P=literal(m,H);Q={}
    for s,t in combinations(range(m),2):
        Q[s,t]=routes(s,t,B,T,loc,P);assert Q[s,t]==P[s,t],(n,E,s,t,Q[s,t],P[s,t]);counts['pairs']+=1
    Ssets=[{i for i in range(m) if mask>>i&1} for mask in range(1<<m)] if m<=5 else [{i for i in range(m) if rng.random()<rng.random()} for _ in range(45)]
    for S in Ssets:
        R=compressed(S,B,T);assert R<=S
        assert coverage(S,P)==coverage(R,Q),(n,E,S,R,coverage(S,P),coverage(R,Q));counts['compression']+=1
    _,F=literal(n,E)
    for X in Ssets:
        S=set(leaves)|{V[i] for i in X};Y={root[s] for s in S}
        actual=coverage(S,F);expected=coverage(Y,P)
        assert (len(actual[0])==len(E))==(len(expected[0])==len(H))
        assert (len(actual[1])==len(E))==(len(expected[1])==len(H))
        assert (len(actual[2])==n)==(len(expected[2])==m)
        counts['projection']+=1
    counts['graphs']+=1


def tight_families(counts):
    for c in range(2,7):
        E=[(0,2,1),(2,1,1)]
        for i in range(c):
            a=3+2*i;b=a+1;E.extend([(0,a,1),(a,b,1),(b,1,1)])
        n=3+2*c;_,P=literal(n,E)
        # all smaller candidate geodetic sets, and a constructive upper witness
        assert all(len(coverage(S,P)[2])<n for k in range(c+1) for S in combinations(range(n),k))
        assert len(coverage({2,3}|{4+2*i for i in range(1,c)},P)[2])==n
        E=[(0,1,1)]
        for i in range(c):
            a=2+2*i;b=a+1;E.extend([(0,a,1),(a,b,1),(b,1,1)])
        n=2+2*c;_,P=literal(n,E)
        assert all(len(coverage(set(range(n))-{u},P)[1])<len(E) for u in range(n))
        counts['families']+=2


if __name__=='__main__':
    rng=Random(841215);C=defaultdict(int)
    for n in range(3,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            E=[(*p,1) for i,p in enumerate(pairs) if mask>>i&1]
            test(n,E,rng,C)
    for _ in range(500):
        n=rng.randrange(3,11); pairs=list(combinations(range(n),2));rng.shuffle(pairs)
        E=[(*p,rng.randrange(1,10)) for p in pairs[:rng.randrange(n-1,min(len(pairs),n+5)+1)]]
        test(n,E,rng,C)
    tight_families(C)
    print(dict(C));print('PASS: shortest route unions/intersections, weighted compression, leaf projection, tight-family witnesses')
