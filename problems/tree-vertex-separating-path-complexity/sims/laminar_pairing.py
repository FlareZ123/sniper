"""Laminar multi-group stitching. Each group has numbered stubs and a laminar family of nonzero bitmasks."""
from collections import defaultdict

def profile(d,F):
    D=sum(1<<j for j in range(d) if 1<<j in F)
    U=((1<<d)-1)^D
    return d,D.bit_count(),int(((1<<d)-1) in F),int(D in F),int(U in F)

def obstruction(P):
    S=sum(p[0] for p in P)
    if S%2:return 'parity'
    H=S//2;M=sum(p[1] for p in P)
    if max((p[0] for p in P),default=0)>H or M>H:return 'marked-degree'
    if H and sum(p[0]==H and p[2] for p in P)>=2:return 'full'
    if M<H:return None
    for i,A in enumerate(P):
        d,a,full,mark,un=A;u=d-a
        for j,B in enumerate(P):
            if i==j:continue
            e,b,full2,mark2,un2=B;v=e-b
            if a<2 or a!=v or not mark or not un2:continue
            Pout=H-a-b;Qout=H-u-v
            if Pout==0 or Qout==0:return 'forced-oriented'
            if Pout==Qout==1 and b>=2 and b==u and mark2 and un:return 'two-oriented'
    return None

def marked(s,F):return (1<<s[1]) in F[s[0]]

def collisions(E,F):
    adj=defaultdict(dict)
    for a,b in E:adj[a[0]][a[1]]=b;adj[b[0]][b[1]]=a
    ans=[]
    for i,Fi in enumerate(F):
        for A in Fi:
            if A.bit_count()<2:continue
            partners=[adj[i][j] for j in range(A.bit_length()) if A>>j&1]
            j=partners[0][0]
            if j<=i or any(p[0]!=j for p in partners):continue
            B=sum(1<<p[1] for p in partners)
            if B in F[j]:ans.append((i,A,j,B))
    return ans

def legal(a,b,F):return a[0]!=b[0] and not(marked(a,F) and marked(b,F))

def greedy_start(d,F):
    from heapq import heapify,heappop,heappush
    groups=[[(i,j) for j in range(k)] for i,k in enumerate(d)]
    marks=[[s for s in g if marked(s,F)] for g in groups]
    un=[[s for s in g if not marked(s,F)] for g in groups]
    M=sum(map(len,marks));H=sum(d)//2;R=H-M
    L=[max(0,len(g)-R) for g in un];U=[min(len(g),M-len(m)) for g,m in zip(un,marks)]
    assert sum(L)<=M<=sum(U) and all(l<=u for l,u in zip(L,U))
    x=L[:];left=M-sum(x)
    for i in range(len(x)):
        t=min(left,U[i]-x[i]);x[i]+=t;left-=t
    selected=[s for i,g in enumerate(un) for s in g[:x[i]]]
    edges=[]
    for g in marks:
        for a in g:
            j=next((j for j,b in enumerate(selected) if a[0]!=b[0]),None)
            if j is not None:edges.append((a,selected.pop(j)));continue
            b=selected.pop()
            j=next(j for j,(c,t) in enumerate(edges) if c[0]!=a[0] and t[0]!=a[0])
            c,t=edges[j];edges[j]=(c,b);edges.append((a,t))
    un=[g[x[i]:] for i,g in enumerate(un)];heap=[(-len(g),i) for i,g in enumerate(un) if g];heapify(heap)
    while heap:
        _,i=heappop(heap);_,j=heappop(heap);edges.append((un[i].pop(),un[j].pop()))
        for k in (i,j):
            if un[k]:heappush(heap,(-len(un[k]),k))
    assert len(edges)==H and all(legal(a,b,F) for a,b in edges)
    return edges

def cluster_edges(E,C):
    i,A,j,B=C
    return [t for t,(a,b) in enumerate(E) if (a[0]==i and A>>a[1]&1) or (b[0]==i and A>>b[1]&1)]

def two_switch(E,C,F,force_edge=None):
    inside=cluster_edges(E,C);S=set(inside)
    for i in inside:
        if force_edge is not None and i!=force_edge:continue
        a,b=E[i]
        for j,(c,d) in enumerate(E):
            if j in S:continue
            for u,v in ((c,d),(d,c)):
                if legal(a,u,F) and legal(b,v,F):
                    E[i]=(a,u);E[j]=(b,v);return True
    return False

def witness(d,F):
    P=[profile(k,f) for k,f in zip(d,F)]
    if obstruction(P):return None
    E=greedy_start(d,F)
    while (old:=collisions(E,F)):
        C=old[0]
        if two_switch(E,C,F):
            assert set(collisions(E,F))<set(old);continue
        A,X,B,Y=C
        ins=cluster_edges(E,C);i=ins[0];a,b=E[i]
        if a[0]!=A:a,b=b,a
        if not marked(a,F):A,B=B,A;X,Y=Y,X;a,b=b,a
        assert marked(a,F) and not marked(b,F)
        def oriented(e):
            c,t=e
            return (c,t) if marked(c,F) else (t,c)
        j=next(j for j,e in enumerate(E) if (p:=oriented(e))[0][0]==B and p[1][0] not in (A,B))
        l=next(j for j,e in enumerate(E) if (p:=oriented(e))[0][0] not in (A,B) and p[1][0]==A)
        c,z=oriented(E[j]);w,t=oriented(E[l])
        E[i]=(a,z);E[j]=(c,t);E[l]=(w,b)
        new=set(collisions(E,F))-set(old)
        if new:
            biggest=max(new,key=lambda C:C[1].bit_count())
            assert j in cluster_edges(E,biggest)
            assert two_switch(E,biggest,F,force_edge=j)
        assert set(collisions(E,F))<set(old),(d,F,old,collisions(E,F))
    return E

def brute(d,F):
    """Independent exhaustive small-instance matching check."""
    def rec(S,E):
        if not S:return not collisions(E,F)
        a=S[0]
        for j,b in enumerate(S[1:],1):
            if legal(a,b,F) and rec(S[1:j]+S[j+1:],E+[(a,b)]):return True
        return False
    return rec([(i,j) for i,k in enumerate(d) for j in range(k)],[])
