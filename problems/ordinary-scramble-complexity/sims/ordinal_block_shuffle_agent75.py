#!/usr/bin/env python3
"""Exact local diagnostics for ordinal block shuffles and cactus master blocks."""
from itertools import product, combinations
from collections import defaultdict, deque
from random import Random
import json

def compositions(n):
    if n==0: yield ();return
    for a in range(1,n+1):
        for b in compositions(n-a):yield (a,)+b

def spans(s):
    out=[]; k=0
    for x in s:out.append(tuple(range(k,k+x)));k+=x
    return out

def all_monotone(p,q):
    P,Q=spans(p),spans(q);m=sum(q)
    rowmasks=[z for z in range(1<<m) if all(not(z>>y&1) or (z>>yy&1) for i in range(len(Q)) for y in Q[i] for j in range(i+1,len(Q)) for yy in Q[j])]
    def rec(k,lower,rows):
        if k==len(P):yield tuple(rows);return
        choices=[z for z in rowmasks if z&lower==lower]
        for new in product(choices,repeat=len(P[k])):
            u=lower
            for z in new:u|=z
            yield from rec(k+1,u,rows+list(new))
    yield from rec(0,0,[])

def check_path(p,q,F):
    P,Q=spans(p),spans(q);u,v=len(P),len(Q)
    def values(i,j):return [bool(F[x]>>y&1) for x in P[i] for y in Q[j]]
    L=[next((j+1 for j in range(v) if any(values(i,j))),v+1) for i in range(u)]
    U=[next((j+1 for j in range(v) if all(values(i,j))),v+1) for i in range(u)]
    assert all(U[i+1]<=L[i]+1 for i in range(u-1))
    b=[max(1,U[i+1]-1) for i in range(u-1)]+[1];a=[v]+b[:-1]
    path=[(i,j-1) for i in range(u) for j in range(a[i],b[i]-1,-1)]
    assert len(path)==u+v-1 and path[0]==(0,v-1) and path[-1]==(u-1,0)
    assert all((ii-i,j-jj) in ((1,0),(0,1)) for (i,j),(ii,jj) in zip(path,path[1:]))
    order=[('P',0),('Q',v-1)]
    for (i,j),(ii,jj) in zip(path,path[1:]):order.append(('P',ii) if ii!=i else ('Q',jj))
    pos={x:i for i,x in enumerate(order)};visited=set(path)
    # Independently derive visited pairs by last-incidence-block at each event.
    active={};vv=set()
    for kind,k in order:
        active[kind]=k
        if len(active)==2:vv.add((active['P'],active['Q']))
    assert vv==visited
    for i in range(u):
        for j in range(v):
            if (i,j) not in visited:
                z=pos['Q',j]<pos['P',i]
                assert all(x==z for x in values(i,j))
    return len(path)

def path_test():
    cases=cells=0
    for n,m in product(range(1,5),repeat=2):
        for p,q in product(compositions(n),compositions(m)):
            for f in all_monotone(p,q):cases+=1;cells+=check_path(p,q,f)
    return cases,cells

def terminal_tight(S,n,adj,T):
    full=(1<<n)-1
    for X in (S,full^S):
        rem=X
        while rem:
            start=rem&-rem;reached=start;old=0
            while reached!=old:
                old=reached;todo=reached
                while todo:
                    bit=todo&-todo;todo-=bit;reached|=adj[bit.bit_length()-1]&X
            if not(reached&T):return False
            rem&=~reached
    return True

def random_cactus_test():
    rng=Random(750154);cuts=checks=networks=0
    for _ in range(200):
        n=1;E=[];cycle=set();b=0
        while n<10 and rng.random()<.85:
            x=rng.randrange(n);k=rng.choice([1,1,2,3]);k=min(k,10-n)
            if k==1 and rng.random()<.5:
                E.append((x,n,b));n+=1
            else:
                C=[x]+list(range(n,n+k));n+=k;cycle.add(b)
                E.extend((u,v,b) for u,v in zip(C,C[1:]+C[:1]))
            b+=1
        if n<2:continue
        networks+=1;p=min(n,rng.randint(2,4));T=sum(1<<i for i in rng.sample(range(n),p));adj=[0]*n
        for u,v,bb in E:adj[u]|=1<<v;adj[v]|=1<<u
        F=[]
        for S in range(1,(1<<n)-1):
            cross=[bb for u,v,bb in E if ((S>>u)^(S>>v))&1]
            if len(cross)!=2 or not terminal_tight(S,n,adj,T):continue
            active=cross[0] if cross[0]==cross[1] and cross[0] in cycle else None
            if active is not None:F.append((S,S&T,active))
            cuts+=1
        for (S,A,i),(U,B,j) in combinations(F,2):
            if i==j or A&B not in (A,B):continue
            assert S&U in (S,U);checks+=1
    return networks,cuts,checks

