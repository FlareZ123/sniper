#!/usr/bin/env python3
"""Independent exact graph-distance and move replay for the strong chains.

Small batches exercise all local cases (not a bad-stage proof). Full batches
exercise the quantitative obstruction. The manuscript proves arbitrary k.
"""
from collections import deque


def full_batches(k, n):
    batches = [0] * k
    future = 0
    for i in reversed(range(k)):
        batches[i] = 4 * future + 10
        future += 3 * n * batches[i]
    return batches


def graph(k, batches, completed, bad=False):
    n = max(k, 2)
    adj = [set() for _ in range(2*n)]
    modules = []
    owner = {}
    def edge(a, b):
        adj[a].add(b); adj[b].add(a)
    for a in range(n):
        for b in range(n, 2*n):
            edge(a,b)
    for i, count in enumerate(batches):
        for a in range(n):
            b = n + (a+i) % n
            for j in range(count):
                tri = tuple(range(len(adj),len(adj)+3))
                adj.extend([set(),set(),set()])
                for x in tri:
                    owner[x] = len(modules)
                p,q,r = tri
                edge(p,q);edge(p,r);edge(q,r)
                edge(p,a);edge(q,a);edge(r,b)
                if i < completed or (bad and i == completed):
                    edge(p,b);edge(q,b);edge(r,a)
                if i < completed and j % 2:
                    edge(p-3,p)
                modules.append((i,a,b,tri,j))
    return n,adj,modules,owner


def distances(adj,t):
    d = [-1]*len(adj);d[t]=0
    q = deque([t])
    while q:
        x=q.popleft()
        for y in adj[x]:
            if d[y]<0:
                d[y]=d[x]+1;q.append(y)
    assert min(d)>=0
    return d


def good_replay(k,batches,completed,targets=None):
    n,adj,mods,owner=graph(k,batches,completed)
    if targets is None:
        targets=range(len(adj))
    for t in targets:
        d=distances(adj,t)
        state=[1]*len(adj)
        covered={t}
        def group(root,*others):
            assert root not in covered and all(x not in covered for x in others)
            assert len(set((root,)+others))==1+len(others)
            for x in others:
                assert x in adj[root] and state[x]==1 and state[root]>0
                state[root]+=state[x];state[x]=0
            assert d[root]==state[root]
            state[t]+=state[root];state[root]=0
            covered.update((root,)+others)
        # Core groups.
        A=list(range(n));B=list(range(n,2*n))
        if t<2*n:
            if t in B: A,B=B,A
            A.remove(t)
            for a,b in zip(A,B):group(a,b)
            group(B[-1])
        else:
            _,a,b,tri,_=mods[owner[t]]
            near=[v for v in (a,b) if v in adj[t]]
            if len(near)==2:
                group(a);group(b);A.remove(a);B.remove(b)
                for x,y in zip(A,B):group(x,y)
            else:
                x=near[0]
                if x in B:A,B=B,A
                A.remove(x);group(x)
                group(A.pop(),B.pop(),B.pop())
                for a,b in zip(A,B):group(b,a)
        # Pending triangles and pairs of repaired triangles.
        for idx,(i,a,b,tri,j) in enumerate(mods):
            p,q,r=tri
            if i>=completed:
                if t in tri:
                    for v in tri:
                        if v!=t:group(v)
                elif t in (a,b):
                    far=[v for v in tri if d[v]==2]
                    near=[v for v in tri if d[v]==1]
                    if len(far)==1:
                        group(far[0],near.pop());group(near[0])
                    else:
                        assert len(far)==2 and len(near)==1
                        group(*far);group(near[0])
                else:
                    root=next(v for v in tri if d[v]==3)
                    group(root,*(v for v in tri if v!=root))
            elif j%2==0:
                other=mods[idx+1][3]
                x,y,z=other
                if t in tri or t in other:
                    P,Q=tri,other
                    if t in Q:P,Q=Q,P
                    p=P[0];q=Q[0]
                    if t==p:
                        group(q);group(*Q[1:]);group(P[1]);group(P[2])
                    else:
                        group(q,p);group(*Q[1:])
                        group(next(v for v in P if v not in (p,t)))
                else:
                    assert len({d[v] for v in tri+other})==1
                    dist=d[p]
                    if dist==1:
                        for v in tri+other:group(v)
                    elif dist==2:
                        group(p,x);group(q,r);group(y,z)
                    elif dist==3:
                        group(*tri);group(*other)
                    else:raise AssertionError((k,completed,t,dist))
        assert len(covered)==len(adj) and state[t]==len(adj) and sum(state)==len(adj)
    return len(targets)


def representatives(k,batches,completed,bad=False):
    n,adj,mods,owner=graph(k,batches,completed,bad)
    # Symmetry is not needed for the theorem. Exercise every core and all
    # triangle positions for one representative of each stage/pair/parity.
    return list(range(2*n))+[v for i,a,b,tri,j in mods if j<2 for v in tri]


def bad_check(k,batches,i,targets=None):
    n,adj,mods,owner=graph(k,batches,i,True)
    F=3*n*sum(batches[i+1:]);count=batches[i]
    assert count%2==0 and count-1>4*(2+F)
    if targets is None:targets=range(len(adj))
    for t in targets:
        d=distances(adj,t)
        assert max(d)<=4 and max(d[:2*n])<=3
        assert sum(x==4 for x in d)<=F
        for stage,a,b,tri,j in mods:
            if stage<=i:assert max(d[x] for x in tri)<=3
        if t<2*n:
            a=next(a for a in range(n) if t not in (a,n+(a+i)%n))
        else:
            hub=next(x for x in adj[t] if x<2*n)
            a=hub if hub<n else (hub-n-i)%n
        b=n+(a+i)%n
        selected=[tri for stage,u,v,tri,j in mods if stage==i and u==a and t not in tri]
        assert len(selected)>=count-1
        for tri in selected:
            assert all(d[x]==2 and adj[x]-set(tri)=={a,b} for x in tri)
        assert len(selected)>4*(2+F)
    return len(targets)


if __name__=='__main__':
    small=0
    for k in range(1,6):
        for batches in ([2]*k,[4]*k):
            for completed in range(k+1):
                small+=good_replay(k,batches,completed)
    print('small-batch all-target successful plays:',small)
    for k in (1,2):
        n=max(k,2);batches=full_batches(k,n)
        good=bad=0
        for completed in range(k+1):
            targets=None if k==1 else representatives(k,batches,completed)
            good+=good_replay(k,batches,completed,targets)
            if completed<k:
                targets=None if k==1 else representatives(k,batches,completed,True)
                bad+=bad_check(k,batches,completed,targets)
        print('full batches:',batches,'vertices:',2*n+3*n*sum(batches),'good plays:',good,'bad metric audits:',bad)
