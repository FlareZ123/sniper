"""Exact regression for the odd parity-split marked-core inequality.

Run: python3 odd-parity-split-agent37.py
No external dependencies. The analytic proof is not based on this census.
"""
from collections import deque
from random import Random

def strip(edges, s, t, Q):
    s, t = list(s), list(t)
    core = [set() for _ in s]
    for a,b in edges:
        core[a].add(b); core[b].add(a)
    alive = set(range(len(s)))
    while True:
        for x in sorted(alive):
            if s[x]+t[x] or len(core[x]) != 1:
                continue
            path = [x]
            a,b = x,next(iter(core[x]))
            while len(path)<Q-1 and s[b]+t[b]==0 and len(core[b])==2:
                path.append(b)
                a,b=b,next(v for v in core[b] if v!=a)
            if len(path)==Q-1:
                t[b]+=1
                for v in path:
                    alive.remove(v)
                    for w in list(core[v]):
                        core[w].remove(v)
                    core[v].clear()
                break
        else:
            break
    ids=sorted(alive); ix={v:i for i,v in enumerate(ids)}
    return [(ix[v],ix[w]) for v in ids for w in core[v] if v<w], \
        [s[v] for v in ids], [t[v] for v in ids]

def decorate(edges,s,t,Q):
    adj=[[] for _ in s]
    def edge(a,b):
        adj[a].append(b); adj[b].append(a)
    for a,b in edges:
        edge(a,b)
    for h in range(len(s)):
        for length,count in ((Q,s[h]),(Q-1,t[h])):
            for _ in range(count):
                v=h
                for _ in range(length):
                    w=len(adj); adj.append([]); edge(v,w); v=w
    return adj

def distances(adj):
    D=[]
    for root in range(len(adj)):
        row=[-1]*len(adj); row[root]=0; todo=deque([root])
        while todo:
            v=todo.popleft()
            for w in adj[v]:
                if row[w]<0:
                    row[w]=row[v]+1; todo.append(w)
        D.append(row)
    return D

def exact_gamma(adj,p,d):
    # nearest selected and deepest still undominated, relative to root.
    def visit(v,parent):
        states={(0,-1):1,(d+1,0):0}
        for w in adj[v]:
            if w==parent: continue
            child=visit(w,v); nxt={}
            for (a,b),cost in states.items():
                for (c,e),other in child.items():
                    c=min(d+1,c+1); e=e+1 if e>=0 else -1
                    if a+c<=p: continue
                    r=max(b if b>=0 and b+c>d else -1,
                          e if e>=0 and e+a>d else -1)
                    if r>=d: continue
                    key=(min(a,c),r)
                    nxt[key]=min(nxt.get(key,len(adj)+1),cost+other)
            states=nxt
        return states
    return min(cost for (a,b),cost in visit(0,-1).items() if b==-1)

def check(edges,s,t,B,d,rng,provided=()):
    Q=d-B+1; p=2*B+1
    edges,s,t=strip(edges,s,t,Q)
    adj=decorate(edges,s,t,Q); D=distances(adj)
    hubs=[h for h in range(len(s)) if s[h]+t[h]]
    H=sum(x>0 for x in s)
    tau=[t[h]-(s[h]==0 and t[h]>0) for h in range(len(s))]
    T=sum(tau); delta=len(adj)-Q*exact_gamma(adj,p,d)
    cand=[v for v in range(len(adj)) if any(D[v][h]<=B for h in hubs)]
    def stats(X,pi=None):
        A=P=R=F=G=0
        for h in hubs:
            r=min((D[v][h] for v in X),default=10**9)
            if r<=B-1: A+=s[h]
            if r<=B: P+=tau[h]
            elif r==B+1: R+=tau[h]
            else:
                F+=tau[h]
                if (D[0][h]+B)%2==pi: G+=tau[h]
        E=Q*len(X)+3*max(0,len(X)-1)
        return A,P,R,F,G,E
    Xs=[[]]+[list(x) for x in provided]
    for _ in range(10):
        X=[]
        for v in rng.sample(cand,len(cand)):
            if rng.randrange(3)==0 and all(D[v][x]>=p+1 for x in X):
                X.append(v)
        Xs.append(X)
    minslack=10**30; ringcases=mixedcases=0
    for X in Xs:
        assert all(v in cand for v in X)
        assert all(D[v][w]>=p+1 for i,v in enumerate(X) for w in X[:i])
        A,P,R,F,_,E=stats(X)
        assert P+R+F==T
        assert 2*(delta-H)>=2*(Q*A+Q*P-T-E)+Q*F
        split=[stats([v for v in X if D[0][v]%2==pi],pi) for pi in range(2)]
        for a,b,r,f,g,e in split:
            assert delta-H>=Q*a+Q*b+(Q-1)*g-T-e
        assert sum(z[0] for z in split)==A
        assert sum(z[1] for z in split)==P
        assert sum(z[4] for z in split)>=R+F
        E2=sum(z[5] for z in split)
        # Exact denominator-cleared combined inequality, retaining P,F.
        rhs=2*Q*(Q-2)*A+2*(Q*Q-3*Q+1)*P+Q*(Q-3)*F-2*(Q-3)*E-2*E2
        slack=2*(Q-1)*(delta-H)-rhs
        assert slack>=0,(B,d,edges,s,t,X,delta,slack)
        # Convenient bound using E <= (Q+3)m and E2 <= (Q+3)m.
        assert (Q-1)*(delta-H)>=(Q-2)*(Q*A-(Q+3)*len(X))
        minslack=min(minslack,slack)
        ringcases+=R>0
        mixedcases+=bool(X) and len({D[0][v]%2 for v in X})==2
    return len(adj),len(Xs),minslack,ringcases,mixedcases

def main():
    rng=Random(0x3718C0DE)
    total=trees=maxn=ring=mixed=0; slack=10**30
    for B in range(2,7):
        for d in (2*B+1,2*B+2,2*B+4):
            for _ in range(60):
                n=rng.randrange(2,19)
                edges=[(v,rng.randrange(v)) for v in range(1,n)]
                s=[rng.randrange(1,5) if rng.random()<.30 else 0 for _ in range(n)]
                t=[rng.randrange(1,6) if rng.random()<.40 else 0 for _ in range(n)]
                s[rng.randrange(n)]+=1
                N,k,z,r,m=check(edges,s,t,B,d,rng)
                total+=k; trees+=1; maxn=max(maxn,N); slack=min(slack,z); ring+=r; mixed+=m
    print(dict(trees=trees,packings=total,max_order=maxn,
               min_cleared_slack=slack,positive_ring_cases=ring,mixed_parity_cases=mixed))
if __name__=="__main__":
    main()
