"""Pentagon blowup/flip identities and low-link enumeration diagnostics."""
from itertools import combinations as C
from collections import defaultdict, Counter
import random
from check_a4_structure_agent24 import rankcols

def data(n,E):
    E={tuple(sorted(e)) for e in E};N=[set() for _ in range(n)]
    for i,j in E:N[i].add(j);N[j].add(i)
    assert all(not N[i]&N[j] for i,j in E)
    P=[];F=[]
    for Q in C(range(n),4):
        if sorted(len(N[i]&set(Q)) for i in Q)==[1,1,2,2]:F.append(Q)
    for S in C(range(n),5):
        if all(len(N[i]&set(S))==2 for i in S):P.append(S)
    return N,P,F

def subnull(P,F,S):
    S=set(S);p=[Q for Q in P if S<=set(Q)];f=[Q for Q in F if S<=set(Q)]
    idx={Q:i for i,Q in enumerate(f)}
    cols=[{idx[R]:1 for R in C(Q,4) if R in idx} for Q in p]
    return len(p)-rankcols(len(f),cols,2)

def blowup(E,a):
    labels=[i for i,x in enumerate(a) for _ in range(x)]
    E={tuple(sorted(e)) for e in E}
    return len(labels),[(i,j) for i,j in C(range(len(labels)),2) if tuple(sorted((labels[i],labels[j]))) in E]

def polynomial(n,E,a):
    N,P,F=data(n,E);out=0
    for k in range(min(n,5)+1):
        for S in C(range(n),k):
            mult=1
            for i in S:mult*=a[i]-1
            if mult:out+=mult*subnull(P,F,S)
    return out

def flip(n,E):
    N,P,F=data(n,E);assert all(len(N[i]&N[j])<=2 for i,j in C(range(n),2))
    panels=defaultdict(list)
    for i,S in enumerate(P):
        for Q in C(S,4):panels[Q].append(i)
    adj=[[] for _ in P];boundary=set()
    for ids in panels.values():
        assert len(ids)<=2
        if len(ids)==1:boundary.add(ids[0])
        else:
            i,j=ids;adj[i].append(j);adj[j].append(i)
    unseen=set(range(len(P)));closed=0
    while unseen:
        q=[unseen.pop()];b=False
        for i in q:
            b|=i in boundary
            for j in adj[i]:
                if j in unseen:unseen.remove(j);q.append(j)
        closed+=not b
    assert closed==subnull(P,F,())
    return len(P),closed

def link_enum():
    stats=Counter()
    for n in range(3,7):
        ts=list(C(range(n),3))
        for k in range(1,min(6,len(ts))+1):
            for T in C(ts,k):
                if set().union(*map(set,T))!=set(range(n)):continue
                edge=Counter(e for t in T for e in C(t,2))
                if min(edge.values())<2:continue
                assert set(edge.values())=={2}
                assert (n,k) in [(4,4),(5,6)]
                stats[n,k]+=1
    assert stats=={(4,4):1,(5,6):10}
    return stats

if __name__=='__main__':
    import networkx as nx
    rng=random.Random(24);cnt=0;flipcnt=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<1 or any(nx.triangles(G).values()):continue
        E=list(G.edges());N,P,F=data(n,E)
        if all(len(N[i]&N[j])<=2 for i,j in C(range(n),2)):
            flip(n,E);flipcnt+=1
        if P:
            for _ in range(3):
                a=[rng.choice([1,2]) for _ in range(n)]
                v,EE=blowup(E,a);NN,PP,FF=data(v,EE)
                assert polynomial(n,E,a)==subnull(PP,FF,());cnt+=1
    print('atlas blowups PASS',cnt,'flip PASS',flipcnt)
    for d in (4,5):
        S=[1<<i for i in range(d)]+[15]
        v=1<<d;E=[(i,i^s) for i in range(v) for s in S if i<i^s]
        cyc,p=flip(v,E);assert p==1<<(d-4)
        print('Cayley',d,'cycles',cyc,'closed',p)
    print('link enumeration',link_enum())
