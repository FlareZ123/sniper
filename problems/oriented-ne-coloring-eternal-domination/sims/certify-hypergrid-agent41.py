from itertools import product
from collections import defaultdict,deque,Counter

def neighbors(q,n):
    return [tuple((a+s)%m if j==i else a for j,(a,m) in enumerate(zip(q,n))) for i in range(len(n)) for s in (-1,1)]
def add(a,b,n):return tuple((x+y)%m for x,y,m in zip(a,b,n))
def mul(i,u,n):return tuple(i*x%m for x,m in zip(u,n))
def compact_slice(n=(20,20)):
    assert n==(20,20)
    Q={q for q in product(*(range(m) for m in n)) if (q[0]+2*q[1])%5==0}
    u=(1,2);v=(2,-1)
    rows=[[add(mul(i,u,n),mul(j,v,n),n) for i in range(20)] for j in range(4)]
    assert set(sum(rows,[]))==Q and len(Q)==80
    adj=defaultdict(set)
    def join(a,b):adj[a].add(b);adj[b].add(a)
    def cut(a,b):adj[a].remove(b);adj[b].remove(a)
    for row in rows:
        for i in range(20):join(row[i],row[(i+1)%20])
    for j in range(3):
        i=2*j;a,b=rows[j][i:i+2];c,d=rows[j+1][i:i+2]
        cut(a,b);cut(c,d);join(a,c);join(b,d)
    assert all(len(adj[q])==2 for q in Q)
    cycle=[min(Q)];last=None
    while True:
        nxt=min(adj[cycle[-1]]-{last})
        if nxt==cycle[0]:break
        assert nxt not in cycle
        last=cycle[-1];cycle.append(nxt)
    assert len(cycle)==len(Q)
    steps={u:[(0,1),(1,0),(0,1)],v:[(1,0),(0,-1),(1,0)]}
    for a,b in list(steps.items()):steps[tuple(-x for x in a)]=[tuple(-x for x in s) for s in b[::-1]]
    exp=[]
    for a,b in zip(cycle,cycle[1:]+cycle[:1]):
        step=next(k for k in steps if add(a,k,n)==b)
        q=a;exp.append(q)
        for d in steps[step][:2]:q=add(q,d,n);exp.append(q)
        assert add(q,steps[step][2],n)==b
    assert len(set(exp))==len(exp)==240
    conn=set(exp)-Q
    D={q:0 for q in conn};P={};todo=deque(sorted(conn))
    while todo:
        a=todo.popleft()
        for b in neighbors(a,n):
            if b not in Q and b not in D:D[b]=D[a]+1;P[b]=a;todo.append(b)
    assert set(D)==set(product(*(range(m) for m in n)))-Q
    return Q,exp,D,P

def certificate(L=12):
    n=(20,20);Q,cyc,D,P=compact_slice(n)
    V=set(product(range(L),range(20),range(20)))
    S={(t,*q) for t in range(L) for q in Q}|{(0,*q) for q in cyc}
    A=set()
    def arc(x,y):
        assert x in V and y in neighbors(x,(L,*n)) and (y,x) not in A
        A.add((x,y))
    for q in Q:
        for t in range(L):arc((t,*q),((t+1)%L,*q))
    for q,q1 in zip(cyc,cyc[1:]+cyc[:1]):arc((0,*q),(0,*q1))
    parent={};rank={}
    for x in sorted(V-S):
        t,*q=x;q=tuple(q)
        qc=[z for z in neighbors(q,n) if z in Q];assert len(qc)==1
        arc((t,*qc[0]),x)
        rank[x]=min(t,L-t)+D[q]
        if t==0:y=(0,*P[q])
        elif t<=L//2:y=(t-1,*q)
        else:y=((t+1)%L,*q)
        arc(x,y);parent[x]=y
    r=max(rank.values())
    assert all(rank[x]==rank.get(parent[x],0)+1 for x in parent)
    for rev in (0,1):
        adj=defaultdict(set)
        for a,b in A:
            if a in S and b in S:adj[(a,b)[rev]].add((b,a)[rev])
        R={min(S)};todo=deque(R)
        while todo:
            for b in adj[todo.popleft()]-R:R.add(b);todo.append(b)
        assert R==S
    print('cross-section',len(Q),len(cyc)-len(Q),Counter(D.values()))
    print('grid',len(V),'core',len(S),'rank',r,'guards',len(S)+r,'claimed',len(V)//4)
    assert len(S)+r<len(V)//4
    print('certificate verified')
if __name__=='__main__':certificate()