def diamond_test(N):
    # A reduced serial chain: each of the two arcs is a triangle with unit attachments.
    E=[];ends=list(range(N+1));n=N+1;tri=[]
    for i in range(N):
        Z=[]
        for _ in range(2):
            a,b,c=range(n,n+3);n+=3;Z.append({a,b,c})
            E.extend([(i,a),(a,b),(b,c),(c,a),(b,i+1)])
        tri.append(Z)
    expected=set()
    prefix=set()
    for i in range(N):
        prefix.add(i)
        for sel in range(4):
            S=set(prefix)
            for j in range(2):
                if sel>>j&1:S|=tri[i][j]
            expected.add(sum(1<<v for v in S))
        prefix|=tri[i][0]|tri[i][1]
    adj=[0]*n
    for u,v in E:adj[u]|=1<<v;adj[v]|=1<<u
    T=1|(1<<N);actual=set()
    for S in range(1,1<<n):
        if not(S&1) or S>>N&1:continue
        if sum(((S>>u)^(S>>v))&1 for u,v in E)==2 and terminal_tight(S,n,adj,T):actual.add(S)
    assert actual==expected and len(actual)==4*N
    comps=[];todo=set(actual)
    while todo:
        root=todo.pop();C={root};q=[root]
        for a in q:
            for b in list(todo):
                if a&b not in (a,b):todo.remove(b);C.add(b);q.append(b)
        comps.append(C)
    assert sorted(map(len,comps))==[1]*(2*N)+[2]*N
    return len(actual)

def schedule_test(N,L):
    n=N+1;E=[];paths=[]
    for i in range(N):
        pair=[]
        for mod in (i,i+1):
            P=[i]+list(range(n,n+L))+[i+1];n+=L;pair.append(P)
            E.extend((u,v,mod) for u,v in zip(P,P[1:]))
        paths.append(pair)
    adj=[0]*n
    for u,v,mod in E:adj[u]|=1<<v;adj[v]|=1<<u
    observed=defaultdict(set)
    for S in range(1,1<<n):
        if not(S&1) or S>>N&1:continue
        cross=[mod for u,v,mod in E if ((S>>u)^(S>>v))&1]
        if len(cross)>=3 or not terminal_tight(S,n,adj,1|(1<<N)):continue
        observed[tuple(sorted(cross))].add(S)
    expected={};prefix=set()
    for i in range(N):
        prefix.add(i);A,B=paths[i]
        expected[i,i+1]={sum(1<<v for v in prefix|set(A[:j])|set(B[:k])) for j,k in product(range(1,L+2),repeat=2)}
        prefix|=set(A)|set(B)
    assert dict(observed)==expected
    # Alternating master signs give an acyclic directed path on slices.
    Eprec=[(i-1,i) if i%2==0 else (i,i-1) for i in range(1,N)]
    indeg=[0]*N;out=[[] for _ in range(N)]
    for a,b in Eprec:out[a].append(b);indeg[b]+=1
    q=deque(i for i in range(N) if not indeg[i]);order=[]
    while q:
        a=q.popleft();order.append(a)
        for b in out[a]:
            indeg[b]-=1
            if not indeg[b]:q.append(b)
    assert len(order)==N
    return sum(map(len,observed.values()))

if __name__=='__main__':
    p,c=path_test();n,cu,co=random_cactus_test()
    print(json.dumps({'ordinal_functions':p,'visited_cells':c,'cacti':n,'capacity_two_cuts':cu,'nested_trace_comparisons':co,'diamond_local_cuts':[diamond_test(N) for N in (1,2)],'schedule_bonds':[schedule_test(N,L) for N,L in ((2,1),(3,1),(4,1),(3,2))]},indent=2))
