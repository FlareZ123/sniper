#!/usr/bin/env python3
"""Independent exact checks for weighted residual Hall rows.

The DP enumerates all feasible per-source b-matching allocations on small
bipartite graphs. It independently checks both the transversal-polymatroid
greedy loads and the integer-rounded heterogeneous residual inequality.
"""
import random


def dp_rank(adj, nb, q, p):
    states={(0,)*nb}
    for neighbors in adj:
        allocations=[]
        def rec(k,rem,a):
            if k==len(neighbors):
                allocations.append(tuple(a));return
            j=neighbors[k]
            for z in range(min(p,rem)+1):
                a[j]=z;rec(k+1,rem-z,a)
            a[j]=0
        rec(0,q,[0]*nb)
        nxt=set()
        for loads in states:
            for a in allocations:
                b=tuple(loads[j]+a[j] for j in range(nb))
                if all(v<=p for v in b):nxt.add(b)
        states=nxt
    return max((sum(x) for x in states),default=0)


def dp_weighted(adj,caps,nb,q,p):
    states={(0,)*nb:(0,())}
    for i,neighbors in enumerate(adj):
        allocations=[]
        def rec(k,rem,a):
            if k==len(neighbors):
                allocations.append(tuple(a));return
            j=neighbors[k]
            for z in range(min(p,rem)+1):
                a[j]=z;rec(k+1,rem-z,a)
            a[j]=0
        rec(0,q,[0]*nb)
        nxt={}
        for loads,(score,used) in states.items():
            for a in allocations:
                b=tuple(loads[j]+a[j] for j in range(nb))
                if any(v>p for v in b):continue
                candidate=(score+sum(a)*caps[i],used+(sum(a),))
                if b not in nxt or candidate[0]>nxt[b][0]:nxt[b]=candidate
        states=nxt
    flow=max((sum(k) for k in states),default=0)
    score,used=max((v for k,v in states.items() if sum(k)==flow),key=lambda z:z[0])
    return flow,score,used


def greedy_loads(adj,caps,nb,q,p):
    order=sorted(range(len(adj)),key=lambda i:(-caps[i],i))
    prefix=[];previous=0;used=[0]*len(adj)
    for i in order:
        prefix.append(adj[i])
        current=dp_rank(prefix,nb,q,p)
        used[i]=current-previous
        previous=current
    return previous,sum(used[i]*caps[i] for i in range(len(adj))),tuple(used)


def main():
    rng=random.Random(27093)
    checked=rows=0
    for z in range(1200):
        na=rng.randint(1,4);nb=rng.randint(1,4)
        q=rng.randint(1,2);p=rng.randint(1,2)
        adj=[[j for j in range(nb) if rng.randrange(2)] for _ in range(na)]
        caps=[rng.randrange(8) for _ in range(na)]
        ds=rng.randrange(8);d=[rng.randrange(8) for _ in range(nb)]
        F,score,u=dp_weighted(adj,caps,nb,q,p)
        gF,gscore,gu=greedy_loads(adj,caps,nb,q,p)
        assert (gF,gscore)==(F,score),(z,adj,caps,(F,score,u),(gF,gscore,gu))
        assert sum(gu)==F
        y=[]
        for i in range(na):
            if not adj[i]:y.append(0)
            else:y.append(rng.randint(0,min(caps[i],ds+min(d[j] for j in adj[i]))))
        if F:
            Q=1024;A=q*na;C=p*nb
            cy=Q*A//F
            cb=(Q*C+F-1)//F
            lhs=cy*sum(y)*nb-cb*sum(d)*na
            for i in range(na):
                ci=(Q*(q-gu[i])+F-1)//F
                lhs-=ci*caps[i]*na*nb
            rhs=Q*ds*na*nb
            assert lhs<=rhs,(z,adj,caps,ds,d,y,(F,gu),lhs,rhs)
            rows+=1
        checked+=1
    print(f"EXACT WEIGHTED RESIDUAL CHECKS {checked}; POSITIVE-FLOW ROWS {rows}; SEED 27093")


if __name__=="__main__":
    main()
