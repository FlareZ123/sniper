"""Literal checker for the single distinguished quota path-coupling theorem.
Python 3 standard library. Optional full common-hole finish imports the earlier
mixed_repeat28.py from the same directory; --alignment-only checks its exact
preconditions and the proved budget instead. No finite search is used as proof.
"""
from collections import Counter, defaultdict, deque
from random import Random
import sys


class State:
    def __init__(self, rows, colors, cap, stats):
        self.B = [set(b) for b in rows]
        self.c, self.u, self.r, self.stats = colors, cap, len(rows[0]), stats
        self.log = []
        assert all(self.valid(b) for b in self.B)

    def red(self, a):
        return self.c[a] == 0

    def h(self, i):
        return sum(map(self.red, self.B[i]))

    def valid(self, b):
        h = sum(map(self.red, b))
        return len(b) == self.r and h <= self.u and (h > 0 or len({self.c[a] for a in b}) > 1)

    def swap(self, i, j, a, b):
        assert i != j and a in self.B[i] - self.B[j] and b in self.B[j] - self.B[i], (i,j,a,b,self.B)
        P, Q = (self.B[i] - {a}) | {b}, (self.B[j] - {b}) | {a}
        assert self.valid(P) and self.valid(Q), (i,j,a,b,self.B,P,Q)
        self.B[i], self.B[j] = P, Q
        self.log.append((i,j,a,b))


def diff_graph(X, Y, keep):
    """Row/actual-label bipartite graph. Row nodes (0,i), labels (1,a)."""
    G = defaultdict(list)
    for i, (x,y) in enumerate(zip(X,Y)):
        for a in sorted(x-y):
            if keep(a): G[(0,i)].append((1,a))
        for a in sorted(y-x):
            if keep(a): G[(1,a)].append((0,i))
    return G


def decompose(X,Y,keep):
    G = diff_graph(X,Y,keep)
    D = Counter()
    for v, ns in list(G.items()):
        D[v] += len(ns)
        for w in ns: D[w] -= 1
    dummy = (-1,-1)
    for v,d in D.items():
        if d:
            assert v[0] == 0
            if d > 0: G[dummy].extend([v]*d)
            else: G[v].extend([dummy]*(-d))
    cycles, paths = [], []
    while True:
        start = next((v for v,ns in G.items() if ns), None)
        if start is None: break
        seen, walk, v = {}, [], start
        while v not in seen:
            seen[v] = len(walk); walk.append(v)
            assert G[v]
            v = G[v][-1]
        C = walk[seen[v]:]
        for v in C: G[v].pop()
        if dummy in C:
            j = C.index(dummy); P = C[j+1:] + C[:j]
            assert len(P)%2 == 1 and P[0][0] == P[-1][0] == 0
            rows = [v[1] for v in P[::2]]; labels = [v[1] for v in P[1::2]]
            paths.append((rows,labels))
        else:
            j = next(j for j,v in enumerate(C) if v[0] == 0); C = C[j:]+C[:j]
            rows = [v[1] for v in C[::2]]; labels = [v[1] for v in C[1::2]]
            assert len(rows) == len(labels) >= 2
            cycles.append((rows,labels))
        assert len(set(rows)) == len(rows) and len(set(labels)) == len(labels)
    return cycles, paths


def star(S, I, A):
    """Exact rotation; nonpivot rows may occur twice with disjoint-color swaps."""
    L = len(A); p = I[0]
    assert L == len(I) >= 2 and len(set(A)) == L and p not in I[1:]
    old = [set(b) for b in S.B]
    rem, add = defaultdict(set), defaultdict(set)
    for j,i in enumerate(I):
        assert A[j] in old[i] and A[j-1] not in old[i]
        rem[i].add(A[j]); add[i].add(A[j-1])
    target = [(b-rem[i]) | add[i] for i,b in enumerate(old)]
    assert all(S.valid(b) for b in target)
    adj = defaultdict(list); deg = Counter({j:0 for j in range(1,L)})
    for j in range(1,L-1):
        a,b = (j+1,j) if A[j] in old[p] else (j,j+1)
        adj[a].append(b); deg[b] += 1
    Q = deque(j for j in range(1,L) if deg[j]==0); count=0
    while Q:
        j=Q.popleft(); S.swap(p,I[j],A[j-1],A[j]);count+=1
        for k in adj[j]:
            deg[k]-=1
            if deg[k]==0:Q.append(k)
    assert count==L-1 and S.B==target
    if any(a in old[p] for a in A[1:-1]): S.stats['present_internal']+=1
    if len(set(I))!=L: S.stats['overlapping_paths']+=1


def reverse(P):
    I,A=P;return I[::-1],A[::-1]


def transfer(S,P):
    I,A=P;p,q=I[0],I[-1]
    assert S.h(p)>S.h(q)
    b=next(b for b in sorted(S.B[q]-S.B[p]) if not S.red(b) and S.valid((S.B[p]-{A[0]})|{b}))
    star(S,I,A+[b]);S.stats['strict_path']+=1
    if len(A)>1:S.stats['long_red_path']+=1


