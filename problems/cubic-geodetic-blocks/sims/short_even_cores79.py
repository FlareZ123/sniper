#!/usr/bin/env python3
"""Exact all-order exclusion of a 10-cycle in a cubic geodetic graph
of girth seven with no 8-cycle. Python 3, standard library only.
No bound on ambient graph order or diameter. See manuscript for proof.
"""
from collections import deque
from itertools import combinations


def graph(n, edges):
    g=[set() for _ in range(n)]
    for a,b in edges:
        assert a!=b and b not in g[a]
        g[a].add(b);g[b].add(a)
    return g


def metrics(g):
    D=[];C=[];n=len(g)
    for x in range(n):
        d=[999]*n;c=[0]*n;q=deque([x]);d[x]=0;c[x]=1
        while q:
            u=q.popleft()
            for v in g[u]:
                if d[v]==999:d[v]=d[u]+1;q.append(v)
                if d[v]==d[u]+1:c[v]=min(2,c[v]+c[u])
        D.append(d);C.append(c)
    return D,C


def cd(u,v,n):return min((u-v)%n,(v-u)%n)


def skeletons(s):
    n=2*s;full=(1<<s)-1;ca=[]
    for u,v in combinations(range(n),2):
        d=cd(u,v,n)
        for L in range(1,d):
            if L+d<7 or (L+d)%2==0:continue
            M=sum(1<<i for i in range(s) if min(cd(i,u,n)+L+cd(i+s,v,n),cd(i,v,n)+L+cd(i+s,u,n))<=s-1)
            if M:ca.append((u,v,L,M))
    def canon(a):
        return min(tuple(sorted((min((e*u+t)%n,(e*v+t)%n),max((e*u+t)%n,(e*v+t)%n),L) for u,v,L in a)) for e in (-1,1) for t in range(n))
    out=set();raw=0
    def rec(a,M,U):
        nonlocal raw
        if M==full:out.add(canon(a));raw+=1;return
        bit=next(1<<i for i in range(s) if not M>>i&1)
        for u,v,L,Q in ca:
            W=(1<<u)|(1<<v)
            if Q&bit and not Q&M and not W&U:rec(a+[(u,v,L)],M|Q,U|W)
    rec([],0,0)
    return sorted(out),len(ca),raw


def core(s,sk):
    n=2*s;E=[(i,(i+1)%n) for i in range(n)]
    for u,v,L in sk:
        for _ in range(L-1):E.append((u,n));u=n;n+=1
        E.append((u,v))
    return graph(n,E)


def simple_path_lengths(g,a,b,cap=7):
    ans=set()
    def rec(u,seen,k):
        if u==b:ans.add(k);return
        if k==cap:return
        for v in g[u]:
            if v not in seen:rec(v,seen|{v},k+1)
    rec(a,{a},0);return ans


def canadd(g,a,b):
    if a==b or len(g[a])>=3 or len(g[b])>=3 or b in g[a]:return False
    return not any(t<6 or t==7 for t in simple_path_lengths(g,a,b))


def paths(g,x,y,L,cap=None):
    """Every missing edge set on a simple x-y path of length <=L.
    Fresh vertices labeled by first occurrence; cap only marks truncation."""
    ed=[];out=set();overflow=False
    def add(a,b):g[a].add(b);g[b].add(a);ed.append(tuple(sorted((a,b))))
    def rem(a,b):ed.pop();g[a].remove(b);g[b].remove(a)
    def rec(u,seen,k):
        nonlocal overflow
        if overflow:return
        if u==y:
            if ed:
                out.add(tuple(sorted(ed)))
                if cap is not None and len(out)>=cap:overflow=True
            return
        if k==0:return
        if k==1:
            if y in g[u]:rec(y,seen|{y},0)
            elif canadd(g,u,y):add(u,y);rec(y,seen|{y},0);rem(u,y)
            return
        for v in sorted(g[u]):
            if v not in seen:rec(v,seen|{v},k-1)
        if len(g[u])<3:
            for v in range(len(g)):
                if v not in seen and canadd(g,u,v):add(u,v);rec(v,seen|{v},k-1);rem(u,v)
            v=len(g);g.append(set());add(u,v);rec(v,seen|{v},k-1);rem(u,v);g.pop()
    rec(x,{x},L);return out,overflow


def extend(g,ed):
    n=max(len(g),1+max(max(e) for e in ed));h=[set(x) for x in g]+[set() for _ in range(n-len(g))]
    for a,b in ed:assert b not in h[a];h[a].add(b);h[b].add(a)
    assert max(map(len,h))<=3
    return h


def valid_seed(g):
    h=[set() for _ in g]
    for a in range(len(g)):
        for b in sorted(g[a]):
            if a<b:
                if not canadd(h,a,b):return False
                h[a].add(b);h[b].add(a)
    return True