def outside_path(X,Y,v,w,keep):
    G=diff_graph(X,Y,keep);start=(0,v);end=(0,w)
    Q=deque([start]);prev={start:None}
    while Q and end not in prev:
        a=Q.popleft()
        for b in G[a]:
            if b not in prev:prev[b]=a;Q.append(b)
    assert end in prev,(v,w,X,Y)
    P=[];a=end
    while a is not None:P.append(a);a=prev[a]
    P.reverse();return [a[1] for a in P[::2]],[a[1] for a in P[1::2]]


def agree_out(X,Y,v,red):
    return sum(sum(not red(a) for a in x&y) for i,(x,y) in enumerate(zip(X,Y)) if i!=v)


def coupled(S,T,P):
    I,A=P;w,v=I[0],I[-1]
    J,B=outside_path(S.B,T.B,v,w,lambda a:not S.red(a))
    old=agree_out(S.B,T.B,v,S.red)
    assert S.h(w)>=2 and all(S.h(i)>0 for i in set(I[1:-1]+J[1:-1]))
    star(S,I+J[1:-1],A+B)
    assert agree_out(S.B,T.B,v,S.red)==old+len(B)
    S.stats['coupled']+=1;S.stats['outside_path_edges']+=len(B)
    if len(B)>1:S.stats['long_outside_path']+=1
    return len(B)


def positive_rotation(S,I,A):
    s=len(A);assert s==len(I) and s>=2 and len(set(I))==len(set(A))==s
    if s==2:S.swap(I[0],I[1],A[0],A[1]);return
    j=next((j for j in range(s) if S.red(A[j])!=S.red(A[j-1])),0)
    I,A=I[j:]+I[:j],A[j:]+A[:j];p=I[0]
    head=(I[:2],A[:2]);tail=([p]+I[2:],A[1:])
    if A[1] in S.B[p]:positive_rotation(S,*tail);positive_rotation(S,*head)
    else:positive_rotation(S,*head);positive_rotation(S,*tail)
    assert all(S.h(i)>0 for i in I)


def positive_cycle(S,T):
    G=defaultdict(list);edges=[]
    for i,(x,y) in enumerate(zip(S.B,T.B)):
        for a in sorted(x-y):
            for b in sorted(y-x):
                h=S.h(i)-int(S.red(a))+int(S.red(b))
                if 1<=h<=S.u:G[a].append((b,i));edges.append((a,b,i))
    best=None
    for a,b,i in edges:
        Q=deque([b]);prev={b:None}
        while Q and a not in prev:
            x=Q.popleft()
            for y,j in G[x]:
                if y not in prev:prev[y]=(x,j);Q.append(y)
        if a in prev:
            P=[];x=a
            while x!=b:
                y,j=prev[x];P.append((y,x,j));x=y
            P.append((a,b,i))
            if best is None or len(P)<len(best):best=P
    assert best is not None
    I=[i for a,b,i in best];A=[a for a,b,i in best]
    assert len(set(I))==len(set(A))==len(I)
    assert all(A[j] in S.B[i] and A[j-1] not in S.B[i] for j,i in enumerate(I))
    return I,A


def route(X0,Y0,c,u,stats,alignment_only=False):
    X,Y=State(X0,c,u,stats),State(Y0,c,u,stats);r=X.r;k=len(X.B)
    assert Counter(a for b in X.B for a in b)==Counter(a for b in Y.B for a in b)
    if all(X.h(i)>0 and Y.h(i)>0 for i in range(k)):
        if u==1:
            for keep in (X.red,lambda a:not X.red(a)):
                C,P=decompose(X.B,Y.B,keep);assert not P
                for I,A in C:star(X,I,A)
        else:
            while X.B!=Y.B:
                I,A=positive_cycle(X,Y);positive_rotation(X,I,A)
        assert X.B==Y.B and len(X.log)<=r*(k-1)
        stats['all_positive']+=1;return
    v=next(i for i in range(k) if min(X.h(i),Y.h(i))==0)
    if X.h(v)<Y.h(v):X,Y=Y,X
    N=sum(X.h(i) for i in range(k));F=sum(sum(X.red(a) for a in x&y) for x,y in zip(X.B,Y.B));U=r*k-N
    C,P=decompose(X.B,Y.B,X.red)
    assert sum(len(A) for I,A in C+P)==N-F
    for I,A in C:star(X,I,A)
    c0=len(C);stats['red_cycles']+=c0
    rest=[]
    for path in P:
        I,A=path;i,j=I[0],I[-1]
        if v in (i,j):assert i==v;rest.append(path);continue
        assert v not in I
        if X.h(i)>X.h(j):transfer(X,path)
        else:assert Y.h(j)>Y.h(i);transfer(Y,reverse(path))
    while True:
        z=next((z for z,(I,A) in enumerate(rest) if X.h(v)>X.h(I[-1])),None)
        if z is None:break
        transfer(X,rest.pop(z));stats['outward']+=1
    m=len(rest);assert X.h(v)==m and Y.h(v)==0
    rem=Counter(I[-1] for I,A in rest)
    assert all(Y.h(w)-X.h(w)==n and X.h(w)>=m for w,n in rem.items())
    assert all(X.h(i)==Y.h(i) for i in range(k) if i!=v and i not in rem)
    T=0;use_coupling=m>0 and all(X.h(i)>0 for i in range(k))
    if use_coupling:
        stats['coupled_cases']+=1;stats['max_inward']=max(stats['max_inward'],m)
        for path in rest:T+=coupled(Y,X,reverse(path))
    else:
        stats['common_hole_cases']+=1
        for path in rest:transfer(Y,reverse(path))
    assert all({a for a in x if X.red(a)}=={a for a in y if X.red(a)} for x,y in zip(X.B,Y.B))
    assert len(X.log)+len(Y.log)==N-F-c0+(T-m if use_coupling else 0)
    if use_coupling:
        assert agree_out(Y.B,X.B,v,X.red)>=T
        W=sum(len(x-y) for x,y in zip(X.B,Y.B));d=len(X.B[v]-Y.B[v]);assert W-d<=U-r+m-T
        C,P=decompose(Y.B,X.B,lambda a:not X.red(a));assert not P
        for I,A in C:star(Y,I,A)
        assert X.B==Y.B and len(X.log)+len(Y.log)<=r*(k-1)-F-c0
    else:
        h=[X.h(i) for i in range(k)];assert min(h)==0
        outsideX=[{a for a in b if not X.red(a)} for b in X.B];outsideY=[{a for a in b if not X.red(a)} for b in Y.B]
        assert sum(map(len,outsideX))==U and max(map(len,outsideX))==r
        assert list(map(len,outsideX))==list(map(len,outsideY))
        assert Counter(a for b in outsideX for a in b)==Counter(a for b in outsideY for a in b)
        if not alignment_only:
            from mixed_repeat28 import Mixed
            work=Mixed(outsideY,[n>0 for n in h],c);work.route(outsideX)
            for i,j,a,b in work.swaps:Y.swap(i,j,a,b)
            assert X.B==Y.B and len(X.log)+len(Y.log)<=r*(k-1)-F-c0
        else:
            assert len(X.log)+len(Y.log)+U-r<=r*(k-1)-F-c0


def random_pair(r,u,k,rng):
    c={a:a//(r+1) for a in range((r+1)*rng.randint(3,5))};X=[]
    def valid(b):
        h=sum(c[a]==0 for a in b)
        return h<=u and (h>0 or len({c[a] for a in b})>=2)
    for _ in range(k):
        h=rng.randint(0,u)
        while True:
            b=set(rng.sample([a for a in c if c[a]==0],h)+rng.sample([a for a in c if c[a]!=0],r-h))
            if valid(b):break
        X.append(b)
    Y=[set(b) for b in X]
    for _ in range(45):
        i,j=rng.sample(range(k),2);a=rng.choice(sorted(Y[i]));b=rng.choice(sorted(Y[j]))
        if a in Y[j] or b in Y[i]:continue
        P,Q=(Y[i]-{a})|{b},(Y[j]-{b})|{a}
        if valid(P) and valid(Q):Y[i],Y[j]=P,Q
    return X,Y,c


def forced(r,u,shared=True,repeat=True):
    """u red paths with baseline u-1 leaves. Exactly u-1 inward couplings.
    Red/outside paths share internal rows when shared; optional repeated anchors.
    """
    k=1+u*(2 if shared else 3);X=[set() for _ in range(k)];Y=[set() for _ in range(k)];c={};a=0
    def new(col):
        nonlocal a
        b=a;c[b]=col;a+=1;return b
    for j in range(u):
        w=1+j;z=1+u+j;z2=z if shared else 1+2*u+j
        # red path root -> z -> w
        x,y=new(0),new(0);X[0].add(x);Y[z].add(x);X[z].add(y);Y[w].add(y)
        # outside path w -> z2 -> root
        x,y=new(1+j%2),new(2-j%2);X[w].add(x);Y[z2].add(x);X[z2].add(y);Y[0].add(y)
        for _ in range(u-1):
            b=new(0);X[w].add(b);Y[w].add(b)
        if not shared:
            b=new(0);X[z2].add(b);Y[z2].add(b)
    repeated=[new(3),new(4)]
    for i in range(k):
        assert len(X[i])==len(Y[i])
        while len(X[i])<r:
            b=next((b for b in repeated if b not in X[i]|Y[i]),None) if repeat else None
            if b is None:b=new(3+i%2)
            X[i].add(b);Y[i].add(b)
    return X,Y,c


def main():
    rng=Random(281207);stats=Counter();cases=0;only='--alignment-only' in sys.argv
    for r in range(3,11):
        for u in range(1,r):
            for _ in range(250):
                k=rng.randint(2,10);X,Y,c=random_pair(r,u,k,rng);route(X,Y,c,u,stats,only);cases+=1
            for shared in (False,True):
                for repeat in (False,True):
                    X,Y,c=forced(r,u,shared,repeat);before=stats['coupled'];route(X,Y,c,u,stats,only);cases+=1
                    assert stats['coupled']-before==u-1
    print('PASS',cases,'alignment-only' if only else 'full literal paths',dict(sorted(stats.items())))

if __name__=='__main__':main()