def local_close(g):
    """Only tied distances <=6 trigger a demand, never a diameter bound."""
    nodes=0;term=[];maxn=0
    def rec(h):
        nonlocal nodes,maxn
        nodes+=1;maxn=max(maxn,len(h));D,C=metrics(h);ds=[]
        for a,b in combinations(range(len(h)),2):
            if C[a][b]>1:
                if D[a][b]<=4:return
                if D[a][b]<=6:ds.append((6-len(h[a])-len(h[b]),D[a][b]-1,a,b))
        if not ds:term.append(h);return
        ds.sort();best=None;cap=1000
        for i,(_,L,a,b) in enumerate(ds):
            p,over=paths(h,a,b,L,cap)
            if not over:
                if not p:return
                if best is None or len(p)<len(best):best=p;cap=len(p)
                if cap==1:break
            if best is not None and i>=29:break
        if best is None:
            _,L,a,b=ds[0];best,over=paths(h,a,b,L);assert not over
        for ed in sorted(best):rec(extend(h,ed))
    if valid_seed(g):rec(g)
    return nodes,maxn,term


def convex_test(g):
    D,C=metrics(g);assert max(map(max,D))<=4 and all(c==1 for row in C for c in row)
    # Distances <=3 are automatically ambient geodesics by girth.
    for a,b in combinations(range(len(g)),2):
        if D[a][b]==4:
            p,over=paths(g,a,b,3)
            assert not over and not p


def profile_prune(g):
    D,C=metrics(g);n=len(g);assert all(c==1 for row in C for c in row)
    P=[i for i in range(n) if len(g[i])==2]
    assert all(len(g[i])==3 for i in range(n) if i not in P)
    diam=max(map(max,D));m=len(P);d=[D[p] for p in P];full=(1<<n)-1
    S=[]
    def enum(i,w,active,zero):
        if i==m:
            if not zero:return
            f=[];p=[]
            for v in range(n):
                t=min(w[j]+d[j][v] for j in active);W=[j for j in active if w[j]+d[j][v]==t]
                if len(W)!=1:return
                f.append(t);p.append(W[0])
            S.append((tuple(w),tuple(f),tuple(p)));return
        for t in range(diam):
            if all(abs(t-w[j])<d[i][P[j]] for j in active):enum(i+1,w+[t],active+[i],zero or t==0)
        enum(i+1,w+[diam],active,zero)
    enum(0,[],[],False)
    M=[]
    for w,f,p in S:
        moves=[]
        for j,(ww,e,q) in enumerate(S):
            for delta in (-1,0,1):
                mask=0
                for v in range(n):
                    dd=delta+e[v]-f[v]
                    if abs(dd)>1 or (dd and p[v]!=q[v]):break
                    if dd==-1:mask|=1<<v
                else:moves.append((j,delta,mask))
        M.append(moves)
    PL={(a,b):simple_path_lengths(g,a,b) for a,b in combinations(P,2)}
    def boundary(i):
        w,f,p=S[i];Z=[j for j,x in enumerate(w) if x==0]
        if len(Z)!=1:return None
        j=Z[0];a=P[j]
        for k,x in enumerate(w):
            if k==j or x==diam:continue
            b=P[k];L=x+2
            if L<=D[a][b] or any(L+t<7 or L+t==8 for t in PL[tuple(sorted((a,b)))]):return None
        return sum(1<<v for v,k in enumerate(p) if k==j)
    B=[boundary(i) for i in range(len(S))]
    gates={i for i,(w,f,p) in enumerate(S) if w.count(diam)==m-1}
    live=set(range(len(S)));bd={i for i,x in enumerate(B) if x is not None};trace=[(len(live),len(bd))]
    while True:
        keep=set(gates);bk=set(gates)
        for i in live-gates:
            if i in bd:
                ms={s for j,e,s in M[i] if j in live and (e==1 or (e==0 and j in bd))};R=full^B[i]
                if any(s&R==s and (R^s) in ms for s in ms):bk.add(i)
            ms={s for j,e,s in M[i] if j in live and not(i==j and e==-1)}
            if any(s&t==0 and (full^(s|t)) in ms for s in ms for t in ms):keep.add(i)
        keep|=bk;trace.append((len(keep),len(bk)))
        if keep==live and bk==bd:break
        assert keep<=live and bk<=bd;live=keep;bd=bk
    assert live==gates and bd==gates
    return len(S),sum(map(len,M)),trace


if __name__=='__main__':
    S,nca,raw=skeletons(5);assert len(S)==6
    print('10-cycle exact cover:',nca,raw,len(S),flush=True)
    print('12-cycle exact cover:',skeletons(6)[1:],len(skeletons(6)[0]),flush=True)
    for i,sk in enumerate(S):
        nodes,maxn,term=local_close(core(5,sk))
        print('case',i,sk,'nodes',nodes,'maxn',maxn,'terminal',len(term),flush=True)
        for h in term:
            convex_test(h)
            print('  convex',len(h),'ports',sum(len(v)==2 for v in h),profile_prune(h),flush=True)
    print('PASS: all-order 10-cycle exclusion',flush=True)
